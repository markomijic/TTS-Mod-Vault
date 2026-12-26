import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart';

/// Whether the user confirmed.
Future<bool> askToConfirm(
  BuildContext context,
  String message, {
  String confirmLabel = 'Confirm',
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: AlertDialog(
        content: Text(message, style: const TextStyle(fontSize: 16)),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    ),
  );
  return confirmed ?? false;
}

void showConfirmDialog(
  BuildContext context,
  String contentMessage,
  VoidCallback onConfirm, [
  VoidCallback? onCancel,
]) async {
  final result = await showDialog<String>(
    context: context,
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: AlertDialog(
          content: Text(contentMessage, style: TextStyle(fontSize: 16)),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop('cancel'),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop('confirm'),
              child: const Text('Confirm'),
            ),
          ],
        ),
      );
    },
  );

  switch (result) {
    case 'confirm':
      Future.delayed(kThemeChangeDuration, () => onConfirm());
      break;
    case 'cancel':
    case null:
    default:
      if (onCancel != null) {
        onCancel();
      }
      break;
  }
}

Future<void> showConfirmDialogWithCheckbox(
  BuildContext context, {
  required String title,
  String message = "",
  required void Function(bool checkboxValue) onConfirm,
  required String checkboxLabel,
  required String checkboxInfoMessage,
  bool showWarning = false,
  String warningText = "",
}) async {
  bool checkboxValue = false;

  final result = await showDialog<Map<String, dynamic>>(
    context: context,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
            child: AlertDialog(
              content: Column(
                spacing: 16,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(title, style: TextStyle(fontSize: 18)),
                      if (showWarning)
                        CustomTooltip(
                          message: warningText,
                          child: Icon(Icons.warning_amber_rounded, size: 32),
                        ),
                    ],
                  ),
                  if (message.isNotEmpty)
                    Text(message, style: TextStyle(fontSize: 16)),
                  Row(
                    spacing: 4,
                    children: [
                      Checkbox(
                        value: checkboxValue,
                        checkColor: Colors.black,
                        activeColor: Colors.white,
                        visualDensity: VisualDensity.compact,
                        onChanged: (value) {
                          setState(() {
                            checkboxValue = value ?? false;
                          });
                        },
                      ),
                      Text(checkboxLabel, style: TextStyle(fontSize: 16)),
                      CustomTooltip(
                        message: checkboxInfoMessage,
                        child: Icon(Icons.info_outline, size: 26),
                      ),
                    ],
                  ),
                ],
              ),
              actions: [
                ElevatedButton(
                  onPressed: () => Navigator.of(
                    context,
                  ).pop({'action': 'cancel', 'checkboxValue': checkboxValue}),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.of(
                    context,
                  ).pop({'action': 'confirm', 'checkboxValue': checkboxValue}),
                  child: const Text('Confirm'),
                ),
              ],
            ),
          );
        },
      );
    },
  );

  if (result != null && result['action'] == 'confirm') {
    Future.delayed(
      kThemeChangeDuration,
      () => onConfirm(result['checkboxValue'] as bool),
    );
  }
}
