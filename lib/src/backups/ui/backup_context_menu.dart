import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart' show WidgetRef;
import 'package:tts_mod_vault/src/shared/widgets/clickable_popup_menu_item.dart'
    show ClickablePopupMenuItem;
import 'package:tts_mod_vault/src/backups/restore/import_backup.dart'
    show JsonConflictChoice;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show existingBackupsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/backups/ui/dialogs/json_conflict_dialog.dart'
    show showJsonConflictDialog;
import 'package:tts_mod_vault/src/shared/dialogs/confirmation.dart'
    show showConfirmDialog;
import 'package:tts_mod_vault/src/shared/platform/clipboard.dart'
    show copyToClipboard;
import 'package:tts_mod_vault/src/shared/platform/files.dart'
    show openInFileExplorer;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;

void showBackupContextMenu(
  BuildContext context,
  WidgetRef ref,
  Offset position,
  ExistingBackup backup,
  bool hasMatchingMod,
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
    if (value != null) {
      switch (value) {
        case 'import':
          await ref
              .read(bulkActionsProvider.notifier)
              .importBackups(
                filePaths: [backup.filepath],
                targetJsonDir: backup.matchingModFilepath != null
                    ? p.dirname(backup.matchingModFilepath!)
                    : null,
                onJsonConflict: (c) async => context.mounted
                    ? await showJsonConflictDialog(context, c)
                    : JsonConflictChoice.cancel,
              );
          break;

        case 'openInExplorer':
          openInFileExplorer(backup.filepath);
          break;

        case 'copyFilename':
          if (context.mounted) {
            copyToClipboard(
              context,
              p.basenameWithoutExtension(backup.filename),
            );
          }
          break;

        case 'delete':
          if (context.mounted) {
            showConfirmDialog(
              context,
              'Are you sure you want to delete this backup?\n\n${backup.filename}',
              () async {
                try {
                  final backupName = backup.filename;

                  await ref
                      .read(existingBackupsProvider.notifier)
                      .deleteBackup(backup);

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
