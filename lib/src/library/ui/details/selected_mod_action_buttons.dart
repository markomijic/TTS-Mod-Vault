import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useMemoized;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/backups/ui/backup_progress_bar.dart'
    show BackupProgressBar;
import 'package:tts_mod_vault/src/backups/ui/dialogs/single_mod_backup_dialog.dart'
    show SingleModBackupDialog;
import 'package:tts_mod_vault/src/downloads/ui/download_progress_bar.dart'
    show DownloadProgressBar;
import 'package:tts_mod_vault/src/downloads/ui/download_validation_dialog.dart'
    show confirmBackupAfterCancellation, showDownloadValidationResultsDialog;
import 'package:tts_mod_vault/src/downloads/ui/url_check_progress_bar.dart'
    show UrlCheckProgressBar;
import 'package:tts_mod_vault/src/library/ui/details/selected_mod_actions_menu.dart'
    show SelectedModActionsMenu;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show PostBackupDeletionEnum;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;
import 'package:tts_mod_vault/src/downloads/validation/download_validation_result.dart'
    show DownloadValidationResult;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show deleteAssetsProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupProvider;
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;

import 'package:tts_mod_vault/src/backups/backup_state.dart'
    show BackupStatusEnum;
import 'package:tts_mod_vault/src/downloads/download.dart'
    show DownloadStatus;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class SelectedModActionButtons extends HookConsumerWidget {
  final Mod selectedMod;

  const SelectedModActionButtons({super.key, required this.selectedMod});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasMissingFiles = useMemoized(() {
      return selectedMod.getAllAssets().any((asset) => !asset.fileExists);
    }, [selectedMod]);

    final modsNotifier = ref.watch(modsProvider.notifier);
    final backupNotifier = ref.watch(backupProvider.notifier);
    final downloadNotifier = ref.watch(downloadProvider.notifier);
    final deleteAssetsNotifier = ref.watch(deleteAssetsProvider.notifier);
    final actionInProgress = ref.watch(actionInProgressProvider);

    // Keep this widget mounted while its controls switch to progress bars.
    final downloadState = ref.watch(downloadProvider);
    if (downloadState.isCheckingUrls) return const UrlCheckProgressBar();
    if (downloadState.isDownloading ||
        downloadState.cancelledDownloads && !downloadState.isDownloadingMods) {
      return const DownloadProgressBar();
    }
    if (ref.watch(backupProvider).status != BackupStatusEnum.idle) {
      return const BackupProgressBar();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          ElevatedButton.icon(
            icon: Icon(Icons.download),
            onPressed: hasMissingFiles
                ? () async {
                    if (actionInProgress) {
                      return;
                    }

                    final result =
                        await downloadNotifier.downloadAllFiles(selectedMod);
                    if (context.mounted && result.validation != null) {
                      await showDownloadValidationResultsDialog(context, [
                        result.validation!,
                      ]);
                    }
                  }
                : null,
            label: Text(appText.download),
          ),
          ElevatedButton.icon(
            icon: Icon(Icons.archive),
            onPressed: () {
              if (actionInProgress) {
                return;
              }

              showDialog(
                context: context,
                builder: (_) => SingleModBackupDialog(
                  mod: selectedMod,
                  onConfirm: (
                    backupFolder,
                    replaceExisting,
                    downloadFirst,
                    postBackupDeletion,
                    setAsDefault,
                  ) async {
                    // Capture provider references before any async operations
                    final modsRef = modsNotifier;
                    final downloadRef = downloadNotifier;
                    final backupRef = backupNotifier;
                    final deleteRef = deleteAssetsNotifier;
                    final directoriesRef = ref.read(
                      directoriesProvider.notifier,
                    );

                    // Use a mutable reference so we always have the fresh mod
                    var currentMod = selectedMod;
                    DownloadValidationResult? downloadCheckResult;

                    // 1. Download if requested
                    if (downloadFirst) {
                      final outcome =
                          await downloadRef.downloadAllFiles(currentMod);
                      if (!context.mounted ||
                          outcome.status == DownloadStatus.busy) {
                        return;
                      }
                      currentMod = outcome.mod!;
                      downloadCheckResult = outcome.validation;
                      if (outcome.status == DownloadStatus.cancelled &&
                          !await confirmBackupAfterCancellation(
                              context, currentMod.saveName,
                              cleanup: postBackupDeletion !=
                                  PostBackupDeletionEnum.none)) {
                        return;
                      }
                    }

                    // 2. Create backup
                    final backup = await backupRef.createBackup(
                      currentMod,
                      backupDirectory: backupFolder,
                      replaceExisting: replaceExisting,
                    );
                    if (backup.created) {
                      currentMod = await modsRef.updateModBackup(currentMod);
                    }

                    // 3. Delete assets if requested
                    Set<String> deletedFilenames = {};
                    if (backup.created &&
                        postBackupDeletion != PostBackupDeletionEnum.none) {
                      final deleted =
                          await deleteRef.deleteModAssetsAfterBackup(
                        currentMod,
                        postBackupDeletion,
                        backup: backup,
                      );
                      deletedFilenames = deleted.toSet();

                      if (deleted.isNotEmpty) {
                        await modsRef.updateSelectedMod(currentMod);
                      }
                    }

                    // 4. Refresh other mods that share affected assets
                    if (deletedFilenames.isNotEmpty) {
                      await modsRef.refreshModsWithSharedAssets(
                        deletedFilenames,
                        excludeEntryKey: currentMod.entryKey,
                      );
                    }

                    // 5. Save the chosen folder as default and reload, only
                    // after the backup is done so the reload doesn't disrupt it.
                    if (backup.created &&
                        setAsDefault &&
                        backupFolder.isNotEmpty) {
                      await directoriesRef.setAsDefaultBackupDirAndReload(
                        backupFolder,
                      );
                    }

                    if (downloadCheckResult != null && context.mounted) {
                      await showDownloadValidationResultsDialog(context, [
                        downloadCheckResult,
                      ]);
                    }
                  },
                ),
              );
            },
            label: Text(appText.backupButton),
          ),
          SelectedModActionsMenu(selectedMod: selectedMod),
        ],
      ),
    );
  }
}
