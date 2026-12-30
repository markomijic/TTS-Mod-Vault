import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

Future<void> copyToClipboard(
  BuildContext context,
  String textToCopy, {
  bool showSnackBarAfterCopying = true,
}) async {
  await Clipboard.setData(ClipboardData(text: textToCopy));
  if (context.mounted && showSnackBarAfterCopying) {
    showSnackBar(context, appText.textCopied(textToCopy));
  }
}
