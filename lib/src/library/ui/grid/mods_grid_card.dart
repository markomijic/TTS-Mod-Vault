import 'dart:io' show File;
import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/gestures.dart'
    show kPrimaryButton, kSecondaryButton, PointerDeviceKind;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/shared/widgets/grid_card_style.dart'
    show GridCardTitle, gridCardDecoration;
import 'package:tts_mod_vault/src/shared/widgets/grid_cover.dart'
    show GridCover;
import 'package:flutter/services.dart' show HardwareKeyboard;
import 'package:flutter_hooks/flutter_hooks.dart' show useMemoized, useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, ProviderListenableSelect, WidgetRef;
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

class ModsGridCard extends HookConsumerWidget {
  final Mod mod;
  final ValueListenable<bool> badgeBlur;

  const ModsGridCard({super.key, required this.mod, required this.badgeBlur});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (showTitleOnCards, showBackupState, showCompleteTick) = ref.watch(
      settingsProvider.select(
        (s) => (s.showTitleOnCards, s.showBackupState, s.showCompleteTick),
      ),
    );
    final isSelected = ref.watch(
      multiModsProvider.select((paths) => paths.contains(mod.jsonFilePath)),
    );

    final isHovered = useState(false);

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

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => isHovered.value = true,
      onExit: (_) => isHovered.value = false,
      child: Listener(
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
        child: AnimatedContainer(
          duration: Duration(milliseconds: 150),
          decoration: gridCardDecoration(
            selected: isSelected,
            hovered: isHovered.value,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(VaultShapes.cardRadius - 4),
            child: Stack(
              children: [
                if (imageExists)
                  Positioned.fill(child: GridCover(mod.imageFilePath!)),
                if (!imageExists && !showTitleOnCards)
                  Container(
                    color: VaultColors.row,
                    alignment: Alignment.center,
                    child: Text(
                      mod.saveName.isNotEmpty ? mod.saveName : mod.jsonFileName,
                      maxLines: 5,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                if (!imageExists && showTitleOnCards)
                  Container(
                    color: VaultColors.row,
                    alignment: Alignment.center,
                    child: Icon(Icons.extension_sharp, size: 48),
                  ),
                if (showTitleOnCards || mod.modType == ModTypeEnum.save)
                  GridCardTitle(
                    mod.modType != ModTypeEnum.save
                        ? mod.saveName
                        : '${mod.jsonFileName}\n${mod.saveName}',
                  ),
                if (showCompleteTick &&
                    mod.modType != ModTypeEnum.savedObject &&
                    mod.isDownloadComplete)
                  Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: CustomTooltip(
                        waitDuration: const Duration(milliseconds: 300),
                        message: appText.allAssetsDownloaded,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.all(
                              Radius.circular(4),
                            ),
                            color: Colors.black.withAlpha(180),
                          ),
                          padding: const EdgeInsets.all(2),
                          child: const Icon(
                            Icons.check_circle,
                            size: 22,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ),
                  ),
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: ClipRect(
                      child: ValueListenableBuilder<bool>(
                        valueListenable: badgeBlur,
                        builder: (context, enabled, child) => BackdropFilter(
                          enabled: enabled,
                          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                          child: child,
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(4)),
                            color: Colors.black.withAlpha(180),
                          ),
                          padding: EdgeInsets.all(2),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              spacing: 4,
                              children: [
                                CustomTooltip(
                                  waitDuration: Duration(milliseconds: 300),
                                  message: filesMessage,
                                  child: Text(
                                    "${mod.existingAssetCount}/${mod.assetCount}",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      color:
                                          mod.existingAssetCount ==
                                              mod.assetCount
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
                                      mod.audioVisibility ==
                                              AudioAssetVisibility.alwaysShow
                                          ? Icons.volume_up
                                          : Icons.volume_off,
                                      size: 20,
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
                                            mod.backup!.lastModifiedTimestamp
                                                .toString(),
                                          ) ??
                                          '',
                                      mod.backupStatus ==
                                              ExistingBackupStatusEnum.upToDate
                                          ? ''
                                          : appText.backupCounts(
                                              mod.backup!.totalAssetCount,
                                              mod.existingAssetCount,
                                            ),
                                    ),
                                    child: Icon(
                                      Icons.folder_zip_outlined,
                                      size: 20,
                                      color: backupStatusColor,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
