import 'package:tts_mod_vault/src/shared/platform/desktop_picker.dart';
import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/updates/startup_update.dart'
    show updateChecksProvider;
import 'package:flutter_hooks/flutter_hooks.dart' show useRef, useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/backups/ui/dialogs/import_json_dialog.dart'
    show ImportJsonDialog;
import 'package:tts_mod_vault/src/workshop/ui/download_mod_by_id_dialog.dart'
    show DownloadModsDialog;
import 'package:tts_mod_vault/src/settings/ui/settings_dialog.dart'
    show SettingsDialog;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show AppPage, actionInProgressProvider, selectedPageProvider;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show cleanupProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show importBackupProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/backups/restore/import_backup.dart'
    show JsonConflictChoice;
import 'package:tts_mod_vault/src/backups/ui/dialogs/json_conflict_dialog.dart'
    show showJsonConflictDialog;
import 'package:tts_mod_vault/src/shared/dialogs/confirmation.dart'
    show showConfirmDialog, showConfirmDialogWithCheckbox;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;
import 'package:tts_mod_vault/src/app/help/help_dialog.dart'
    show showHelpDialog;

class Sidebar extends HookConsumerWidget {
  final double width;
  const Sidebar({super.key, required this.width});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isHovered = useState(false);
    final hoverTimer = useRef<Timer?>(null);

    final actionInProgress = ref.watch(actionInProgressProvider);
    final backupsDir = ref.watch(directoriesProvider).backupsDir;
    final scaffoldBackgroundColor = Theme.of(context).scaffoldBackgroundColor;

