import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_results.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useMemoized;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/library/mod.dart' show ModTypeEnum;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show
        modsSearchQueryProvider,
        selectedModTypeProvider,
        sortAndFilterProvider,
        modsProvider,
        filteredModsProvider;
import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_backup_dialog.dart'
    show BulkBackupDialog;
import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_delete_dialog.dart'
    show BulkDeleteDialog;
import 'package:tts_mod_vault/src/library/ui/dialogs/update_urls_dialog.dart'
    show showUpdateUrlsDialog;
import 'package:tts_mod_vault/src/shared/dialogs/confirmation.dart'
    show showConfirmDialog, showConfirmDialogWithCheckbox;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show BulkBackupBehaviorEnum;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class BulkActionsMenu extends HookConsumerWidget {
  const BulkActionsMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actionInProgress = ref.watch(actionInProgressProvider);
    final selectedModType = ref.watch(selectedModTypeProvider);
    final sortAndFilterState = ref.watch(sortAndFilterProvider);
    final searchQuery = ref.watch(modsSearchQueryProvider);

    final selectedFolders = useMemoized(() {
      Set<String> selectedFolders = switch (selectedModType) {
        ModTypeEnum.mod => sortAndFilterState.filteredModsFolders,
        ModTypeEnum.save => sortAndFilterState.filteredSavesFolders,
        ModTypeEnum.savedObject =>
          sortAndFilterState.filteredSavedObjectsFolders,
      };

      return selectedFolders;
    }, [selectedModType, sortAndFilterState]);

    final bulkActionLimited = useMemoized(() {
      return selectedFolders.isNotEmpty ||
          sortAndFilterState.filteredBackupStatuses.isNotEmpty ||
          sortAndFilterState.filteredAssets.isNotEmpty ||
          searchQuery.isNotEmpty;
    }, [selectedFolders, sortAndFilterState, searchQuery]);

    return CustomTooltip(
      message: bulkActionLimited
          ? appText.bulkActionsLimitedHint
          : '',
      waitDuration: Duration(milliseconds: 750),
      child: Badge(
        label: Text('!'),
        backgroundColor: Colors.grey[600],
        textColor: Colors.white,
        smallSize: 12,
        isLabelVisible: bulkActionLimited && !actionInProgress,
        child: _BulkActionsDropDownButton(bulkActionLimited),
      ),
    );
  }
}

class _BulkActionsDropDownButton extends HookConsumerWidget {
  final bool bulkActionLimited;
  const _BulkActionsDropDownButton(this.bulkActionLimited);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actionInProgress = ref.watch(actionInProgressProvider);
    final selectedModType = ref.watch(selectedModTypeProvider);

    final filteredMods = ref.watch(filteredModsProvider);
    final filteredModsLength = useMemoized(
      () => filteredMods.length.toString(),
      [filteredMods],
    );

    final modsState = ref.watch(modsProvider).value;
    final totalMods = useMemoized(
      () => modsState == null
          ? 0
          : switch (selectedModType) {
              ModTypeEnum.mod => modsState.mods.length,
              ModTypeEnum.save => modsState.saves.length,
              ModTypeEnum.savedObject => modsState.savedObjects.length,
            },
      [modsState, selectedModType],
    );

    final bulkActionsButtonText = useMemoized(
      () => bulkActionLimited
          ? appText.bulkActionsPart('$filteredModsLength/$totalMods')
          : appText.bulkActions,
      [bulkActionLimited, filteredModsLength, totalMods],
    );

