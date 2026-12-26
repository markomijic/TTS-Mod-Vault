import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_results.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart'
    show useScrollController, useEffect;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_backup_dialog.dart'
    show BulkBackupDialog;
import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_delete_dialog.dart'
    show BulkDeleteDialog;
import 'package:tts_mod_vault/src/library/ui/dialogs/update_urls_dialog.dart'
    show showUpdateUrlsDialog;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show BulkBackupBehaviorEnum;
import 'package:tts_mod_vault/src/library/mod.dart' show ModTypeEnum;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show selectedModsListProvider, selectedModTypeProvider;
import 'package:tts_mod_vault/src/shared/dialogs/confirmation.dart'
    show showConfirmDialog, showConfirmDialogWithCheckbox;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class MultiSelectView extends HookConsumerWidget {
  const MultiSelectView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedMods = ref.watch(selectedModsListProvider);
    final modType = ref.watch(selectedModTypeProvider);
    final actionInProgress = ref.watch(actionInProgressProvider);

    final scrollController = useScrollController();

    useEffect(() {
      if (scrollController.hasClients) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (scrollController.hasClients) {
            scrollController.animateTo(
              scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            );
          }
        });
      }
      return null;
    }, [selectedMods.length]);

    final allModsAreMod = selectedMods.every(
      (mod) => mod.modType == ModTypeEnum.mod,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header with count
        Container(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.white, width: 2.0)),
          ),
          alignment: Alignment.topLeft,
          padding: EdgeInsets.only(top: 8),
          child: Text(
            appText.entriesSelected(selectedMods.length, modType.pluralLabel),
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),

        // Scrollable list of selected mod names
        Expanded(
          child: ListView.builder(
            controller: scrollController,
            itemCount: selectedMods.length,
            itemBuilder: (context, index) {
              final mod = selectedMods.elementAt(index);

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  mod.saveName,
                  style: const TextStyle(fontSize: 16),
                  overflow: TextOverflow.ellipsis,
                ),
              );
            },
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.download, size: 18),
                label: Text(appText.download),
                onPressed: () async {
                  if (actionInProgress) return;

                  await presentDownloads(
                      context,
                      ref
                          .read(bulkActionsProvider.notifier)
                          .downloadAllMods(selectedMods.toList()));
                },
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.archive, size: 18),
                label: Text(appText.backupButton),
                onPressed: () {
                  if (actionInProgress) return;

                  showDialog(
                    context: context,
                    builder: (context) => BulkBackupDialog(
                      title: appText.backupAll,
                      initialBehavior:
                          BulkBackupBehaviorEnum.replaceIfOutOfDate,
                      onConfirm:
                          (behavior, folder, postBackupAction, setAsDefault) {
                        ref.read(bulkActionsProvider.notifier).backupAllMods(
                              selectedMods.toList(),
                              behavior,
                              folder,
                              postBackupAction,
                              setAsDefault,
                            );
                      },
                    ),
                  );
                },
              ),
              ElevatedButton.icon(
                icon: Row(
                  children: [
                    const Icon(Icons.download),
                    const Icon(Icons.archive),
                  ],
                ),
                label: Text(appText.downloadBackup),
                onPressed: () {
                  if (actionInProgress) return;

                  showDialog(
                    context: context,
                    builder: (context) => BulkBackupDialog(
                      title: appText.downloadBackupAll,
                      initialBehavior:
                          BulkBackupBehaviorEnum.replaceIfOutOfDate,
                      onConfirm: (
                        behavior,
                        folder,
                        postBackupAction,
                        setAsDefault,
                      ) async {
                        await presentDownloads(
                            context,
                            ref
                                .read(bulkActionsProvider.notifier)
                                .downloadAndBackupAllMods(
                                  selectedMods.toList(),
                                  behavior,
                                  folder,
                                  postBackupAction,
                                  setAsDefault,
                                ));
                      },
                    ),
                  );
                },
              ),
              if (allModsAreMod)
                ElevatedButton.icon(
                  icon: const Icon(Icons.update),
                  label: Text(appText.updateMods),
                  onPressed: () {
                    if (actionInProgress) return;

                    showConfirmDialogWithCheckbox(
                      context,
                      title: appText.updateAllMods,
                      confirmLabel: appText.updateButton,
                      message:
                          appText.workshopUpdateHint,
                      checkboxLabel: appText.forceUpdate,
                      checkboxInfoMessage:
                          appText.forceUpdateHint,
                      onConfirm: (forceUpdate) {
                        presentUpdates(
                            context,
                            ref
                                .read(bulkActionsProvider.notifier)
                                .updateModsAll(
                                    selectedMods.toList(), forceUpdate));
                      },
                    );
                  },
                ),
              ElevatedButton.icon(
                icon: const Icon(Icons.delete, size: 18),
                label: Text(appText.deleteAssets),
                onPressed: () {
                  if (actionInProgress) return;

                  showDialog(
                    context: context,
                    builder: (context) => BulkDeleteDialog(
                      title: appText.deleteAssets,
                      onConfirm: (deletionOption) {
                        ref
                            .read(bulkActionsProvider.notifier)
                            .deleteAssetsAllMods(
                              selectedMods.toList(),
                              deletionOption,
                            );
                      },
                    ),
                  );
                },
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.link),
                label: Text(appText.checkForAllInvalidUrls),
                onPressed: () {
                  if (actionInProgress) return;

                  showConfirmDialog(
                    context,
                    appText.checkSelectedUrlsConfirm,
                    () {
                      presentUrlChecks(
                          context,
                          ref
                              .read(bulkActionsProvider.notifier)
                              .checkUrlsAllMods(selectedMods.toList()));
                    },
                    confirmLabel: appText.checkButton,
                  );
                },
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.edit),
                label: Text(appText.updateUrls),
                onPressed: () {
                  if (actionInProgress) return;

                  showUpdateUrlsDialog(
                    context,
                    ref,
                    onConfirm: (oldUrlPrefix, newUrlPrefix, renameFile) {
                      ref
                          .read(bulkActionsProvider.notifier)
                          .updateUrlPrefixesAllMods(
                            selectedMods.toList(),
                            oldUrlPrefix.split('|'),
                            newUrlPrefix,
                            renameFile,
                          );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
