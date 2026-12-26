import 'dart:io' show exit;

import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/app/help/links.dart' show steamDiscussionUrl;
import 'package:tts_mod_vault/src/shared/platform/url_launcher.dart'
    show openUrl;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class ErrorMessage extends ConsumerWidget {
  final Object e;
  final VoidCallback? onRetry;

  const ErrorMessage({super.key, required this.e, this.onRetry});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 20,
      children: [
        Text(
          appText.libraryLoadFailed(e),
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          spacing: 16,
          children: [
            if (onRetry != null)
              ElevatedButton(onPressed: onRetry, child: Text(appText.retry)),
            ElevatedButton(
              onPressed: () async {
                final result = await openUrl(steamDiscussionUrl);
                if (!result && context.mounted) {
                  showSnackBar(
                    context,
                    appText.failedToOpen(steamDiscussionUrl),
                  );
                }
              },
              child: Text(appText.helpFeedback, style: TextStyle(fontSize: 24)),
            ),
            ElevatedButton(
              onPressed: () => exit(0),
              child: Text(appText.exit, style: TextStyle(fontSize: 24)),
            ),
          ],
        ),
      ],
    );
  }
}
