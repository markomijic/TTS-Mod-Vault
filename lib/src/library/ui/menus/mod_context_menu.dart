import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart' show WidgetRef;
import 'package:tts_mod_vault/src/shared/widgets/clickable_popup_menu_item.dart'
    show ClickablePopupMenuItem;
import 'package:tts_mod_vault/src/library/ui/dialogs/rename_mod_dialog.dart'
    show RenameModDialog;
import 'package:tts_mod_vault/src/library/ui/dialogs/save_as_mod_dialog.dart'
    show SaveAsModDialog;
import 'package:tts_mod_vault/src/downloads/ui/download_validation_dialog.dart'
    show showDownloadValidationResultsDialog;
import 'package:tts_mod_vault/src/library/ui/menus/context_menu_action.dart'
    show ContextMenuActionEnum;
import 'package:tts_mod_vault/src/backups/restore/import_backup.dart'
    show JsonConflictChoice;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/library/mod.dart'
    show Mod, ModTypeEnum;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show existingBackupsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/backups/ui/dialogs/json_conflict_dialog.dart'
    show showJsonConflictDialog;
import 'package:tts_mod_vault/src/shared/dialogs/confirmation.dart'
    show showConfirmDialog, showConfirmDialogWithCheckbox;
import 'package:tts_mod_vault/src/shared/platform/clipboard.dart'
    show copyToClipboard;
import 'package:tts_mod_vault/src/shared/platform/files.dart'
    show openInFileExplorer;
import 'package:tts_mod_vault/src/shared/platform/url_launcher.dart'
    show openUrl;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;

