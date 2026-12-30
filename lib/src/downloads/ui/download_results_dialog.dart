import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/shared/platform/clipboard.dart'
    show copyToClipboard;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

void showDownloadResultsDialog(BuildContext context, String resultMessage) {
  showDialog(
    context: context,
    builder: (builderContext) => BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: AlertDialog(
        title: Text(appText.downloadResults, style: TextStyle(fontSize: 18)),
        content: SizedBox(
          width: 700,
          child: SingleChildScrollView(
            child: SelectableText(
              resultMessage,
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.of(builderContext).pop(),
            child: Text(appText.close),
          ),
          ElevatedButton.icon(
            style: primaryButtonStyle,
            onPressed: () {
              copyToClipboard(
                builderContext,
                resultMessage,
                showSnackBarAfterCopying: false,
              );
            },
            icon: Icon(Icons.copy),
            label: Text(appText.copy),
          ),
        ],
      ),
    ),
  );
}
