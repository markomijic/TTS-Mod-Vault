import 'dart:io' show File;

import 'package:tts_mod_vault/src/library/ui/list/list_item_text.dart'
    show ListItemText;
import 'package:tts_mod_vault/src/library/view_size.dart'
    show ViewSize, viewSizesProvider;
import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:flutter/gestures.dart'
    show PointerDeviceKind, kPrimaryButton, kSecondaryButton;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart' show HardwareKeyboard;
import 'package:flutter_hooks/flutter_hooks.dart' show useMemoized;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, ProviderListenableSelect, WidgetRef;
import 'package:tts_mod_vault/src/shared/widgets/cover_image.dart'
    show CoverImage;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/backups/backup_status.dart'
    show ExistingBackupStatusEnum;
import 'package:tts_mod_vault/src/library/mod.dart'
    show AudioAssetVisibility, Mod, ModTypeEnum;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider, multiModsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show settingsProvider;
import 'package:tts_mod_vault/src/library/ui/menus/mod_context_menu.dart'
    show showModContextMenu;
import 'package:tts_mod_vault/src/shared/formatting.dart' show formatTimestamp;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class ModsListItem extends HookConsumerWidget {
  final Mod mod;

  const ModsListItem({super.key, required this.mod});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = ref.watch(viewSizesProvider.select((sizes) => sizes.list));
    final cover = size.listCover;
    final (showBackupState, showCompleteTick) = ref.watch(
      settingsProvider.select((s) => (s.showBackupState, s.showCompleteTick)),
    );
    final isSelected = ref.watch(
      multiModsProvider.select((paths) => paths.contains(mod.jsonFilePath)),
    );

    final imageExists = useMemoized(() {
      return mod.imageFilePath != null
          ? File(mod.imageFilePath!).existsSync()
          : false;
    }, [mod.imageFilePath]);

    final filesMessage = useMemoized(() {
      final missingCount = mod.missingAssetCount;
      if (missingCount <= 0) return '';
      return appText.missingFiles(missingCount);
    }, [mod.missingAssetCount]);

    final backupStatusColor = useMemoized(
      () => switch (mod.backupStatus) {
        ExistingBackupStatusEnum.upToDate => Colors.green,
        ExistingBackupStatusEnum.outOfDate => Colors.red,
        ExistingBackupStatusEnum.assetCountMismatch => Colors.yellow,
        ExistingBackupStatusEnum.noBackup => Colors.black,
      },
      [mod.backupStatus],
    );

    return Listener(
      onPointerDown: (event) {
        if (ref.read(actionInProgressProvider)) {
          return;
        }

        final isCtrlPressed =
            event.kind == PointerDeviceKind.mouse &&
            (event.buttons == kPrimaryButton) &&
            (HardwareKeyboard.instance.isControlPressed ||
                HardwareKeyboard.instance.isMetaPressed);

        if (event.buttons == kSecondaryButton) {
          // Right-click
          ref.read(modsProvider.notifier).setSelectedMod(mod);
          showModContextMenu(context, ref, event.position, mod);
        } else if (event.buttons == kPrimaryButton) {
          // Left-click
          if (isCtrlPressed) {
            // Ctrl+Click: Toggle multi-selection
            final currentSelected = ref.read(multiModsProvider);
            final newSelected = Set<String>.from(currentSelected);

            if (newSelected.contains(mod.jsonFilePath)) {
              newSelected.remove(mod.jsonFilePath);
            } else {
              newSelected.add(mod.jsonFilePath);
            }

            ref.read(multiModsProvider.notifier).state = newSelected;
          } else {
            // Normal left-click: Single selection
            ref.read(modsProvider.notifier).setSelectedMod(mod);
          }
        }
      },
      child: Card(
        margin: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        color: VaultColors.row,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(VaultShapes.radius),
          side: BorderSide(
            color: isSelected ? VaultColors.selectedLine : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          spacing: 8,
          children: [
            SizedBox(
              width: cover,
              height: cover,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: imageExists
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(
                              VaultShapes.radius,
                            ),
                            child: Image(
                              image: ResizeImage(
                                CoverImage(File(mod.imageFilePath!)),
                                height:
                                    (cover *
                                            MediaQuery.devicePixelRatioOf(
                                              context,
                                            ))
                                        .ceil(),
                              ),
                              fit: BoxFit.fitHeight,
                            ),
                          )
                        : Container(
                            decoration: BoxDecoration(
                              color: VaultColors.chip,
                              borderRadius: BorderRadius.circular(
                                VaultShapes.radius,
                              ),
                            ),
                            child: Icon(Icons.image, size: cover * 0.6),
                          ),
                  ),
                  if (showCompleteTick &&
                      mod.modType != ModTypeEnum.savedObject &&
                      mod.isDownloadComplete)
                    Positioned(
                      left: 3,
                      top: 3,
                      child: CustomTooltip(
                        waitDuration: const Duration(milliseconds: 300),
                        message: appText.allAssetsDownloaded,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: Colors.black.withAlpha(180),
                          ),
                          padding: const EdgeInsets.all(1),
                          child: Icon(
                            Icons.check_circle,
                            size: size == ViewSize.large ? 20 : 14,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: ListItemText(
                size: size,
                nameSize: 24,
                name: mod.modType != ModTypeEnum.save
                    ? (mod.saveName.isNotEmpty
                          ? mod.saveName
                          : mod.jsonFileName)
                    : "${mod.saveName} - ${mod.jsonFileName}",
                info: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 4,
                  children: [
                    CustomTooltip(
                      waitDuration: Duration(milliseconds: 300),
                      message: filesMessage,
                      child: Text(
                        "${mod.existingAssetCount}/${mod.assetCount}",
                        style: TextStyle(
                          fontSize: ListItemText.infoSize(size),
                          fontWeight: FontWeight.w500,
                          color: mod.existingAssetCount == mod.assetCount
                              ? Colors.green
                              : Colors.white,
                        ),
                      ),
                    ),
                    if (mod.audioVisibility !=
                        AudioAssetVisibility.useGlobalSetting)
                      CustomTooltip(
                        waitDuration: Duration(milliseconds: 300),
                        message:
                            mod.audioVisibility ==
                                AudioAssetVisibility.alwaysShow
                            ? appText.overrideShowAudioAssets
                            : appText.audioAlwaysHiddenCard,
                        child: Icon(
                          mod.audioVisibility == AudioAssetVisibility.alwaysShow
                              ? Icons.volume_up
                              : Icons.volume_off,
                          size: size == ViewSize.large ? 28 : 20,
                          color: Colors.blue,
                        ),
                      ),
                    if (mod.backup != null && showBackupState)
                      CustomTooltip(
                        waitDuration: Duration(milliseconds: 300),
                        message: appText.backupDates(
                          formatTimestamp(mod.dateTimeStamp) ??
                              appText.notAvailable,
                          formatTimestamp(
                                mod.backup!.lastModifiedTimestamp.toString(),
                              ) ??
                              '',
                          mod.backupStatus == ExistingBackupStatusEnum.upToDate
                              ? ''
                              : appText.backupCounts(
                                  mod.backup!.totalAssetCount,
                                  mod.existingAssetCount,
                                ),
                        ),
                        child: Icon(
                          Icons.folder_zip_outlined,
                          size: size == ViewSize.large ? 28 : 20,
                          color: backupStatusColor,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
