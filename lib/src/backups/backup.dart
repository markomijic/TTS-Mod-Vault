import 'dart:io' show Directory, File, FileSystemEntityType, FileSystemException;
import 'dart:isolate' show Isolate, ReceivePort;

import 'package:tts_mod_vault/src/shared/platform/desktop_picker.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart' show Ref;
import 'package:hooks_riverpod/legacy.dart' show StateNotifier;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/backups/creation/backup_lookup.dart'
    show BackupSources, resolveBackupSources;
import 'package:tts_mod_vault/src/backups/backup_state.dart'
    show
        BackupIsolateData,
        BackupOutcome,
        BackupProgressMessage,
        BackupState,
        BackupStatusEnum,
        FilepathsIsolateData;
import 'package:tts_mod_vault/src/backups/creation/backup_target.dart'
    show FileVersion, SharedBackups;
import 'package:tts_mod_vault/src/backups/creation/backup_writer.dart'
    show nameInBackup, writeBackup;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show BulkActionsStatusEnum;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show existingBackupsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/backups/backup_filename.dart'
    show getBackupFilenameByMod;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class BackupNotifier extends StateNotifier<BackupState> {
  final Ref ref;

  BackupNotifier(this.ref) : super(const BackupState());

  /// Which entries of the library as it is now can share a backup.
  SharedBackups sharedBackups() {
    final directories = ref.read(directoriesProvider);
    return SharedBackups(
      ref.read(modsProvider.notifier).getAllMods(),
      forceJsonName: ref.read(settingsProvider).forceBackupJsonFilename,
      nameInBackup: (mod) => nameInBackup(
        mod.jsonFilePath,
        savesPath: directories.savesDir,
        savesParentPath: p.dirname(directories.savesDir),
        modsParentPath: p.dirname(directories.modsDir),
      ),
    );
  }

  /// Metadata-only archives succeed with an empty set of asset paths.
  /// Fails without [replaceExisting] if there's already a file to be replaced,
  /// and with [replaceOnly] if that file has another version.
  Future<BackupOutcome> createBackup(
    Mod mod, {
    String? backupDirectory,
    required bool replaceExisting,
    FileVersion? replaceOnly,
  }) async {
    final hasFolder = backupDirectory != null && backupDirectory.isNotEmpty;
    state = BackupState(
      status: hasFolder
          ? BackupStatusEnum.backingUp
          : BackupStatusEnum.awaitingBackupFolder,
    );
    final log = ref.read(logProvider.notifier);
    // A bulk action has its own first and last line.
    final isBulk =
        ref.read(bulkActionsProvider).status != BulkActionsStatusEnum.idle;

    try {
      final defaultDir = ref.read(directoriesProvider).backupsDir;
      final folder = hasFolder
          ? backupDirectory
          : await pickFolder(
              initialDirectory: defaultDir.isEmpty ? null : defaultDir,
            );
      if (folder == null) return const BackupOutcome.cancelled();
      state = state.copyWith(status: BackupStatusEnum.backingUp);
      if (!isBulk) log.info(appText.backupStarted(mod.saveName), mod: mod);

      final directories = ref.read(directoriesProvider);
      final notifier = ref.read(directoriesProvider.notifier);
      final request = FilepathsIsolateData(mod, {
        for (final type in AssetTypeEnum.values)
          type: notifier.getDirectoryByType(type),
      });
      final sources = await _resolveSources(request);
      final filename = getBackupFilenameByMod(
        mod,
        ref.read(settingsProvider).forceBackupJsonFilename,
      );
      final target = File(p.join(folder, filename));
      final progress = ReceivePort();
      progress.listen((message) {
        if (message is BackupProgressMessage) {
          state = state.copyWith(
            status: message.status,
            currentCount: message.current,
            totalCount: message.total,
          );
        }
      });
      try {
        await _runWriter(BackupIsolateData(
          filePaths: sources.files,
          targetBackupFilePath: target.path,
          replaceExisting: replaceExisting,
          replaceOnly: replaceOnly,
          modsParentPath: Directory(directories.modsDir).parent.path,
          savesParentPath: Directory(directories.savesDir).parent.path,
          savesPath: directories.savesDir,
          sendPort: progress.sendPort,
        ));
      } finally {
        progress.close();
      }

      final stat = await target.stat();
      if (stat.type != FileSystemEntityType.file || stat.size <= 0) {
        throw FileSystemException(
          appText.backupUnavailableAfterWriting,
          target.path,
        );
      }
      ref.read(existingBackupsProvider.notifier).addBackup(ExistingBackup(
        filename: filename,
        filepath: target.path,
        parentFolderName: p.basename(target.parent.path),
        lastModifiedTimestamp: stat.modified.millisecondsSinceEpoch ~/ 1000,
        totalAssetCount: sources.assets.length,
        fileSize: stat.size,
      ));

      if (sources.missing > 0 || sources.ambiguous > 0) {
        log.warning(
          appText.backupFinishedIncomplete(
            mod.saveName,
            sources.missing,
            sources.ambiguous,
          ),
          details: {appText.detailBackup: target.path},
          mod: mod,
        );
      } else if (!isBulk) {
        log.success(appText.backupFinishedAndVerified(mod.saveName),
            details: {appText.detailBackup: target.path}, mod: mod);
      }
      return BackupOutcome.created(sources.assets);
    } catch (error) {
      log.error(appText.backupFailed(mod.saveName, failureReason(error)),
          mod: mod);
      return const BackupOutcome.failed();
    } finally {
      state = state.copyWith(status: BackupStatusEnum.idle);
    }
  }
}

// Keep the receive port and provider state out of the isolate closure.
// Isolate.run also propagates unexpected worker exits to the caller.
Future<BackupSources> _resolveSources(FilepathsIsolateData request) =>
    Isolate.run(() => resolveBackupSources(request));

Future<void> _runWriter(BackupIsolateData data) =>
    Isolate.run(() => writeBackup(data));
