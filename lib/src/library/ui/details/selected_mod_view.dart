import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart'
    show
        useEffect,
        useFocusNode,
        useMemoized,
        useScrollController,
        useState,
        useTextEditingController;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/assets/ui/assets_tooltip.dart'
    show HelpTooltip;
import 'package:tts_mod_vault/src/assets/ui/assets_url.dart' show AssetsUrl;
import 'package:tts_mod_vault/src/assets/ui/pdf_thumbnail.dart'
    show PdfThumbnail;
import 'package:tts_mod_vault/src/library/ui/details/selected_mod_action_buttons.dart'
    show SelectedModActionButtons;
import 'package:tts_mod_vault/src/library/ui/multi_select_view.dart'
    show MultiSelectView;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/shared/widgets/scrollbar_strip.dart'
    show ScrollbarStrip;
import 'package:tts_mod_vault/src/assets/asset.dart'
    show Asset;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/library/mod.dart'
    show AudioAssetVisibility, Mod, ModTypeEnum;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show
        modsProvider,
        multiModsProvider,
        selectedModProvider,
        selectedModTypeProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show settingsProvider;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

enum ExistingAssetsFilter {
  all,
  missingOnly,
  downloadedOnly;

  String get label => switch (this) {
        all => appText.all,
        missingOnly => appText.missing,
        downloadedOnly => appText.downloaded,
      };
}

abstract class _ListItem {}

class _HeaderItem extends _ListItem {
  final AssetTypeEnum type;
  final List<Asset> assets;
  final bool hasMissingFiles;

  _HeaderItem({
    required this.type,
    required this.assets,
    required this.hasMissingFiles,
  });
}

class _AssetItem extends _ListItem {
  final Asset asset;
  final AssetTypeEnum type;

  _AssetItem({required this.asset, required this.type});
}

class SelectedModView extends HookConsumerWidget {
  const SelectedModView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedMod = ref.watch(selectedModProvider);
    final selectedModType = ref.watch(selectedModTypeProvider);
    final multiSelectMods = ref.watch(multiModsProvider);

    // Show multi-select view when 2+ mods selected
    if (multiSelectMods.length >= 2) {
      return const MultiSelectView();
    }

    // Show "Select a mod" message when nothing is selected
    if (selectedMod == null) {
      return Column(
        children: [
          Container(
            alignment: Alignment.topLeft,
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.white, width: 2)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    appText.selectEntry(selectedModType.label),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 4, left: 4, right: 4),
                  child: HelpTooltip(),
                ),
              ],
            ),
          ),
        ],
      );
    }

    // Show single mod view
    return _SelectedModViewComponent(selectedMod: selectedMod);
  }
}

class _SelectedModViewComponent extends HookConsumerWidget {
  final Mod selectedMod;

  const _SelectedModViewComponent({required this.selectedMod});