    return MenuAnchor(
      style: MenuStyle(backgroundColor: WidgetStateProperty.all(VaultColors.menu)),
      menuChildren: <Widget>[
        MenuItemButton(
          style: MenuItemButton.styleFrom(
            backgroundColor: VaultColors.menu,
            foregroundColor: VaultColors.onControl,
          ),
          leadingIcon: Icon(Icons.download, color: VaultColors.onControl),
          child: Text(
            appText.downloadAll,
            style: TextStyle(color: VaultColors.onControl),
          ),
          onPressed: () {
            if (actionInProgress) return;

            ref
                .read(bulkActionsProvider.notifier)
                .downloadAllMods(ref.read(filteredModsProvider));
          },
        ),
        MenuItemButton(
          style: MenuItemButton.styleFrom(
            backgroundColor: VaultColors.menu,
            foregroundColor: VaultColors.onControl,
          ),
          leadingIcon: Icon(Icons.archive, color: VaultColors.onControl),
          child: Text(appText.backupAll, style: TextStyle(color: VaultColors.onControl)),
          onPressed: () {
            if (actionInProgress) return;

            showDialog(
              context: context,
              builder: (context) => BulkBackupDialog(
                title: appText.backupAll,
                initialBehavior: BulkBackupBehaviorEnum.replaceIfOutOfDate,
                onConfirm:
                    (behavior, folder, postBackupDeletion, setAsDefault) {
                  ref.read(bulkActionsProvider.notifier).backupAllMods(
                        ref.read(filteredModsProvider),
                        behavior,
                        folder,
                        postBackupDeletion,
                        setAsDefault,
                      );
                },
              ),
            );
          },
        ),
        MenuItemButton(
          style: MenuItemButton.styleFrom(
            backgroundColor: VaultColors.menu,
            foregroundColor: VaultColors.onControl,
          ),
          leadingIcon: Icon(Icons.download, color: VaultColors.onControl),
          trailingIcon: Icon(Icons.archive, color: VaultColors.onControl),
          child: Text(
            appText.downloadBackupAll,
            style: TextStyle(color: VaultColors.onControl),
          ),
          onPressed: () {
            if (actionInProgress) return;

            showDialog(
              context: context,
              builder: (context) => BulkBackupDialog(
                title: appText.downloadBackupAll,
                initialBehavior: BulkBackupBehaviorEnum.replaceIfOutOfDate,
                onConfirm:
                    (behavior, folder, postBackupDeletion, setAsDefault) {
                  ref
                      .read(bulkActionsProvider.notifier)
                      .downloadAndBackupAllMods(
                        ref.read(filteredModsProvider),
                        behavior,
                        folder,
                        postBackupDeletion,
                        setAsDefault,
                      );
                },
              ),
            );
          },
        ),
        if (selectedModType == ModTypeEnum.mod)
          MenuItemButton(
            style: MenuItemButton.styleFrom(
              backgroundColor: VaultColors.menu,
              foregroundColor: VaultColors.onControl,
            ),
            leadingIcon: Icon(Icons.update, color: VaultColors.onControl),
            child: Text(
              appText.updateAllMods,
              style: TextStyle(color: VaultColors.onControl),
            ),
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
                showWarning: true,
                warningText:
                    appText.workshopUpdateWarning,
                onConfirm: (forceUpdate) {
                  presentUpdates(
                      context,
                      ref.read(bulkActionsProvider.notifier).updateModsAll(
                          ref.read(filteredModsProvider), forceUpdate));
                },
              );
            },
          ),
        MenuItemButton(
          style: MenuItemButton.styleFrom(
            backgroundColor: VaultColors.menu,
            foregroundColor: VaultColors.onControl,
          ),
          leadingIcon: Icon(Icons.delete, color: VaultColors.onControl),
          child: Text(
            appText.deleteAllAssets,
            style: TextStyle(color: VaultColors.onControl),
          ),
          onPressed: () {
            if (actionInProgress) return;

            showDialog(
              context: context,
              builder: (context) => BulkDeleteDialog(
                title: appText.deleteAllAssets,
                onConfirm: (deletionOption) {
                  ref.read(bulkActionsProvider.notifier).deleteAssetsAllMods(
                        ref.read(filteredModsProvider),
                        deletionOption,
                      );
                },
              ),
            );
          },
        ),
        MenuItemButton(
          style: MenuItemButton.styleFrom(
            backgroundColor: VaultColors.menu,
            foregroundColor: VaultColors.onControl,
          ),
          leadingIcon: Icon(Icons.link, color: VaultColors.onControl),
          child: Text(
            appText.checkForAllInvalidUrls,
            style: TextStyle(color: VaultColors.onControl),
          ),
          onPressed: () {
            if (actionInProgress) return;

            showConfirmDialog(
              context,
              appText.checkAllUrlsConfirm,
              () {
                presentUrlChecks(
                    context,
                    ref
                        .read(bulkActionsProvider.notifier)
                        .checkUrlsAllMods(ref.read(filteredModsProvider)));
              },
              confirmLabel: appText.checkButton,
            );
          },
        ),
        MenuItemButton(
          style: MenuItemButton.styleFrom(
            backgroundColor: VaultColors.menu,
            foregroundColor: VaultColors.onControl,
          ),
          leadingIcon: Icon(Icons.edit, color: VaultColors.onControl),
          child: Text(
            appText.updateAllUrls,
            style: TextStyle(color: VaultColors.onControl),
          ),
          onPressed: () {
            if (actionInProgress) return;

            showUpdateUrlsDialog(
              context,
              ref,
              onConfirm: (oldUrlPrefix, newUrlPrefix, renameFile) {
                ref.read(bulkActionsProvider.notifier).updateUrlPrefixesAllMods(
                      ref.read(filteredModsProvider),
                      oldUrlPrefix.split('|'),
                      newUrlPrefix,
                      renameFile,
                    );
              },
            );
          },
        ),
      ],
      builder:
          (BuildContext context, MenuController controller, Widget? child) {
        return ElevatedButton.icon(
          onPressed: actionInProgress
              ? null
              : () {
                  if (controller.isOpen) {
                    controller.close();
                  } else {
                    controller.open();
                  }
                },
          label: Text(bulkActionsButtonText),
          icon: Icon(Icons.arrow_drop_down, size: 26),
        );
      },
    );
  }
}