void showModContextMenu(
  BuildContext context,
  WidgetRef ref,
  Offset position,
  Mod mod,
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
      if (mod.assetCount != mod.existingAssetCount)
        ClickablePopupMenuItem(
          value: ContextMenuActionEnum.download,
          child: Row(
            spacing: 8,
            children: [Icon(Icons.download), Text('Download')],
          ),
        ),
      ClickablePopupMenuItem(
        value: ContextMenuActionEnum.openImagesViewer,
        child: Row(
          spacing: 8,
          children: [Icon(Icons.image), Text('View Images')],
        ),
      ),
      ClickablePopupMenuItem(
        value: ContextMenuActionEnum.openInExplorer,
        child: Row(
          spacing: 8,
          children: [Icon(Icons.folder_open), Text('Open in File Explorer')],
        ),
      ),
      if (mod.modType == ModTypeEnum.mod) ...[
        ClickablePopupMenuItem(
          value: ContextMenuActionEnum.openSteamWorkshopPage,
          child: Row(
            spacing: 8,
            children: [
              Icon(Icons.open_in_browser),
              Text('Open Steam Workshop page'),
            ],
          ),
        ),
        ClickablePopupMenuItem(
          value: ContextMenuActionEnum.updateMod,
          child: Row(
            spacing: 8,
            children: [Icon(Icons.update), Text('Update from Steam Workshop')],
          ),
        ),
      ],
      if (mod.modType == ModTypeEnum.save)
        ClickablePopupMenuItem(
          value: ContextMenuActionEnum.saveAsMod,
          child: Row(
            spacing: 8,
            children: [Icon(Icons.drive_file_move), Text('Save as Mod')],
          ),
        ),
      ClickablePopupMenuItem(
        value: ContextMenuActionEnum.copySaveName,
        child: Row(
          spacing: 8,
          children: [Icon(Icons.content_copy), Text('Copy Name')],
        ),
      ),
      ClickablePopupMenuItem(
        value: ContextMenuActionEnum.copyFilename,
        child: Row(
          spacing: 8,
          children: [Icon(Icons.file_copy), Text('Copy Filename')],
        ),
      ),
      ClickablePopupMenuItem(
        value: ContextMenuActionEnum.renameMod,
        child: Row(
          spacing: 8,
          children: [
            Icon(Icons.drive_file_rename_outline),
            Text('Rename ${mod.modType.label}'),
          ],
        ),
      ),
      ClickablePopupMenuItem(
        value: ContextMenuActionEnum.deleteMod,
        child: Row(spacing: 8, children: [Icon(Icons.delete), Text('Delete')]),
      ),
      if (mod.backup != null) ...[
        const PopupMenuItem(
          padding: EdgeInsets.zero,
          height: 1,
          child: Divider(height: 1),
        ),
        ClickablePopupMenuItem(
          value: 'importBackup',
          child: Row(
            spacing: 8,
            children: [Icon(Icons.unarchive), Text('Import Backup')],
          ),
        ),
        ClickablePopupMenuItem(
          value: 'openBackupInExplorer',
          child: Row(
            spacing: 8,
            children: [
              Icon(Icons.folder_open),
              Text('Open Backup in File Explorer'),
            ],
          ),
        ),
        ClickablePopupMenuItem(
          value: 'copyBackupFilename',
          child: Row(
            spacing: 8,
            children: [Icon(Icons.file_copy), Text('Copy Backup Filename')],
          ),
        ),
        ClickablePopupMenuItem(
          value: 'deleteBackup',
          child: Row(
            spacing: 8,
            children: [Icon(Icons.delete), Text('Delete Backup')],
          ),
        ),
      ],
    ],
  ).then((value) async {
    if (value != null) {
      switch (value) {
        case 'importBackup':
          await ref
              .read(bulkActionsProvider.notifier)
              .importBackups(
                filePaths: [mod.backup!.filepath],
                targetJsonDir: p.dirname(mod.jsonFilePath),
                onJsonConflict: (c) async => context.mounted
                    ? await showJsonConflictDialog(context, c)
                    : JsonConflictChoice.cancel,
              );
          break;

        case 'openBackupInExplorer':
          openInFileExplorer(mod.backup!.filepath);
          break;

        case 'copyBackupFilename':
          if (context.mounted) {
            copyToClipboard(
              context,
              p.basenameWithoutExtension(mod.backup!.filename),
            );
          }
          break;

        case 'deleteBackup':
          if (context.mounted) {
            showConfirmDialog(
              context,
              'Are you sure you want to delete this backup?\n\n${mod.backup!.filename}',
              () async {
                try {
                  final backupName = mod.backup!.filename;

                  await ref
                      .read(existingBackupsProvider.notifier)
                      .deleteBackup(mod.backup!);

                  if (context.mounted) {
                    showSnackBar(context, '$backupName deleted successfully');
                  }
                } catch (e) {
                  if (context.mounted) {
                    showSnackBar(context, 'Failed to delete backup: $e');
                  }
                }
              },
            );
          }
          break;

        case ContextMenuActionEnum.download:
          if (context.mounted) {
            if (ref.read(actionInProgressProvider)) {
              return;
            }

            final result = await ref
                .read(downloadProvider.notifier)
                .downloadAllFiles(mod);
            if (context.mounted && result.validation != null) {
              await showDownloadValidationResultsDialog(context, [
                result.validation!,
              ]);
            }
          }
          break;

        case ContextMenuActionEnum.openImagesViewer:
          if (context.mounted) {
            if (ref.read(actionInProgressProvider)) {
              showSnackBar(
                context,
                "Finish your current action before viewing images",
              );
              return;
            }

            Navigator.of(context).pushNamed('/images-viewer');
          }
          break;

        case ContextMenuActionEnum.openInExplorer:
          openInFileExplorer(mod.jsonFilePath);
          break;

        case ContextMenuActionEnum.openSteamWorkshopPage:
          openUrl(
            "https://steamcommunity.com/sharedfiles/filedetails/?id=${mod.jsonFileName}",
          );
          break;

        case ContextMenuActionEnum.openBackupInExplorer:
          openInFileExplorer(mod.backup!.filepath);
          break;

        case ContextMenuActionEnum.saveAsMod:
          if (context.mounted) {
            showDialog(
              context: context,
              builder: (context) => SaveAsModDialog(save: mod),
            );
          }
          break;

        case ContextMenuActionEnum.copySaveName:
          if (context.mounted) {
            copyToClipboard(context, mod.saveName);
          }
          break;

        case ContextMenuActionEnum.copyFilename:
          if (context.mounted) {
            copyToClipboard(context, mod.jsonFileName);
          }
          break;

        case ContextMenuActionEnum.updateMod:
          if (context.mounted) {
            showConfirmDialogWithCheckbox(
              context,
              title: 'Update mod',
              message: 'Check for updates and download newer version from Steam Workshop',
              checkboxLabel: 'Force update',
              checkboxInfoMessage: 'Re-download mod even if already up to date',
              showWarning: true,
              warningText: "This feature has been tested with various mods, however it's recommended to let\nTabletop Simulator handle updates for subscribed mods to avoid unexpected issues.",
              onConfirm: (forceUpdate) async {
                final result = await ref
                    .read(downloadProvider.notifier)
                    .downloadModUpdates(mods: [mod], forceUpdate: forceUpdate);

                if (context.mounted) {
                  showSnackBar(context, result.summaryMessage);
                }
              },
            );
          }
          break;

        case ContextMenuActionEnum.backupSubmenu:
          if (context.mounted && mod.backup != null) {
            _showBackupSubmenu(context, ref, position, mod);
          }
          break;

        case ContextMenuActionEnum.renameMod:
          if (context.mounted) {
            if (ref.read(actionInProgressProvider)) {
              return;
            }

            showDialog(
              context: context,
              builder: (ctx) => RenameModDialog(mod: mod),
            );
          }
          break;

        case ContextMenuActionEnum.deleteMod:
          if (context.mounted) {
            showConfirmDialog(
              context,
              'Are you sure you want to delete\n${mod.saveName}?',
              () async {
                try {
                  await ref.read(modsProvider.notifier).deleteMod(mod);
                  if (context.mounted) {
                    showSnackBar(
                      context,
                      '${mod.saveName} deleted successfully',
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    showSnackBar(context, 'Failed to delete mod: $e');
                  }
                }
              },
            );
          }
          break;

        default:
          break;
      }
    }
  });
}

