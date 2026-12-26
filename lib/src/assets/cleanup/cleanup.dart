import 'dart:io' show Directory, File, FileSystemEntity;
import 'dart:isolate' show Isolate;

import 'package:hooks_riverpod/hooks_riverpod.dart' show AsyncValueExtensions, Ref;
import 'package:hooks_riverpod/legacy.dart' show StateNotifier;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/cleanup/cleanup_state.dart'
    show CleanUpState, CleanUpStatusEnum;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show libraryUrlsProvider, modsProvider;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/shared/formatting.dart' show countOf;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/assets/asset_name.dart'
    show assetUrlKey, assetStemKey, getFileNameFromURL, newSteamUserContentUrl, oldCloudUrl;

class CleanupNotifier extends StateNotifier<CleanUpState> {
  final Ref ref;

  CleanupNotifier(this.ref) : super(const CleanUpState());

  /// Asks for confirmation only when there are files to delete.
  Future<void> startCleanup(
    Function(int fileCount) onAwaitingConfirmation,
  ) async {
    final log = ref.read(logProvider.notifier);
    log.info('Cleanup started: looking for unused files');
    try {
      state = CleanUpState(
        status: CleanUpStatusEnum.scanning,
        errorMessage: null,
        filesToDelete: [],
      );

      if (ref.read(modsProvider).asData?.value.scanIncomplete != false) {
        throw StateError('Library scan incomplete. Resolve load issues and refresh before cleanup.');
      }
      final allMods = ref.read(modsProvider.notifier).getAllMods();

      if (allMods.isEmpty) {
        throw "no mods available, cancelling cleanup";
      }

      final allEntryKeys = await Isolate.run(
          () => allMods.map((mod) => mod.entryKey).toList());

      final libraryUrls = ref.read(libraryUrlsProvider).all;
      if (allEntryKeys.any((key) => libraryUrls[key] == null)) {
        throw StateError('Asset references incomplete. Refresh before cleanup.');
      }

      final referencedFiles = await Isolate.run(
        () {
          final Set<String> files = {};

          for (final mod in allMods) {
            final urls = libraryUrls[mod.entryKey]?.toMap();
            if (urls == null) continue;

            for (final url in urls.entries) {
              // Lowercased for case-insensitive matching against on-disk files;
              // a URL's extension casing (e.g. ".pdf" vs ".PDF") must not cause
              // a referenced file to be treated as an orphan and deleted.
              files.add(assetUrlKey(url.key));
            }
          }

          return files;
        },
      );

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
            assetType: assetType,
          ));
        }

        if (rawDirPath != null && await Directory(rawDirPath).exists()) {
          directoriesToProcess.add(DirectoryProcessData(
            directoryPath: rawDirPath,
            referencedFileNames: referencedFiles,
            assetType: assetType,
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
          log.warning('Cleanup skipped a folder: $failure');
        }
      }

      state = state.copyWith(
        filesToDelete: allFilesToDelete,
        status: allFilesToDelete.isNotEmpty
            ? CleanUpStatusEnum.awaitingConfirmation
            : CleanUpStatusEnum.idle,
      );

      if (allFilesToDelete.isEmpty) {
        const result = 'Cleanup finished: no unused files found';
        skipped == 0
            ? log.success(result)
            : log.warning('$result, ${countOf(skipped, 'folder')} skipped');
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
        log.error('Unused file not deleted: ${p.basename(path)}, $reason',
            details: {'File': path});
      }
      final result = 'Cleanup finished: ${countOf(deleted, 'file')} deleted';
      if (failures.isEmpty) {
        log.success(result);
      } else {
        log.warning('$result, ${failures.length} failed');
      }
      state = const CleanUpState();
    } catch (e) {
      _fail(e);
    }
  }

  void _fail(Object error) {
    ref
        .read(logProvider.notifier)
        .error('Cleanup failed: ${failureReason(error)}');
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
        .info('Cleanup cancelled: no files were deleted');
    state = const CleanUpState();
  }
}

class DirectoryProcessData {
  final String directoryPath;
  final Set<String> referencedFileNames;
  final AssetTypeEnum assetType;

  DirectoryProcessData({
    required this.directoryPath,
    required this.referencedFileNames,
    required this.assetType,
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
