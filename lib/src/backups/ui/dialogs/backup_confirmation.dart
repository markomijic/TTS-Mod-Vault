import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

void showBackupConfirmDialog(
  BuildContext context,
  String contentMessage,
  VoidCallback onConfirm,
  VoidCallback onSelectFolder,
) async {
  final result = await showDialog<String>(
    context: context,
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: AlertDialog(
          content: Text(contentMessage),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop('cancel'),
              child: Text(appText.cancel),
            ),
            ElevatedButton.icon(
              onPressed: () => Navigator.of(context).pop('selectFolder'),
              icon: Icon(Icons.folder),
              label: Text(appText.selectNewFolder),
            ),
            ElevatedButton.icon(
              onPressed: () => Navigator.of(context).pop('replace'),
              icon: Icon(Icons.archive),
              label: Text(appText.replace),
            ),
          ],
        ),
      );
    },
  );

  switch (result) {
    case 'replace':
      Future.delayed(kThemeChangeDuration, () => onConfirm());
      break;

    case 'selectFolder':
      onSelectFolder();
      break;

    case 'cancel':
    case null:
    default:
      break;
  }
}
