import 'dart:io' show exit;

import 'package:material_ui/material_ui.dart';

/// Shown when the app's data can't be opened or copied from its earlier place.
class DataFolderError extends StatelessWidget {
  const DataFolderError({
    super.key,
    required this.error,
    required this.onRetry,
    this.onStartWithout,
  });

  final Object error;
  final VoidCallback onRetry;

  /// Null when starting without the earlier data can't help.
  final VoidCallback? onStartWithout;

  @override
  Widget build(BuildContext context) {
    final startWithout = onStartWithout;
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 20,
        children: [
          Text(
            startWithout == null
                ? 'Could not open your settings.'
                : 'Could not copy your settings from the Documents folder.',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SelectableText('$error', textAlign: TextAlign.center),
          if (startWithout != null)
            const Text(
              'You can also start with new settings. The earlier ones stay in '
              'the Documents folder, but the Vault will not copy them later.',
              textAlign: TextAlign.center,
            ),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
              if (startWithout != null)
                ElevatedButton(
                  onPressed: startWithout,
                  child: const Text('Start with new settings'),
                ),
              ElevatedButton(
                onPressed: () => exit(0),
                child: const Text('Exit'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
