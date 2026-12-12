import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useMemoized;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/mods/components/components.dart'
    show
        SelectedModActionsMenu,
        SingleModBackupDialog,
        showDownloadValidationResultsDialog;
import 'package:tts_mod_vault/src/state/bulk_actions/bulk_actions_state.dart'
    show PostBackupDeletionEnum;
import 'package:tts_mod_vault/src/state/mods/mod_model.dart' show Mod;
import 'package:tts_mod_vault/src/state/download/download_validation_result.dart'
    show DownloadValidationResult;
import 'package:tts_mod_vault/src/state/provider.dart'
    show
        actionInProgressProvider,
        backupProvider,
        deleteAssetsProvider,
        directoriesProvider,
        downloadProvider,
        modsProvider;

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

                    final result = await downloadNotifier
                        .downloadModFilesAndUpdateState(selectedMod);
                    if (context.mounted) {
                      await showDownloadValidationResultsDialog(context, [
                        result,
                      ]);
                    }
                  }
                : null,
            label: const Text('Download'),
          ),
          ElevatedButton.icon(
            icon: Icon(Icons.archive),
            onPressed: () {
              if (actionInProgress) {
                return;
              }

              showDialog(
                context: context,
                builder: (context) => SingleModBackupDialog(
                  mod: selectedMod,
                  onConfirm:
                      (
                        backupFolder,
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
                        Set<String> downloadedFilenames = {};
                        if (downloadFirst) {
                          downloadedFilenames = await downloadRef
                              .downloadAllFiles(currentMod);
                          currentMod = await modsRef.updateSelectedMod(
                            currentMod,
                          );
                          downloadCheckResult = await downloadRef
                              .validateModAfterDownload(currentMod);
                        }

                        // 2. Create backup
                        final archivedPaths = await backupRef.createBackup(
                          currentMod,
                          backupFolder,
                        );
                        if (archivedPaths != null) {
                          currentMod = await modsRef.updateModBackup(currentMod);
                        }

                        // 3. Delete assets if requested
                        Set<String> deletedFilenames = {};
                        if (archivedPaths != null &&
                            postBackupDeletion != PostBackupDeletionEnum.none) {
                          final deleted = await deleteRef
                              .deleteModAssetsAfterBackup(
                                currentMod,
                                postBackupDeletion,
                                archivedPaths: archivedPaths,
                              );
                          deletedFilenames = deleted.toSet();

                          if (deleted.isNotEmpty) {
                            await modsRef.updateSelectedMod(currentMod);
                          }
                        }

                        // 4. Refresh other mods that share affected assets
                        final allAffected = {
                          ...downloadedFilenames,
                          ...deletedFilenames,
                        };
                        if (allAffected.isNotEmpty) {
                          await modsRef.refreshModsWithSharedAssets(
                            allAffected,
                            excludeJsonFileName: currentMod.jsonFileName,
                          );
                        }

                        // 5. Save the chosen folder as default and reload, only
                        // after the backup is done so the reload doesn't disrupt it.
                        if (archivedPaths != null &&
                            setAsDefault &&
                            backupFolder != null &&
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
            label: const Text('Backup'),
          ),
          SelectedModActionsMenu(selectedMod: selectedMod),
        ],
      ),
    );
  }
}