  List<_ListItem> _buildListItems() {
    final List<_ListItem> items = [];

    for (final type in AssetTypeEnum.values) {
      final assets = selectedMod.getAssetsByType(type);

      if (assets.isNotEmpty) {
        // Add header
        items.add(
          _HeaderItem(
            type: type,
            assets: assets,
            hasMissingFiles: assets.any((e) => !e.fileExists),
          ),
        );

        // Add all assets for this type
        for (final asset in assets) {
          items.add(_AssetItem(asset: asset, type: type));
        }
      }
    }

    return items;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedAssetTypeFilter = useState<AssetTypeEnum?>(null);
    final downloadFilter = useState(ExistingAssetsFilter.all);
    final showInvalidOnly = useState(false);
    final showPdfThumbnails = useState(
      ref.read(settingsProvider).showPdfThumbnails,
    );
    ref.listen(settingsProvider, (before, settings) {
      if (before?.showPdfThumbnails != settings.showPdfThumbnails) {
        showPdfThumbnails.value = settings.showPdfThumbnails;
      }
    });
    final isSearchActive = useState(false);
    final searchQuery = useState('');
    final searchController = useTextEditingController();
    final searchFocusNode = useFocusNode();
    // Another entry starts at the top.
    final scroll = useScrollController(keys: [selectedMod.jsonFileName]);

    useEffect(() {
      void onFocusChange() {
        if (!searchFocusNode.hasFocus && searchController.text.isEmpty) {
          isSearchActive.value = false;
        }
      }

      searchFocusNode.addListener(onFocusChange);
      return () => searchFocusNode.removeListener(onFocusChange);
    }, []);


    final listItems = useMemoized(() => _buildListItems(), [selectedMod]);
    final availableAssetTypes = useMemoized(() {
      return AssetTypeEnum.values.where((type) {
        return selectedMod.getAssetsByType(type).isNotEmpty;
      }).toList();
    }, [selectedMod]);

    useEffect(() {
      selectedAssetTypeFilter.value = null;
      showInvalidOnly.value = false;
      isSearchActive.value = false;
      searchQuery.value = '';
      searchController.clear();
      return null;
    }, [selectedMod.jsonFilePath]);

    // After a change, a filter can lose its chip. Then it would hide everything,
    // and nobody could turn it off.
    useEffect(() {
      if (!availableAssetTypes.contains(selectedAssetTypeFilter.value)) {
        selectedAssetTypeFilter.value = null;
      }
      if (selectedMod.invalidUrls?.isEmpty ?? true) {
        showInvalidOnly.value = false;
      }
      return null;
    }, [selectedMod]);

    final title = useMemoized(() {
      return switch (selectedMod.modType) {
        ModTypeEnum.mod => selectedMod.saveName,
        ModTypeEnum.save =>
          '${selectedMod.jsonFileName}\n${selectedMod.saveName}',
        ModTypeEnum.savedObject => selectedMod.saveName,
      };
    }, [selectedMod]);

    final typesWithVisibleAssets = useMemoized(() {
      if (searchQuery.value.isEmpty) return null;
      return listItems
          .whereType<_AssetItem>()
          .where(
            (item) => item.asset.url.toLowerCase().contains(
              searchQuery.value.toLowerCase(),
            ),
          )
          .map((item) => item.type)
          .toSet();
    }, [listItems, searchQuery.value]);

    bool assetPassesFilters(Asset asset) {
      if (downloadFilter.value == ExistingAssetsFilter.missingOnly &&
          asset.fileExists) {
        return false;
      }
      if (downloadFilter.value == ExistingAssetsFilter.downloadedOnly &&
          !asset.fileExists) {
        return false;
      }
      if (showInvalidOnly.value &&
          !(selectedMod.invalidUrls?.contains(asset.url) ?? false)) {
        return false;
      }
      if (searchQuery.value.isNotEmpty &&
          !asset.url.toLowerCase().contains(searchQuery.value.toLowerCase())) {
        return false;
      }
      return true;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.white, width: 2)),
          ),
          alignment: Alignment.topLeft,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 4, right: 4),
                child: HelpTooltip(),
              ),
            ],
          ),
        ),
        Container(
          color: Theme.of(context).scaffoldBackgroundColor,
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              MenuAnchor(
                style: MenuStyle(
                  backgroundColor: WidgetStateProperty.all(Colors.white),
                ),
                builder: (context, controller, child) {
                  return ElevatedButton.icon(
                    onPressed: () {
                      if (controller.isOpen) {
                        controller.close();
                      } else {
                        controller.open();
                      }
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(Colors.white),
                      foregroundColor: WidgetStateProperty.all(Colors.black),
                    ),
                    icon: Icon(Icons.arrow_drop_down, size: 26),
                    label: Text(downloadFilter.value.label),
                  );
                },
                menuChildren: [
                  ...ExistingAssetsFilter.values.map((filter) {
                    final isSelected = downloadFilter.value == filter;
                    return MenuItemButton(
                      closeOnActivate: true,
                      style: MenuItemButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        iconColor: Colors.black,
                      ),
                      child: Row(
                        spacing: 8,
                        children: [
                          Icon(isSelected ? Icons.check : null),
                          Expanded(
                            child: Text(
                              filter.label,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      onPressed: () => downloadFilter.value = filter,
                    );
                  }),
                ],
              ),
              if (selectedMod.hasAudioAssets) ...[
                _AudioAssetsButton(selectedMod: selectedMod),
              ],
              isSearchActive.value
                  ? SizedBox(
                      width: 300,
                      height: 32,
                      child: TextField(
                        controller: searchController,
                        focusNode: searchFocusNode,
                        autofocus: true,
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 20),
                          prefixIcon: Icon(Icons.search, color: Colors.black),
                          suffixIcon: IconButton(
                            icon: Icon(
                              Icons.clear,
                              color: Colors.black,
                              size: 17,
                            ),
                            onPressed: () {
                              searchController.clear();
                              searchQuery.value = '';
                              isSearchActive.value = false;
                            },
                          ),
                          hintText: appText.search,
                          hintStyle: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onChanged: (value) => searchQuery.value = value,
                      ),
                    )
                  : SizedBox(
                      height: 32,
                      width: 32,
                      child: ElevatedButton(
                        onPressed: () {
                          isSearchActive.value = true;
                          searchFocusNode.requestFocus();
                        },
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(
                            Colors.white,
                          ),
                          foregroundColor: WidgetStateProperty.all(
                            Colors.black,
                          ),
                          padding: WidgetStateProperty.all(EdgeInsets.zero),
                          shape: WidgetStateProperty.all(CircleBorder()),
                        ),
                        child: Icon(Icons.search, size: 20),
                      ),
                    ),
              if (selectedMod.invalidUrls != null &&
                  selectedMod.invalidUrls!.isNotEmpty)
                FilterChip(
                  mouseCursor: SystemMouseCursors.click,
                  showCheckmark: false,
                  label: Text(appText.invalid),
                  selected: showInvalidOnly.value,
                  onSelected: (v) => showInvalidOnly.value = v,
                  selectedColor: Colors.red[500],
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 7,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ...availableAssetTypes.map((type) {
                return FilterChip(
                  mouseCursor: SystemMouseCursors.click,
                  showCheckmark: false,
                  label: Text(type.label),
                  selected: selectedAssetTypeFilter.value == type,
                  onSelected: (selected) {
                    selectedAssetTypeFilter.value = selected ? type : null;
                  },
                  selectedColor: Colors.white,
                  checkmarkColor: Colors.white,
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                );
              }),
            ],
          ),
        ),
        Expanded(
          child: ScrollbarStrip(
            controller: scroll,
            child: ListView.builder(
              key: ValueKey(selectedMod.jsonFileName),
              controller: scroll,
              itemCount: listItems.length,
              itemBuilder: (context, index) {
                final item = listItems[index];

                if (item is _HeaderItem) {
                  // Filter by selected asset type - hide header if not matching
                  if (selectedAssetTypeFilter.value != null &&
                      item.type != selectedAssetTypeFilter.value) {
                    return const SizedBox.shrink();
                  }

                  // Hide header if search is active and no assets match
                  if (typesWithVisibleAssets != null &&
                      !typesWithVisibleAssets.contains(item.type)) {
                    return const SizedBox.shrink();
                  }

                  // Check if this is the first visible header
                  final isFirstHeader = !listItems.take(index).any((prevItem) {
                    if (prevItem is! _HeaderItem) return false;
                    if (selectedAssetTypeFilter.value != null &&
                        prevItem.type != selectedAssetTypeFilter.value) {
                      return false;
                    }
                    if (typesWithVisibleAssets != null &&
                        !typesWithVisibleAssets.contains(prevItem.type)) {
                      return false;
                    }
                    return true;
                  });

                  final header = _buildHeader(
                    context,
                    ref,
                    item,
                    selectedMod,
                    isFirstHeader,
                    showPdfThumbnails,
                  );

                  // For the PDF section in thumbnail mode, render all thumbnails
                  // in a wrapping grid directly under the header.
                  if (item.type == AssetTypeEnum.pdf && showPdfThumbnails.value) {
                    final visiblePdfs = item.assets
                        .where(assetPassesFilters)
                        .toList();
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        header,
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: visiblePdfs
                                .map((asset) => PdfThumbnail(asset: asset))
                                .toList(),
                          ),
                        ),
                      ],
                    );
                  }

                  return header;
                } else if (item is _AssetItem) {
                  // PDF thumbnails are rendered as a wrap under the header.
                  if (item.type == AssetTypeEnum.pdf && showPdfThumbnails.value) {
                    return const SizedBox.shrink();
                  }

                  // Filter by selected asset type
                  if (selectedAssetTypeFilter.value != null &&
                      item.type != selectedAssetTypeFilter.value) {
                    return const SizedBox.shrink();
                  }

                  // Filter by download status
                  if (downloadFilter.value == ExistingAssetsFilter.missingOnly &&
                      item.asset.fileExists) {
                    return const SizedBox.shrink();
                  }
                  if (downloadFilter.value ==
                          ExistingAssetsFilter.downloadedOnly &&
                      !item.asset.fileExists) {
                    return const SizedBox.shrink();
                  }

                  // Filter by invalid URLs
                  if (showInvalidOnly.value &&
                      !(selectedMod.invalidUrls?.contains(item.asset.url) ??
                          false)) {
                    return const SizedBox.shrink();
                  }

                  // Filter by search query
                  if (searchQuery.value.isNotEmpty &&
                      !item.asset.url.toLowerCase().contains(
                        searchQuery.value.toLowerCase(),
                      )) {
                    return const SizedBox.shrink();
                  }

                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 2),
                    child: AssetsUrl(asset: item.asset, type: item.type),
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ),
        SelectedModActionButtons(
          key: ValueKey(selectedMod.entryKey),
          selectedMod: selectedMod,
        ),
      ],
    );
  }

  Widget _buildHeader(
    BuildContext context,
    WidgetRef ref,
    _HeaderItem headerItem,
    Mod selectedMod,
    bool isFirstHeader,
    ValueNotifier<bool> showPdfThumbnails,
  ) {
    final actionInProgress = ref.watch(actionInProgressProvider);

    return Padding(
      padding: EdgeInsets.only(top: isFirstHeader ? 0.0 : 8.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.white, width: 2.0)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 2,
          children: [
            Text(
              headerItem.type.label,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            if (headerItem.hasMissingFiles && !actionInProgress)
              _MissingFilesButton(
                ref: ref,
                assetType: headerItem.type,
                selectedMod: selectedMod,
              ),
            if (headerItem.type == AssetTypeEnum.pdf && !actionInProgress)
              CustomTooltip(
                message: showPdfThumbnails.value
                    ? appText.showUrls
                    : appText.showThumbnails,
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () =>
                        showPdfThumbnails.value = !showPdfThumbnails.value,
                    child: Icon(
                      showPdfThumbnails.value ? Icons.link : Icons.grid_view,
                      size: 20,
                    ),
                  ),
                ),
              ),
            if (headerItem.type == AssetTypeEnum.image && !actionInProgress)
              _OpenImagesViewerButton(),
          ],
        ),
      ),
    );
  }
}

