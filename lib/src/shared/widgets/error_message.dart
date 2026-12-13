import 'dart:io' show exit;

import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/app/help/links.dart' show steamDiscussionUrl;
import 'package:tts_mod_vault/src/shared/platform/url_launcher.dart'
    show openUrl;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;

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
          'Could not load the library.\n'
          '$e',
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
              ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
            ElevatedButton(
              onPressed: () async {
                final result = await openUrl(steamDiscussionUrl);
                if (!result && context.mounted) {
                  showSnackBar(context, "Failed to open: $steamDiscussionUrl");
                }
              },
              child: Text('Help & Feedback', style: TextStyle(fontSize: 24)),
            ),
            ElevatedButton(
              onPressed: () => exit(0),
              child: Text('Exit', style: TextStyle(fontSize: 24)),
            ),
          ],
        ),
      ],
    );
  }
}
