import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:tts_mod_vault/src/backups/ui/backup_actions.dart'
    show deleteBackup, importBackup;
import 'package:tts_mod_vault/src/shared/platform/clipboard.dart'
    show copyToClipboard;
import 'package:tts_mod_vault/src/shared/platform/files.dart'
    show openInFileExplorer;
import 'package:tts_mod_vault/src/shared/widgets/clickable_popup_menu_item.dart'
    show ClickablePopupMenuItem;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

void showBackupContextMenu(
  BuildContext context,
  Offset position,
  ExistingBackup backup,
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
          children: [Icon(Icons.unarchive), Text(appText.importBackup)],
        ),
      ),
      ClickablePopupMenuItem(
        value: 'openInExplorer',
        child: Row(
          spacing: 8,
          children: [Icon(Icons.folder_open), Text(appText.openInFileExplorer)],
        ),
      ),
      ClickablePopupMenuItem(
        value: 'copyFilename',
        child: Row(
          spacing: 8,
          children: [Icon(Icons.file_copy), Text(appText.copyFilename)],
        ),
      ),
      ClickablePopupMenuItem(
        value: 'delete',
        child: Row(
          spacing: 8,
          children: [Icon(Icons.delete), Text(appText.delete)],
        ),
      ),
    ],
  ).then((value) async {
    if (!context.mounted) return;
    switch (value) {
      case 'import':
        await importBackup(context, backup);
      case 'openInExplorer':
        openInFileExplorer(backup.filepath);
      case 'copyFilename':
        copyToClipboard(context, p.basenameWithoutExtension(backup.filename));
      case 'delete':
        await deleteBackup(context, backup);
    }
  });
}