    return MouseRegion(
      onEnter: (_) {
        hoverTimer.value?.cancel();
        hoverTimer.value = Timer(
          const Duration(milliseconds: 300),
          () => isHovered.value = true,
        );
      },
      onExit: (_) {
        hoverTimer.value?.cancel();
        isHovered.value = false;
      },
      child: Container(
        width: isHovered.value ? 270 : width,
        decoration: BoxDecoration(
          gradient: isHovered.value
              ? LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    scaffoldBackgroundColor,
                    scaffoldBackgroundColor.withValues(alpha: 0.9),
                    scaffoldBackgroundColor.withValues(alpha: 0.9),
                    scaffoldBackgroundColor.withValues(alpha: 0.7),
                    scaffoldBackgroundColor.withValues(alpha: 0),
                  ],
                )
              : null,
          color: isHovered.value ? null : scaffoldBackgroundColor,
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                _SidebarItem(
                  icon: Icons.extension_sharp,
                  label: 'Mods',
                  isExpanded: isHovered.value,
                  isDisabled: actionInProgress,
                  onPressed: () {
                    ref.read(selectedPageProvider.notifier).state =
                        AppPage.mods;
                  },
                ),
                if (backupsDir.isNotEmpty)
                  _SidebarItem(
                    icon: Icons.folder_zip,
                    label: 'Backups',
                    isExpanded: isHovered.value,
                    isDisabled: actionInProgress,
                    onPressed: () {
                      ref.read(selectedPageProvider.notifier).state =
                          AppPage.backups;
                    },
                  ),
                _GradientDivider(isExpanded: isHovered.value),
                _SidebarItem(
                  icon: Icons.refresh,
                  label: 'Refresh',
                  isExpanded: isHovered.value,
                  isDisabled: actionInProgress,
                  onPressed: () => showConfirmDialogWithCheckbox(
                    context,
                    title: 'Refresh all data?',
                    onConfirm: (checkboxValue) async => await ref
                        .read(modsProvider.notifier)
                        .loadModsData(clearCache: checkboxValue),
                    checkboxInfoMessage:
                        "This option also discards saved information about your backups and the results of URL checks\n\nBackups are read again, which takes longer if you have many\n\nYour asset files won't be affected",
                    checkboxLabel: "Clear Vault cache",
                  ),
                ),
                _SidebarItem(
                  icon: Icons.delete_sweep,
                  label: 'Cleanup',
                  isExpanded: isHovered.value,
                  isDisabled: actionInProgress,
                  onPressed: () async {
                    final cleanupNotifier = ref.read(cleanupProvider.notifier);
                    await cleanupNotifier.startCleanup(
                      (count) {
                        if (count > 0) {
                          final itemTypes =
                              ref.read(settingsProvider).showSavedObjects
                                  ? "mods, saves and saved objects"
                                  : "mods and saves";

                          showConfirmDialog(
                            context,
                            '$count asset files found that are not used by any of your $itemTypes.\n\nAre you sure you want to delete them?',
                            () async {
                              await cleanupNotifier.executeDelete();
                            },
                            () {
                              cleanupNotifier.resetState();
                            },
                          );
                        } else {
                          showSnackBar(context, 'No files found to delete');
                        }
                      },
                    );
                  },
                ),
                _GradientDivider(isExpanded: isHovered.value),
                _SidebarItem(
                  icon: Icons.unarchive,
                  label: 'Import backups',
                  isExpanded: isHovered.value,
                  isDisabled: actionInProgress,
                  onPressed: () async {
                    final folder = ref.read(directoriesProvider).backupsDir;
                    final paths = await pickBackups(
                      initialDirectory: folder.isEmpty ? null : folder,
                    );
                    if (!context.mounted ||
                        paths.isEmpty ||
                        ref.read(actionInProgressProvider)) {
                      return;
                    }
                    await ref.read(bulkActionsProvider.notifier).importBackups(
                          filePaths: paths,
                          onJsonConflict: (c) async => context.mounted
                              ? await showJsonConflictDialog(context, c)
                              : JsonConflictChoice.cancel,
                        );
                  },
                ),
                _SidebarItem(
                  icon: Icons.upload_file,
                  label: 'Import JSON',
                  isExpanded: isHovered.value,
                  isDisabled: actionInProgress,
                  onPressed: () => showDialog(
                    context: context,
                    builder: (context) => ImportJsonDialog(
                      onConfirm: (jsonFilePath, destinationFolder, modType,
                          pngFilePath) {
                        ref.read(importBackupProvider.notifier).importJson(
                              jsonFilePath,
                              destinationFolder,
                              modType,
                              pngFilePath,
                            );
                      },
                    ),
                  ),
                ),
                _SidebarItem(
                  icon: Icons.download,
                  label: 'Download Workshop Mods',
                  isExpanded: isHovered.value,
                  isDisabled: actionInProgress,
                  onPressed: () => showDialog(
                    context: context,
                    builder: (context) => DownloadModsDialog(),
                  ),
                ),
                _GradientDivider(isExpanded: isHovered.value),
                _SidebarItem(
                  icon: Icons.help_outline_rounded,
                  label: 'Help',
                  isExpanded: isHovered.value,
                  isDisabled: actionInProgress,
                  onPressed: () => showHelpDialog(
                      context, ref.read(updateChecksProvider.notifier).manual),
                ),
                _SidebarItem(
                  icon: Icons.settings,
                  label: 'Settings',
                  isExpanded: isHovered.value,
                  isDisabled: actionInProgress,
                  onPressed: () => showDialog(
                    context: context,
                    builder: (context) => SettingsDialog(),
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

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isExpanded;
  final bool isDisabled;
  final VoidCallback onPressed;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.isExpanded,
    required this.isDisabled,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: isDisabled ? null : onPressed,
          child: Row(
            spacing: 4,
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox.shrink(),
              Icon(
                icon,
                size: 32,
                color: isDisabled
                    ? Theme.of(context).disabledColor
                    : Theme.of(context).colorScheme.onSurface,
              ),
              if (isExpanded)
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 16,
                    color: isDisabled
                        ? Theme.of(context).disabledColor
                        : Theme.of(context).colorScheme.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GradientDivider extends StatelessWidget {
  final bool isExpanded;

  const _GradientDivider({required this.isExpanded});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      decoration: BoxDecoration(
          gradient: isExpanded
              ? LinearGradient(
                  colors: [
                    Colors.white,
                    Colors.white.withAlpha(128),
                    Colors.transparent,
                  ],
                )
              : null,
          color: isExpanded ? null : Colors.white),
    );
  }
}
