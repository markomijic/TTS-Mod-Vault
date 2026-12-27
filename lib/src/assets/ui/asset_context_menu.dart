import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart' show WidgetRef;
import 'package:tts_mod_vault/src/shared/widgets/clickable_popup_menu_item.dart'
    show ClickablePopupMenuItem;
import 'package:tts_mod_vault/src/library/ui/dialogs/replace_url_dialog.dart'
    show showReplaceUrlDialog;
import 'package:tts_mod_vault/src/assets/ui/shared_asset_helpers.dart'
    show buildSharedAssetSummary, sharingUnknown, showSharedAssetDialog;
import 'package:tts_mod_vault/src/downloads/ui/download_validation_dialog.dart'
    show showDownloadValidationResultsDialog;
import 'package:tts_mod_vault/src/library/ui/menus/context_menu_action.dart'
    show ContextMenuActionEnum;
import 'package:tts_mod_vault/src/assets/asset.dart'
    show Asset;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show deleteAssetsProvider;
import 'package:tts_mod_vault/src/downloads/download_rules.dart' show UrlStatus;
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider, selectedModProvider;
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

/// Shows the shared asset context menu (Open File, Open in Explorer, Open URL,
/// Check if invalid/shared, Copy, Download, Delete, Replace URL) at [position].
///
/// Used by both the URL list rows ([AssetsUrl]) and the PDF thumbnail tiles so
/// they share identical actions.
void showAssetContextMenu(
  BuildContext context,
  WidgetRef ref,
  Offset position,
  Asset asset,
  AssetTypeEnum type,
) {
  showMenu(
    context: context,
    color: Theme.of(context).scaffoldBackgroundColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
      side: BorderSide(color: Colors.white, width: 2),
    ),
    position: RelativeRect.fromLTRB(
      position.dx,
      position.dy,
      position.dx,
      position.dy,
    ),
    items: [
      if (asset.fileExists &&
          [
            AssetTypeEnum.audio,
            AssetTypeEnum.image,
            AssetTypeEnum.pdf,
          ].contains(type))
        ClickablePopupMenuItem(
          value: ContextMenuActionEnum.openFile,
          child: Row(
            spacing: 8,
            children: [Icon(Icons.file_open), Text(appText.openFile)],
          ),
        ),
      if (asset.fileExists)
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
      if (!asset.fileExists)
        ClickablePopupMenuItem(
          value: ContextMenuActionEnum.download,
          child: Row(
            spacing: 8,
            children: [Icon(Icons.download), Text(appText.download)],
          ),
        ),
      if (asset.fileExists)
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
        case ContextMenuActionEnum.openFile:
          if (asset.filePath != null && asset.filePath!.isNotEmpty) {
            openFile(asset.filePath!);
          }
          break;

        case ContextMenuActionEnum.openInExplorer:
          if (asset.filePath != null && asset.filePath!.isNotEmpty) {
            openInFileExplorer(asset.filePath!);
          }
          break;

        case ContextMenuActionEnum.openInBrowser:
          final result = await openUrl(asset.url);
          if (!result && context.mounted) {
            showSnackBar(context, appText.failedToOpen(asset.url));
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
              asset.filePath != null && asset.filePath!.isNotEmpty
                  ? getFileNameFromPath(asset.filePath ?? '')
                  : getFileNameFromURL(asset.url),
            );
          }
          break;

        case ContextMenuActionEnum.replaceUrl:
          final selectedMod = ref.read(selectedModProvider);
          if (selectedMod == null || !context.mounted) break;

          showReplaceUrlDialog(context, ref, asset, type, selectedMod);
          break;

        case ContextMenuActionEnum.download:
          final selectedMod = ref.read(selectedModProvider);
          if (selectedMod == null) break;

          final downloaded = await ref
              .read(downloadProvider.notifier)
              .downloadFiles(
                modAssetListUrls: [asset.url],
                type: type,
                mod: selectedMod,
              );
          if (context.mounted && downloaded.validation != null) {
            await showDownloadValidationResultsDialog(context, [
              downloaded.validation!,
            ]);
          }
          break;

        case ContextMenuActionEnum.checkUrl:
          if (!context.mounted) break;

          final status = await ref
              .read(downloadProvider.notifier)
              .checkUrl(asset.url);

          if (!context.mounted) break;
          showSnackBar(
            context,
            switch (status) {
              UrlStatus.live => appText.urlIsValid,
              UrlStatus.invalid => appText.urlIsNotValid,
              UrlStatus.unknown => appText.urlIsUnchecked,
            },
          );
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
                    : sharingUnknown);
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
              .deleteSingleAsset(asset.filePath, type, selectedMod);

          if (!context.mounted) break;
          if (deleted) {
            await ref
                .read(modsProvider.notifier)
                .updateSelectedMod(selectedMod);
            final filename = getFileNameFromURL(asset.url);
            await ref.read(modsProvider.notifier).refreshModsWithSharedAssets({
              filename,
            }, excludeEntryKey: selectedMod.entryKey);
          }
          break;

        default:
          break;
      }
    }
  });
}