void _showBackupSubmenu(
  BuildContext context,
  WidgetRef ref,
  Offset parentPosition,
  Mod mod,
) {
  // Calculate submenu position to the right of parent menu
  const double estimatedParentMenuWidth = 280.0;
  const double estimatedSubmenuWidth = 250.0;
  const double horizontalOffset = 10.0;

  // Get screen size for boundary detection
  final screenSize = MediaQuery.of(context).size;

  // Calculate desired position (to the right)
  double submenuX =
      parentPosition.dx + estimatedParentMenuWidth + horizontalOffset;

  // Check if submenu would go off-screen
  if (submenuX + estimatedSubmenuWidth > screenSize.width) {
    // Position to the left of parent menu instead
    submenuX = parentPosition.dx - estimatedSubmenuWidth - horizontalOffset;

    // Ensure it doesn't go off the left edge either
    if (submenuX < 0) {
      submenuX = 10;
    }
  }

  final submenuPosition = Offset(submenuX, parentPosition.dy);

  showMenu(
    context: context,
    color: Theme.of(context).scaffoldBackgroundColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
      side: BorderSide(color: Colors.white, width: 2),
    ),
    position: RelativeRect.fromLTRB(
      submenuPosition.dx,
      submenuPosition.dy,
      submenuPosition.dx,
      submenuPosition.dy,
    ),
    items: [
      ClickablePopupMenuItem(
        value: 'import',
        child: Row(
          spacing: 8,
          children: [Icon(Icons.unarchive), Text('Import Backup')],
        ),
      ),
      ClickablePopupMenuItem(
        value: 'openInExplorer',
        child: Row(
          spacing: 8,
          children: [Icon(Icons.folder_open), Text('Open in File Explorer')],
        ),
      ),
      ClickablePopupMenuItem(
        value: 'copyFilename',
        child: Row(
          spacing: 8,
          children: [Icon(Icons.file_copy), Text('Copy Filename')],
        ),
      ),
      ClickablePopupMenuItem(
        value: 'delete',
        child: Row(spacing: 8, children: [Icon(Icons.delete), Text('Delete')]),
      ),
    ],
  ).then((value) async {
    if (value != null && mod.backup != null) {
      switch (value) {
        case 'import':
          await ref
              .read(bulkActionsProvider.notifier)
              .importBackups(
                filePaths: [mod.backup!.filepath],
                targetJsonDir: p.dirname(mod.jsonFilePath),
                onJsonConflict: (c) async => context.mounted
                    ? await showJsonConflictDialog(context, c)
                    : JsonConflictChoice.cancel,
              );
          break;

        case 'openInExplorer':
          openInFileExplorer(mod.backup!.filepath);
          break;

        case 'copyFilename':
          if (context.mounted) {
            copyToClipboard(
              context,
              p.basenameWithoutExtension(mod.backup!.filename),
            );
          }
          break;

        case 'delete':
          if (context.mounted) {
            showConfirmDialog(
              context,
              'Are you sure you want to delete this backup?\n\n${mod.backup!.filename}',
              () async {
                try {
                  final backupName = mod.backup!.filename;

                  await ref
                      .read(existingBackupsProvider.notifier)
                      .deleteBackup(mod.backup!);

                  if (context.mounted) {
                    showSnackBar(context, '$backupName deleted successfully');
                  }
                } catch (e) {
                  if (context.mounted) {
                    showSnackBar(context, 'Failed to delete backup: $e');
                  }
                }
              },
            );
          }
          break;

        default:
          break;
      }
    }
  });
}
