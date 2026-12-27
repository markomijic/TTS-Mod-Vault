import 'dart:io' show Directory, File, FileSystemEntity;
import 'dart:isolate' show Isolate;

import 'package:hooks_riverpod/hooks_riverpod.dart' show AsyncValueExtensions, Ref;
import 'package:hooks_riverpod/legacy.dart' show StateNotifier;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/cleanup/cleanup_state.dart'
    show CleanUpState, CleanUpStatusEnum;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/assets/asset_urls.dart' show EntryUrls;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show hiddenEntriesProvider, libraryUrlsProvider, modsProvider;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/assets/asset_name.dart'
    show assetUrlKey, assetStemKey, getFileNameFromURL, newSteamUserContentUrl, oldCloudUrl;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class CleanupNotifier extends StateNotifier<CleanUpState> {
  final Ref ref;

  CleanupNotifier(this.ref) : super(const CleanUpState());

  /// Asks for confirmation only when there are files to delete.
  Future<void> startCleanup(
    Function(int fileCount) onAwaitingConfirmation,
  ) async {
    final log = ref.read(logProvider.notifier);
    log.info(appText.cleanupStarted);
    try {
      state = CleanUpState(
        status: CleanUpStatusEnum.scanning,
        errorMessage: null,
        filesToDelete: [],
      );

      if (ref.read(modsProvider).asData?.value.scanIncomplete != false) {
        throw StateError(appText.cleanupNeedsFullScan);
      }
      final allMods = ref.read(modsProvider.notifier).getAllMods();

      if (allMods.isEmpty) {
        throw appText.noModsAvailableCancellingCleanup;
      }

      final allEntryKeys = await Isolate.run(
          () => allMods.map((mod) => mod.entryKey).toList());

      final hidden = await ref.read(hiddenEntriesProvider).scan();
      if (hidden.unreadable.isNotEmpty) {
        final paths = hidden.unreadable.keys;
        throw StateError(appText.cleanupNeedsHiddenEntries(
            [...paths.take(5), if (paths.length > 5) '…'].join(', ')));
      }
      // After the scan, because an entry is unknown while its URLs change.
      final libraryUrls = ref.read(libraryUrlsProvider).all;
      if (allEntryKeys.any((key) => libraryUrls[key] == null)) {
        throw StateError(appText.cleanupNeedsReferences);
      }

      final referencedFiles = await _filesOf(
          [for (final key in allEntryKeys) libraryUrls[key]!, ...hidden.urls.values]);

      // Process each asset type in parallel
      final futures =
          <Future<({List<String> unused, String? failure})>>[];

      for (final assetType in AssetTypeEnum.values) {
        // Get directory paths before isolate calls
        final mainDirPath = ref
            .read(directoriesProvider.notifier)
            .getDirectoryByType(assetType);

        final rawDirPath = (assetType == AssetTypeEnum.image ||
                assetType == AssetTypeEnum.model)
            ? ref
                .read(directoriesProvider.notifier)
                .getRawDirectoryByType(assetType)
            : null;

        final List<DirectoryProcessData> directoriesToProcess = [];

        if (await Directory(mainDirPath).exists()) {
          directoriesToProcess.add(DirectoryProcessData(
            directoryPath: mainDirPath,
            referencedFileNames: referencedFiles,
          ));
        }

        if (rawDirPath != null && await Directory(rawDirPath).exists()) {
          directoriesToProcess.add(DirectoryProcessData(
            directoryPath: rawDirPath,
            referencedFileNames: referencedFiles,
          ));
        }

        for (final processData in directoriesToProcess) {
          futures
              .add(Isolate.run(() => processDirectoryInIsolate(processData)));
        }
      }

      final allResults = await Future.wait(futures);

      final List<String> allFilesToDelete = [];
      var skipped = 0;
      for (final (:unused, :failure) in allResults) {
        allFilesToDelete.addAll(unused);
        if (failure != null) {
          skipped++;
          log.warning(appText.cleanupSkippedAFolder(failure));
        }
      }

      state = state.copyWith(
        filesToDelete: allFilesToDelete,
        status: allFilesToDelete.isNotEmpty
            ? CleanUpStatusEnum.awaitingConfirmation
            : CleanUpStatusEnum.idle,
      );

      if (allFilesToDelete.isEmpty) {
        final result = appText.cleanupFoundNothing;
        skipped == 0
            ? log.success(result)
            : log.warning(
                appText.resultWithSkipped(result, appText.folderCount(skipped)),
              );
      } else {
        onAwaitingConfirmation(allFilesToDelete.length);
      }
    } catch (e) {
      _fail(e);
    }
  }

  Future<void> executeDelete() async {
    if (state.status != CleanUpStatusEnum.awaitingConfirmation) return;

    try {
      state = state.copyWith(status: CleanUpStatusEnum.deleting);

      final List<String> filePaths = List<String>.from(state.filesToDelete);
      final (:deleted, :failures) =
          await Isolate.run(() => _deleteFiles(filePaths));

      final log = ref.read(logProvider.notifier);
      for (final MapEntry(key: path, value: reason) in failures.entries) {
        log.error(appText.unusedFileNotDeleted(p.basename(path), reason),
            details: {appText.detailFile: path});
      }
      final result = appText.cleanupFinished(appText.fileCount(deleted));
      if (failures.isEmpty) {
        log.success(result);
      } else {
        log.warning(appText.resultWithFailed(result, failures.length));
      }
      state = const CleanUpState();
    } catch (e) {
      _fail(e);
    }
  }

  void _fail(Object error) {
    ref
        .read(logProvider.notifier)
        .error(appText.cleanupFailed(failureReason(error)));
    state = CleanUpState(errorMessage: '$error');
  }

  static Future<({int deleted, Map<String, String> failures})> _deleteFiles(
      List<String> filePaths) async {
    var deleted = 0;
    final failures = <String, String>{};
    for (final filePath in filePaths) {
      try {
        final file = File(filePath);
        if (await file.exists()) {
          await file.delete();
          deleted++;
        }
      } catch (e) {
        failures[filePath] = failureReason(e);
      }
    }
    return (deleted: deleted, failures: failures);
  }

  /// When the user decides not to delete the files.
  void cancel() {
    ref
        .read(logProvider.notifier)
        .info(appText.cleanupCancelled);
    state = const CleanUpState();
  }
}

