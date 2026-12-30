import 'dart:io';

import 'package:hooks_riverpod/hooks_riverpod.dart' show Ref;
import 'package:hooks_riverpod/legacy.dart' show StateNotifier;
import 'package:path/path.dart' as p;

import 'package:tts_mod_vault/src/library/mod.dart' show ModTypeEnum;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show existingAssetListsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/backups/restore/backup_restore.dart';
import 'package:tts_mod_vault/src/backups/restore/import_backup_state.dart'
    show ImportBackupState;
import 'package:tts_mod_vault/src/shared/platform/json_file.dart' show copyFile;
import 'package:tts_mod_vault/src/shared/widgets/cover_image.dart'
    show coverChanged;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

export 'package:tts_mod_vault/src/backups/restore/backup_restore.dart' show JsonConflictChoice, JsonImportConflict;

class ImportBackupNotifier extends StateNotifier<ImportBackupState> {
  final Ref ref;

  ImportBackupNotifier(this.ref) : super(const ImportBackupState());

  /// The names of files in [folder] that [importJson] would replace.
  List<String> filesToReplace(
      String sourcePath, String folder, String? pngSourcePath) {
    final json = p.join(folder, p.basename(sourcePath));
    final image = '${p.withoutExtension(json)}.png';
    return [
      if (!_isSame(sourcePath, json) && File(json).existsSync())
        p.basename(json),
      if (pngSourcePath != null &&
          pngSourcePath.isNotEmpty &&
          !_isSame(pngSourcePath, image) &&
          File(image).existsSync())
        p.basename(image),
    ];
  }

  static bool _isSame(String path, String other) {
    if (p.equals(path, other)) return true;
    try {
      return FileSystemEntity.identicalSync(path, other);
    } on FileSystemException {
      return false; // One of them is missing.
    }
  }

  /// Without [replace], this fails if the folder has such files already.
  Future<void> importJson(
    String sourcePath,
    String destinationFolder,
    ModTypeEnum modType,
    String? pngSourcePath, {
    bool replace = false,
  }) async {
    final log = ref.read(logProvider.notifier);
    log.info(appText.jsonImportStarted(p.basename(sourcePath)));
    try {
      state = const ImportBackupState();

      // Get the filename from the source path
      final fileName = p.basename(sourcePath);

      // Also fails if the file is gone, before anything changes.
      await File(sourcePath).length();
      final existing =
          filesToReplace(sourcePath, destinationFolder, pngSourcePath);
      if (existing.isNotEmpty && !replace) {
        throw FormatException(appText.alreadyInFolder(existing.join(', ')));
      }

      // Copy the JSON file to the selected directory
      final targetPath = p.join(destinationFolder, fileName);
      if (!_isSame(sourcePath, targetPath)) {
        await copyFile(File(sourcePath), targetPath);
      }

      // Copy PNG if provided
      if (pngSourcePath != null && pngSourcePath.isNotEmpty) {
        try {
          final jsonBaseName = p.basenameWithoutExtension(targetPath);
          final pngTargetPath = p.join(destinationFolder, '$jsonBaseName.png');
          if (!_isSame(pngSourcePath, pngTargetPath)) {
            await copyFile(File(pngSourcePath), pngTargetPath);
          }
          coverChanged(pngTargetPath);
        } catch (e) {
          // PNG failure doesn't prevent JSON import from succeeding
          log.warning(appText.imageNotImported(failureReason(e)),
              details: {appText.detailImage: pngSourcePath});
        }
      }

      // Add the mod to the app state
      if (await _indexImport(targetPath, modType)) {
        log.success(appText.jsonImportFinished(fileName),
            details: {appText.detailSavedTo: targetPath});
      }
    } catch (e) {
      log.error(
          appText.jsonImportFailed(p.basename(sourcePath), failureReason(e)),
          details: {appText.detailFile: sourcePath});
    }
  }

  /// Whether the library shows it now.
  Future<bool> _indexImport(String path, ModTypeEnum kind) async {
    var reason = '';
    try {
      final entry =
          await ref.read(modsProvider.notifier).indexSingleMod(path, kind);
      if (entry != null) return true;
    } catch (error) {
      reason = failureReason(error);
    }
    ref
        .read(logProvider.notifier)
        .warning(
          appText.importedNotInLibrary(p.basename(path)),
          details: {
            appText.detailSavedTo: path,
            if (reason.isNotEmpty) appText.detailReason: reason,
          },
        );
    state = state.copyWith(unindexedPath: path);
    return false;
  }

  Future<Set<String>> importBackupFromPath(
    String filePath, {
    Future<JsonConflictChoice> Function(JsonImportConflict conflict)?
        onJsonConflict,
    String? targetJsonDir,
  }) async {
    state = const ImportBackupState();
    try {
      final mods = ref.read(modsProvider.notifier);
      final result = await restoreBackup(
        filePath,
        ref.read(directoriesProvider),
        mods.getAllMods(),
        targetJsonDir: targetJsonDir,
        onJsonConflict: onJsonConflict,
      );
      if (result == null) {
        state = const ImportBackupState(cancelled: true);
        return {};
      }
      final index = ref.read(existingAssetListsProvider.notifier);
      for (final entry in result.assets.entries) {
        index.addExistingAssets(entry.key, entry.value);
      }
      if (result.failed.isNotEmpty) {
        state = state.copyWith(failedPaths: result.failed.keys.toList());
        for (final MapEntry(key: path, value: reason)
            in result.failed.entries) {
          ref
              .read(logProvider.notifier)
              .error(
                appText.fileNotRestored(
                  p.basename(filePath),
                  p.basename(path),
                  reason,
                ),
                details: {
                  appText.detailFile: path,
                  appText.detailBackup: filePath,
                },
              );
        }
      }
      coverChanged('${p.withoutExtension(result.jsonPath)}.png');
      await _indexImport(result.jsonPath, result.kind);
      return result.assets.values.expand((values) => values.keys).toSet();
    } catch (error) {
      state = state.copyWith(failedPaths: [filePath]);
      ref.read(logProvider.notifier).error(
        appText.importFailed(p.basename(filePath), failureReason(error)),
        details: {appText.detailBackup: filePath},
      );
      return {};
    }
  }
}
