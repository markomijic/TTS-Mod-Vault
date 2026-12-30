import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useEffect, useMemoized;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/backups/backup_status.dart'
    show ExistingBackupStatusEnum;
import 'package:tts_mod_vault/src/library/mod.dart' show ModTypeEnum;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show selectedModTypeProvider, sortAndFilterProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show settingsProvider;
import 'package:tts_mod_vault/src/library/filtering/sort_and_filter_state.dart';
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class FilterButton extends HookConsumerWidget {
  const FilterButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showBackupState = ref.watch(settingsProvider).showBackupState;
    final actionInProgress = ref.watch(actionInProgressProvider);
    final selectedModType = ref.watch(selectedModTypeProvider);
    final sortAndFilterState = ref.watch(sortAndFilterProvider);
    final sortAndFilterNotifier = ref.read(sortAndFilterProvider.notifier);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!showBackupState &&
            sortAndFilterState.filteredBackupStatuses.isNotEmpty) {
          sortAndFilterNotifier.clearFilteredBackupStatuses();
        }
      });

      return null;
    }, [showBackupState]);

    final folders = useMemoized(() {
      Set<String> folders = switch (selectedModType) {
        ModTypeEnum.mod => sortAndFilterState.modsFolders,
        ModTypeEnum.save => sortAndFilterState.savesFolders,
        ModTypeEnum.savedObject => sortAndFilterState.savedObjectsFolders,
      };

      return folders;
    }, [selectedModType, sortAndFilterState]);

    final selectedFolders = useMemoized(() {
      Set<String> selectedFolders = switch (selectedModType) {
        ModTypeEnum.mod => sortAndFilterState.filteredModsFolders,
        ModTypeEnum.save => sortAndFilterState.filteredSavesFolders,
        ModTypeEnum.savedObject =>
          sortAndFilterState.filteredSavedObjectsFolders,
      };

      return selectedFolders;
    }, [selectedModType, sortAndFilterState]);

    final selectedAssetCounts = useMemoized(() {
      return sortAndFilterState.filteredAssets;
    }, [sortAndFilterState]);

    final totalFilters = useMemoized(() {
      return selectedFolders.length +
          sortAndFilterState.filteredBackupStatuses.length +
          selectedAssetCounts.length;
    }, [selectedFolders, sortAndFilterState]);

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
            icon: Icon(Icons.filter_list, size: 20),
          );
        },
        menuChildren: [
          // Main "Clear all filters" item
          MenuItemButton(
            closeOnActivate: true,
            style: MenuItemButton.styleFrom(
              backgroundColor: VaultColors.menu,
              foregroundColor: VaultColors.onControl,
              iconColor: VaultColors.onControl,
            ),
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
            onPressed: () {
              sortAndFilterNotifier.clearFilteredBackupStatuses();
              sortAndFilterNotifier.clearFilteredFolders(selectedModType);
              sortAndFilterNotifier.clearFilteredAssets();
            },
          ),
          const Divider(height: 1, color: VaultColors.menuLine),

          // Main "Assets" submenu item
          SubmenuButton(
            menuStyle: MenuStyle(
              backgroundColor: WidgetStateProperty.all(VaultColors.menu),
            ),
            leadingIcon: Icon(
              Icons.check,
              color: selectedAssetCounts.isNotEmpty
                  ? VaultColors.onControl
                  : Colors.transparent,
            ),
            style: MenuItemButton.styleFrom(
              backgroundColor: VaultColors.menu,
              foregroundColor: VaultColors.onControl,
              iconColor: VaultColors.onControl,
            ),
            menuChildren: [
              // "Clear all" option
              MenuItemButton(
                closeOnActivate: false,
                style: MenuItemButton.styleFrom(
                  backgroundColor: VaultColors.menu,
                  foregroundColor: VaultColors.onControl,
                  iconColor: VaultColors.onControl,
                ),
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
                onPressed: () {
                  sortAndFilterNotifier.clearFilteredAssets();
                },
              ),
              const Divider(height: 1, color: VaultColors.menuLine),
              // Status section
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: Text(
                  appText.statusFilter,
                  style: TextStyle(
                    fontSize: 12,
                    color: VaultColors.onControl,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ...[FilterAssetsEnum.missing, FilterAssetsEnum.complete].map((
                assetFilter,
              ) {
                final isSelected = selectedAssetCounts.contains(assetFilter);
                return MenuItemButton(
                  closeOnActivate: false,
                  style: MenuItemButton.styleFrom(
                    backgroundColor: VaultColors.menu,
                    foregroundColor: VaultColors.onControl,
                    iconColor: VaultColors.onControl,
                  ),
                  child: Row(
                    spacing: 8,
                    children: [
                      Icon(
                        isSelected
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                      ),
                      Expanded(
                        child: Text(
                          assetFilter.label,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  onPressed: () {
                    if (isSelected) {
                      sortAndFilterNotifier.removeFilteredAssets(assetFilter);
                    } else {
                      sortAndFilterNotifier.addFilteredAssets(assetFilter);
                    }
                  },
                );
              }),
              const Divider(height: 1, color: VaultColors.menuLine),
              // Asset type section
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: Text(
                  appText.typeFilter,
                  style: TextStyle(
                    fontSize: 12,
                    color: VaultColors.onControl,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ...[
                FilterAssetsEnum.assetBundle,
                FilterAssetsEnum.audio,
                FilterAssetsEnum.image,
                FilterAssetsEnum.model,
                FilterAssetsEnum.pdf,
              ].map((assetFilter) {
                final isSelected = selectedAssetCounts.contains(assetFilter);
                return MenuItemButton(
                  closeOnActivate: false,
                  style: MenuItemButton.styleFrom(
                    backgroundColor: VaultColors.menu,
                    foregroundColor: VaultColors.onControl,
                    iconColor: VaultColors.onControl,
                  ),
                  child: Row(
                    spacing: 8,
                    children: [
                      Icon(
                        isSelected
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                      ),
                      Expanded(
                        child: Text(
                          assetFilter.label,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  onPressed: () {
                    if (isSelected) {
                      sortAndFilterNotifier.removeFilteredAssets(assetFilter);
                    } else {
                      sortAndFilterNotifier.addFilteredAssets(assetFilter);
                    }
                  },
                );
              }),
            ],
            child: SizedBox(
              width: 85,
              child: Text(
                selectedAssetCounts.isEmpty
                    ? appText.assets
                    : appText.assetsActive(selectedAssetCounts.length),
              ),
            ),
          ),

          // Main "Folders" submenu item
          SubmenuButton(
            menuStyle: MenuStyle(
              backgroundColor: WidgetStateProperty.all(VaultColors.menu),
            ),
            leadingIcon: Icon(
              Icons.check,
              color: selectedFolders.isNotEmpty
                  ? VaultColors.onControl
                  : Colors.transparent,
            ),
            style: MenuItemButton.styleFrom(
              backgroundColor: VaultColors.menu,
              foregroundColor: VaultColors.onControl,
              iconColor: VaultColors.onControl,
            ),
            menuChildren: [
              // "Clear all" option
              MenuItemButton(
                closeOnActivate: false,
                style: MenuItemButton.styleFrom(
                  backgroundColor: VaultColors.menu,
                  foregroundColor: VaultColors.onControl,
                  iconColor: VaultColors.onControl,
                ),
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
                onPressed: () {
                  sortAndFilterNotifier.clearFilteredFolders(selectedModType);
                },
              ),

              // Divider between "Clear all" and individual folders
              if (folders.isNotEmpty)
                const Divider(height: 1, color: VaultColors.menuLine),

              // Individual folder options
              ...folders.map((folder) {
                final isSelected = selectedFolders.contains(folder);

                return MenuItemButton(
                  closeOnActivate: false,
                  style: MenuItemButton.styleFrom(
                    backgroundColor: VaultColors.menu,
                    foregroundColor: VaultColors.onControl,
                    iconColor: VaultColors.onControl,
                  ),
                  child: Row(
                    spacing: 8,
                    children: [
                      Icon(
                        isSelected
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                      ),
                      Expanded(
                        child: Text(folder, overflow: TextOverflow.ellipsis),
                      ),
                    ],
                  ),
                  onPressed: () {
                    if (isSelected) {
                      sortAndFilterNotifier.removeFilteredFolder(
                        folder,
                        selectedModType,
                      );
                    } else {
                      sortAndFilterNotifier.addFilteredFolder(
                        folder,
                        selectedModType,
                      );
                    }
                  },
                );
              }),

              // Show message if no folders available
              if (folders.isEmpty)
                Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(appText.noFoldersAvailable),
                ),
            ],
            child: SizedBox(
              width: 85,
              child: Text(
                selectedFolders.isEmpty
                    ? appText.folders
                    : appText.foldersActive(selectedFolders.length),
              ),
            ),
          ),

          // Main "Backups" submenu item
          if (showBackupState)
            SubmenuButton(
              leadingIcon: Icon(
                Icons.check,
                color: sortAndFilterState.filteredBackupStatuses.isNotEmpty
                    ? VaultColors.onControl
                    : Colors.transparent,
              ),
              menuStyle: MenuStyle(
                backgroundColor: WidgetStateProperty.all(VaultColors.menu),
              ),
              style: MenuItemButton.styleFrom(
                backgroundColor: VaultColors.menu,
                foregroundColor: VaultColors.onControl,
                iconColor: VaultColors.onControl,
              ),
              menuChildren: [
                // "Clear all" option
                MenuItemButton(
                  closeOnActivate: false,
                  style: MenuItemButton.styleFrom(
                    backgroundColor: VaultColors.menu,
                    foregroundColor: VaultColors.onControl,
                    iconColor: VaultColors.onControl,
                  ),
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
                  onPressed: () {
                    sortAndFilterNotifier.clearFilteredBackupStatuses();
                  },
                ),

                // Divider between "Clear all" and backup status options
                const Divider(height: 1, color: VaultColors.menuLine),

                // Generate backup status options dynamically from enum
                ...ExistingBackupStatusEnum.values.map((status) {
                  final isSelected = sortAndFilterState.filteredBackupStatuses
                      .contains(status);

                  return MenuItemButton(
                    closeOnActivate: false,
                    style: MenuItemButton.styleFrom(
                      backgroundColor: VaultColors.menu,
                      foregroundColor: VaultColors.onControl,
                      iconColor: VaultColors.onControl,
                    ),
                    child: Row(
                      spacing: 8,
                      children: [
                        Icon(
                          isSelected
                              ? Icons.check_box
                              : Icons.check_box_outline_blank,
                        ),
                        Expanded(
                          child: Text(
                            status.label,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    onPressed: () {
                      if (isSelected) {
                        sortAndFilterNotifier.removeFilteredBackupStatus(
                          status,
                        );
                      } else {
                        sortAndFilterNotifier.addFilteredBackupStatus(status);
                      }
                    },
                  );
                }),
              ],
              child: SizedBox(
                width: 85,
                child: Text(
                  sortAndFilterState.filteredBackupStatuses.isEmpty
                      ? appText.backups
                      : appText.backupsActive(
                          sortAndFilterState.filteredBackupStatuses.length,
                        ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