/// The keys of all files that these URLs stand for. Without regard to case, so
/// that a file isn't deleted because its extension is spelled differently.
Future<Set<String>> _filesOf(List<EntryUrls> entries) => Isolate.run(() => {
      for (final urls in entries) ...urls.toMap().keys.map(assetUrlKey),
    });

class DirectoryProcessData {
  final String directoryPath;
  final Set<String> referencedFileNames;

  DirectoryProcessData({
    required this.directoryPath,
    required this.referencedFileNames,
  });
}

// Top-level function for isolate processing
Future<({List<String> unused, String? failure})> processDirectoryInIsolate(
    DirectoryProcessData data) async {
  final List<String> filesToDelete = [];
  String? failure;

  try {
    final directory = Directory(data.directoryPath);
    final List<FileSystemEntity> files = directory.listSync();

    for (final file in files) {
      if (file is File) {
        String fileName = p.basenameWithoutExtension(file.path);

        // Ignore rawt/rawm files that are not from URL download
        if (fileName.startsWith("file")) continue;

        // In case of old url naming scheme rename to new url to match existing assets lists
        if (fileName.startsWith(getFileNameFromURL(oldCloudUrl))) {
          final originalFileName = fileName;

          fileName = fileName.replaceFirst(getFileNameFromURL(oldCloudUrl),
              getFileNameFromURL(newSteamUserContentUrl));

          // Check if old url file has a duplicate with new url file
          final newUrlFilepath =
              file.path.replaceFirst(originalFileName, fileName);
          if (await File(newUrlFilepath).exists()) {
            filesToDelete.add(file.path);
            continue;
          }
        }

        if (!data.referencedFileNames.contains(assetStemKey(fileName))) {
          filesToDelete.add(file.path);
        }
      }
    }
  } catch (e) {
    // Continue with the other directories.
    failure = '${data.directoryPath}, ${failureReason(e)}';
  }

  return (unused: filesToDelete, failure: failure);
}