class _AudioAssetsButton extends ConsumerWidget {
  final Mod selectedMod;

  const _AudioAssetsButton({required this.selectedMod});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ignoreAudioAssets = ref.watch(settingsProvider).ignoreAudioAssets;
    final actionInProgress = ref.watch(actionInProgressProvider);

    return CustomTooltip(
      message: switch (selectedMod.audioVisibility) {
        AudioAssetVisibility.useGlobalSetting => appText.audioUsesGlobal(
          ignoreAudioAssets ? appText.audioHidden : appText.audioShown,
        ),
        AudioAssetVisibility.alwaysShow => appText.overrideShowAudioAssets,
        AudioAssetVisibility.alwaysHide => appText.overrideHideAudioAssets,
      },
      child: MenuAnchor(
        style: MenuStyle(
          backgroundColor: WidgetStateProperty.all(Colors.white),
        ),
        builder: (context, controller, child) {
          final hasOverride =
              selectedMod.audioVisibility !=
              AudioAssetVisibility.useGlobalSetting;

          final showingAudio = switch (selectedMod.audioVisibility) {
            AudioAssetVisibility.alwaysShow => true,
            AudioAssetVisibility.alwaysHide => false,
            AudioAssetVisibility.useGlobalSetting => !ignoreAudioAssets,
          };

          return IconButton(
            onPressed: actionInProgress
                ? null
                : () {
                    if (controller.isOpen) {
                      controller.close();
                    } else {
                      controller.open();
                    }
                  },
            mouseCursor: SystemMouseCursors.click,

            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(
                hasOverride ? Colors.blue : Colors.white,
              ),
              foregroundColor: WidgetStateProperty.all(
                hasOverride ? Colors.white : Colors.black,
              ),
            ),
            padding: EdgeInsets.zero, // removes default padding
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            icon: Icon(showingAudio ? Icons.volume_up : Icons.volume_off),
          );
        },
        menuChildren: [
          for (final (choice, icon, label) in [
            (
              AudioAssetVisibility.useGlobalSetting,
              Icons.settings,
              appText.useGlobalSetting,
            ),
            (
              AudioAssetVisibility.alwaysShow,
              Icons.volume_up,
              appText.showAudio,
            ),
            (
              AudioAssetVisibility.alwaysHide,
              Icons.volume_off,
              appText.hideAudio,
            ),
          ])
            MenuItemButton(
              closeOnActivate: true,
              style: MenuItemButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              onPressed: () async {
                try {
                  await ref.read(modsProvider.notifier).setAudioVisibility(
                    selectedMod.jsonFilePath,
                    choice,
                  );
                } catch (error) {
                  ref
                      .read(logProvider.notifier)
                      .error(
                        appText.audioSettingNotSaved(
                          selectedMod.saveName,
                          failureReason(error),
                        ),
                        mod: selectedMod,
                      );
                }
              },
              child: Row(
                spacing: 8,
                children: [
                  Icon(
                    selectedMod.audioVisibility == choice ? Icons.check : null,
                    color: Colors.black,
                  ),
                  Icon(icon, color: Colors.black),
                  Text(label),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _OpenImagesViewerButton extends StatelessWidget {
  const _OpenImagesViewerButton();

  @override
  Widget build(BuildContext context) {
    return CustomTooltip(
      message: appText.viewImages,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () async {
            if (context.mounted) {
              Navigator.of(context).pushNamed('/images-viewer');
            }
          },
          child: Icon(Icons.image, size: 20),
        ),
      ),
    );
  }
}

class _MissingFilesButton extends StatelessWidget {
  final WidgetRef ref;
  final AssetTypeEnum assetType;
  final Mod selectedMod;

  const _MissingFilesButton({
    required this.ref,
    required this.assetType,
    required this.selectedMod,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTooltip(
      message: appText.downloadMissingOfType(assetType.label.toLowerCase()),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () async {
            final urls = selectedMod
                .getAssetsByType(assetType)
                .map((e) => e.fileExists ? null : e.url)
                .nonNulls
                .toList();

            await ref
                .read(downloadProvider.notifier)
                .downloadFiles(
                  modAssetListUrls: urls,
                  type: assetType,
                  mod: selectedMod,
                );
          },
          child: Icon(Icons.download, size: 20),
        ),
      ),
    );
  }
}
