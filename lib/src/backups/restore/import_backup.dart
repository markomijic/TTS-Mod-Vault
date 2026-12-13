import 'dart:io';

import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:hooks_riverpod/hooks_riverpod.dart' show Ref;
import 'package:hooks_riverpod/legacy.dart' show StateNotifier;
import 'package:path/path.dart' as p;

import 'package:tts_mod_vault/src/library/mod.dart' show ModTypeEnum;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show existingAssetListsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/backups/restore/backup_restore.dart';
import 'package:tts_mod_vault/src/backups/restore/import_backup_state.dart'
    show ImportBackupState;

export 'package:tts_mod_vault/src/backups/restore/backup_restore.dart' show JsonConflictChoice, JsonImportConflict;

class ImportBackupNotifier extends StateNotifier<ImportBackupState> {
  final Ref ref;

  ImportBackupNotifier(this.ref) : super(const ImportBackupState());

  Future<void> importJson(
    String sourcePath,
    String destinationFolder,
    ModTypeEnum modType,
    String? pngSourcePath,
  ) async {
    try {
      state = const ImportBackupState();

      // Get the filename from the source path
      final fileName = p.basename(sourcePath);

      // Copy the JSON file to the selected directory
      final targetPath = p.join(destinationFolder, fileName);
      await File(sourcePath).copy(targetPath);

      // Copy PNG if provided
      if (pngSourcePath != null && pngSourcePath.isNotEmpty) {
        try {
          final jsonBaseName = p.basenameWithoutExtension(targetPath);
          final pngTargetPath = p.join(destinationFolder, '$jsonBaseName.png');
          await File(pngSourcePath).copy(pngTargetPath);
        } catch (e) {
          debugPrint('PNG copy failed: $e');
          // PNG failure doesn't prevent JSON import from succeeding
        }
      }

      // Add the mod to the app state
      await _indexImport(targetPath, modType);
    } catch (e) {
      debugPrint('importJson error: $e');
    }
  }

  Future<void> _indexImport(String path, ModTypeEnum kind) async {
    try {
      final entry =
          await ref.read(modsProvider.notifier).indexSingleMod(path, kind);
      if (entry != null) return;
    } catch (error) {
      ref
          .read(logProvider.notifier)
          .addWarning('Indexing failed for $path: $error');
    }
    state = state.copyWith(unindexedPath: path);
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
        onProgress: (current, total) {
          state = ImportBackupState(currentCount: current, totalCount: total);
        },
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
        state = state.copyWith(failedPaths: result.failed);
        ref.read(logProvider.notifier).addWarning(
              'Could not restore: ${result.failed.join(", ")}',
            );
      }
      await _indexImport(result.jsonPath, result.kind);
      return result.assets.values.expand((values) => values.keys).toSet();
    } catch (error) {
      state = state.copyWith(failedPaths: [filePath]);
      ref
          .read(logProvider.notifier)
          .addError('Import failed for $filePath: $error');
      return {};
    }
  }
}
