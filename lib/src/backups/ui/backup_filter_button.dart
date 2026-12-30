import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useMemoized;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupSortAndFilterProvider;
import 'package:tts_mod_vault/src/backups/catalog/backup_sort_and_filter_state.dart'
    show BackupMatchStatusEnum;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class BackupFilterButton extends HookConsumerWidget {
  const BackupFilterButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actionInProgress = ref.watch(actionInProgressProvider);
    final backupSortAndFilterState = ref.watch(backupSortAndFilterProvider);
    final backupSortAndFilterNotifier =
        ref.read(backupSortAndFilterProvider.notifier);

    final folders = useMemoized(() {
      return backupSortAndFilterState.backupFolders;
    }, [backupSortAndFilterState]);

    final selectedFolders = useMemoized(() {
      return backupSortAndFilterState.filteredBackupFolders;
    }, [backupSortAndFilterState]);

    final selectedMatchStatuses = useMemoized(() {
      return backupSortAndFilterState.filteredMatchStatuses;
    }, [backupSortAndFilterState]);

    final totalFilters = useMemoized(() {
      return selectedFolders.length + selectedMatchStatuses.length;
    }, [selectedFolders, selectedMatchStatuses]);

    final filtersText = useMemoized(() {
      return totalFilters > 0
          ? appText.filtersActive(totalFilters)
          : appText.filters;
    }, [totalFilters]);

    return SizedBox(
      height: 32,
      child: MenuAnchor(
        style: MenuStyle(
          backgroundColor: WidgetStateProperty.all(VaultColors.menu),
        ),
        builder: (context, controller, child) {
          return ElevatedButton.icon(
            label: Text(filtersText),
            onPressed: () {
              if (actionInProgress) return;

              if (controller.isOpen) {
                controller.close();
              } else {
                controller.open();
              }
            },
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(VaultColors.button),
              foregroundColor: WidgetStateProperty.all(VaultColors.onControl),
            ),
            icon: const Icon(Icons.filter_list, size: 20),
          );
        },
        menuChildren: [
          MenuItemButton(
            closeOnActivate: true,
            style: MenuItemButton.styleFrom(
              backgroundColor: VaultColors.menu,
              foregroundColor: VaultColors.onControl,
              iconColor: VaultColors.onControl,
            ),
            onPressed: () {
              backupSortAndFilterNotifier.clearFilteredFolders();
              backupSortAndFilterNotifier.clearFilteredMatchStatuses();
            },
            child: Row(
              spacing: 8,
              children: [
                Icon(Icons.clear),
                Expanded(
                  child: Text(
                    appText.clearAll,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: VaultColors.menuLine),
          if (folders.isNotEmpty)
            SubmenuButton(
              leadingIcon: Icon(
                Icons.check,
                color: selectedFolders.isNotEmpty
                    ? VaultColors.onControl
                    : Colors.transparent,
              ),
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(VaultColors.menu),
                foregroundColor: WidgetStateProperty.all(VaultColors.onControl),
                iconColor: WidgetStateProperty.all(VaultColors.onControl),
              ),
              menuStyle: MenuStyle(
                backgroundColor: WidgetStateProperty.all(VaultColors.menu),
              ),
              menuChildren: [
                MenuItemButton(
                  closeOnActivate: false,
                  style: MenuItemButton.styleFrom(
                    backgroundColor: VaultColors.menu,
                    foregroundColor: VaultColors.onControl,
                    iconColor: VaultColors.onControl,
                  ),
                  onPressed: () =>
                      backupSortAndFilterNotifier.clearFilteredFolders(),
                  child: Row(
                    spacing: 8,
                    children: [
                      Icon(Icons.clear),
                      Expanded(
                        child: Text(
                          appText.clearAll,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, color: VaultColors.menuLine),
                ...folders.map((folder) {
                  final isSelected = selectedFolders.contains(folder);

                  return MenuItemButton(
                    closeOnActivate: false,
                    style: MenuItemButton.styleFrom(
                      backgroundColor: VaultColors.menu,
                      foregroundColor: VaultColors.onControl,
                      iconColor: VaultColors.onControl,
                    ),
                    onPressed: () {
                      if (isSelected) {
                        backupSortAndFilterNotifier
                            .removeFilteredFolder(folder);
                      } else {
                        backupSortAndFilterNotifier.addFilteredFolder(folder);
                      }
                    },
                    child: Row(
                      spacing: 8,
                      children: [
                        Icon(isSelected
                            ? Icons.check_box
                            : Icons.check_box_outline_blank),
                        Expanded(
                          child: Text(
                            folder,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
              child: SizedBox(
                width: 110,
                child: Text(
                  selectedFolders.isEmpty
                      ? appText.folders
                      : appText.foldersActive(selectedFolders.length),
                ),
              ),
            ),
          SubmenuButton(
            leadingIcon: Icon(
              Icons.check,
              color: selectedMatchStatuses.isNotEmpty
                  ? VaultColors.onControl
                  : Colors.transparent,
            ),
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(VaultColors.menu),
              foregroundColor: WidgetStateProperty.all(VaultColors.onControl),
              iconColor: WidgetStateProperty.all(VaultColors.onControl),
            ),
            menuStyle: MenuStyle(
              backgroundColor: WidgetStateProperty.all(VaultColors.menu),
            ),
            menuChildren: [
              MenuItemButton(
                closeOnActivate: false,
                style: MenuItemButton.styleFrom(
                  backgroundColor: VaultColors.menu,
                  foregroundColor: VaultColors.onControl,
                  iconColor: VaultColors.onControl,
                ),
                onPressed: () =>
                    backupSortAndFilterNotifier.clearFilteredMatchStatuses(),
                child: Row(
                  spacing: 8,
                  children: [
                    Icon(Icons.clear),
                    Expanded(
                      child: Text(
                        appText.clearAll,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: VaultColors.menuLine),
              ...BackupMatchStatusEnum.values.map((status) {
                final isSelected = selectedMatchStatuses.contains(status);

                return MenuItemButton(
                  closeOnActivate: false,
                  style: MenuItemButton.styleFrom(
                    backgroundColor: VaultColors.menu,
                    foregroundColor: VaultColors.onControl,
                    iconColor: VaultColors.onControl,
                  ),
                  onPressed: () {
                    if (isSelected) {
                      backupSortAndFilterNotifier
                          .removeFilteredMatchStatus(status);
                    } else {
                      backupSortAndFilterNotifier
                          .addFilteredMatchStatus(status);
                    }
                  },
                  child: Row(
                    spacing: 8,
                    children: [
                      Icon(isSelected
                          ? Icons.check_box
                          : Icons.check_box_outline_blank),
                      Expanded(
                        child: Text(
                          status.label,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
            child: SizedBox(
              width: 110,
              child: Text(
                selectedMatchStatuses.isEmpty
                    ? appText.matchingMod
                    : appText.matchingModActive(selectedMatchStatuses.length),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
