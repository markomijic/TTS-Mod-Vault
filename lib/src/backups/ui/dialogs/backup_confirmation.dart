import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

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
              child: const Text('Cancel'),
            ),
            ElevatedButton.icon(
              onPressed: () => Navigator.of(context).pop('selectFolder'),
              icon: Icon(Icons.folder),
              label: const Text('Select new folder'),
            ),
            ElevatedButton.icon(
              onPressed: () => Navigator.of(context).pop('replace'),
              icon: Icon(Icons.archive),
              label: const Text('Replace'),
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
