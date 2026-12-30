import 'dart:io' show File;
import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/shared/widgets/clickable_popup_menu_item.dart'
    show ClickablePopupMenuItem;
import 'package:tts_mod_vault/src/library/ui/dialogs/replace_url_dialog.dart'
    show showReplaceUrlDialog;
import 'package:tts_mod_vault/src/assets/ui/shared_asset_helpers.dart'
    show buildSharedAssetSummary, sharingUnknown, showSharedAssetDialog;
import 'package:tts_mod_vault/src/library/ui/menus/context_menu_action.dart'
    show ContextMenuActionEnum;
import 'package:tts_mod_vault/src/assets/asset.dart' show Asset;
import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show deleteAssetsProvider;
import 'package:tts_mod_vault/src/downloads/download_rules.dart' show UrlStatus;
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show selectedModProvider, modsProvider;
import 'package:tts_mod_vault/src/shared/platform/clipboard.dart'
    show copyToClipboard;
import 'package:tts_mod_vault/src/shared/platform/files.dart'
    show getFileNameFromPath, openFile, openInFileExplorer;
import 'package:tts_mod_vault/src/shared/platform/url_launcher.dart'
    show openUrl;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;
import 'package:tts_mod_vault/src/assets/asset_name.dart'
    show getFileNameFromURL;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class ImagesViewerGridCard extends HookConsumerWidget {
  final Asset asset;

  const ImagesViewerGridCard({super.key, required this.asset});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void showImagesViewerGridCardContextMenu(
      BuildContext context,
      WidgetRef ref,
      Offset position,
      Asset asset,
    ) {
      showMenu(
        context: context,
        color: VaultColors.chip,
        shape: VaultShapes.panel,
        position: RelativeRect.fromLTRB(
          position.dx,
          position.dy,
          position.dx,
          position.dy,
        ),
        items: [
          ClickablePopupMenuItem(
            value: ContextMenuActionEnum.openFile,
            child: Row(
              spacing: 8,
              children: [Icon(Icons.file_open), Text(appText.openFile)],
            ),
          ),
          ClickablePopupMenuItem(
            value: ContextMenuActionEnum.openInExplorer,
            child: Row(
              spacing: 8,
              children: [
                Icon(Icons.folder_open),
                Text(appText.openInFileExplorer),
              ],
            ),
          ),
          ClickablePopupMenuItem(
            value: ContextMenuActionEnum.openInBrowser,
            child: Row(
              spacing: 8,
              children: [
                Icon(Icons.open_in_browser),
                Text(appText.openUrlInBrowser),
              ],
            ),
          ),
          ClickablePopupMenuItem(
            value: ContextMenuActionEnum.checkUrl,
            child: Row(
              spacing: 8,
              children: [Icon(Icons.link), Text(appText.checkIfInvalid)],
            ),
          ),
          ClickablePopupMenuItem(
            value: ContextMenuActionEnum.checkShared,
            child: Row(
              spacing: 8,
              children: [Icon(Icons.share), Text(appText.checkIfShared)],
            ),
          ),
          ClickablePopupMenuItem(
            value: ContextMenuActionEnum.copyUrl,
            child: Row(
              spacing: 8,
              children: [Icon(Icons.copy), Text(appText.copyUrl)],
            ),
          ),
          ClickablePopupMenuItem(
            value: ContextMenuActionEnum.copyFilename,
            child: Row(
              spacing: 8,
              children: [Icon(Icons.file_copy), Text(appText.copyFilename)],
            ),
          ),
          ClickablePopupMenuItem(
            value: ContextMenuActionEnum.deleteAsset,
            child: Row(
              spacing: 8,
              children: [Icon(Icons.delete), Text(appText.deleteAssetFile)],
            ),
          ),
          ClickablePopupMenuItem(
            value: ContextMenuActionEnum.replaceUrl,
            child: Row(
              spacing: 8,
              children: [Icon(Icons.find_replace), Text(appText.replaceUrl)],
            ),
          ),
        ],
      ).then((value) async {
        if (value != null) {
          switch (value) {
            case ContextMenuActionEnum.openInBrowser:
              openUrl(asset.url);
              break;

            case ContextMenuActionEnum.openInExplorer:
              if (asset.filePath != null && asset.filePath!.isNotEmpty) {
                openInFileExplorer(asset.filePath!);
              }
              break;

            case ContextMenuActionEnum.openFile:
              if (asset.filePath != null && asset.filePath!.isNotEmpty) {
                openFile(asset.filePath!);
              }
              break;

            case ContextMenuActionEnum.copyUrl:
              if (context.mounted) {
                copyToClipboard(context, asset.url);
              }
              break;

            case ContextMenuActionEnum.copyFilename:
              if (context.mounted) {
                copyToClipboard(
                  context,
                  getFileNameFromPath(asset.filePath ?? ''),
                );
              }
              break;

            case ContextMenuActionEnum.replaceUrl:
              final mod = ref.read(selectedModProvider);
              if (context.mounted && mod != null) {
                showReplaceUrlDialog(
                  context,
                  ref,
                  asset,
                  AssetTypeEnum.image,
                  mod,
                );
              }
              break;

            case ContextMenuActionEnum.checkUrl:
              if (!context.mounted) break;

              final status = await ref
                  .read(downloadProvider.notifier)
                  .checkUrl(asset.url);

              if (!context.mounted) break;
              showSnackBar(context, switch (status) {
                UrlStatus.live => appText.urlIsValid,
                UrlStatus.invalid => appText.urlIsNotValid,
                UrlStatus.unknown => appText.urlIsUnchecked,
              });
              break;

            case ContextMenuActionEnum.checkShared:
              final selectedMod = ref.read(selectedModProvider);
              if (selectedMod == null || !context.mounted) break;

              final sharingMods = await ref
                  .read(deleteAssetsProvider.notifier)
                  .getModsSharingAsset(asset.url, selectedMod.entryKey);

              if (!context.mounted) break;
              if (sharingMods.isEmpty) {
                showSnackBar(
                  context,
                  ref.read(deleteAssetsProvider.notifier).canCheckSharing
                      ? appText.assetNotShared
                      : sharingUnknown,
                );
              } else {
                showSharedAssetDialog(context, sharingMods);
              }
              break;

            case ContextMenuActionEnum.deleteAsset:
              final selectedMod = ref.read(selectedModProvider);
              if (selectedMod == null || !context.mounted) break;

              final sharingMods = await ref
                  .read(deleteAssetsProvider.notifier)
                  .getModsSharingAsset(asset.url, selectedMod.entryKey);

              final isShared = sharingMods.isNotEmpty;
              final warning =
                  ref.read(deleteAssetsProvider.notifier).canCheckSharing
                  ? ''
                  : '$sharingUnknown\n\n';
              if (!context.mounted) break;
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                  child: AlertDialog(
                    title: Text(
                      isShared
                          ? appText.deleteSharedAssetFile
                          : appText.deleteAssetFile,
                    ),
                    content: Text(
                      isShared
                          ? appText.deleteAnywayConfirm(
                              buildSharedAssetSummary(sharingMods),
                            )
                          : appText.deleteFileConfirm(
                              warning,
                              getFileNameFromURL(asset.url),
                            ),
                    ),
                    actions: [
                      if (isShared)
                        ElevatedButton(
                          onPressed: () =>
                              showSharedAssetDialog(dialogContext, sharingMods),
                          child: Text(appText.viewDetails),
                        ),
                      ElevatedButton(
                        onPressed: () => Navigator.of(dialogContext).pop(false),
                        child: Text(appText.cancel),
                      ),
                      ElevatedButton.icon(
                        style: primaryButtonStyle,
                        onPressed: () => Navigator.of(dialogContext).pop(true),
                        icon: Icon(Icons.delete),
                        label: Text(appText.delete),
                      ),
                    ],
                  ),
                ),
              );
              if (confirmed != true || !context.mounted) break;

              final deleted = await ref
                  .read(deleteAssetsProvider.notifier)
                  .deleteSingleAsset(
                    asset.filePath,
                    AssetTypeEnum.image,
                    selectedMod,
                  );

              if (!context.mounted) break;
              if (deleted) {
                await ref
                    .read(modsProvider.notifier)
                    .updateSelectedMod(selectedMod);
                final filename = getFileNameFromURL(asset.url);
                await ref
                    .read(modsProvider.notifier)
                    .refreshModsWithSharedAssets({
                      filename,
                    }, excludeEntryKey: selectedMod.entryKey);
                // The log isn't visible from this page.
                if (context.mounted) showSnackBar(context, appText.fileDeleted);
              } else {
                showSnackBar(context, appText.failedToDeleteFile);
              }
              break;

            default:
              break;
          }
        }
      });
    }

    final isHovered = useState(false);
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(VaultShapes.cardRadius),
          child: Image.file(
            File(asset.filePath!),
            height: 256,
            cacheHeight: (256 * MediaQuery.devicePixelRatioOf(context)).ceil(),
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: VaultColors.onControl,
                child: Center(
                  child: Text(
                    appText.failedToLoadImage,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ),
              );
            },
          ),
        ),
        GestureDetector(
          onTapUp: (details) => showImagesViewerGridCardContextMenu(
            context,
            ref,
            details.globalPosition,
            asset,
          ),
          onDoubleTap: () {
            if (asset.filePath != null && asset.filePath!.isNotEmpty) {
              openFile(asset.filePath!);
            }
          },
          onSecondaryTapUp: (details) => showImagesViewerGridCardContextMenu(
            context,
            ref,
            details.globalPosition,
            asset,
          ),
          child: MouseRegion(
            onEnter: (event) => isHovered.value = true,
            onExit: (event) => isHovered.value = false,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 150),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(VaultShapes.cardRadius),
                border: Border.all(
                  width: 4,
                  color: isHovered.value ? Colors.white : Colors.transparent,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
