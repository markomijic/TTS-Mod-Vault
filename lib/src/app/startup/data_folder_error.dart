import 'dart:io' show FileSystemException, exit;

import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

/// Shown when the app's data can't be opened.
class DataFolderError extends StatelessWidget {
  const DataFolderError({
    super.key,
    required this.error,
    required this.onRetry,
  });

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 20,
        children: [
          Text(
            appText.couldNotOpenYourSettings,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SelectableText(_describe(error), textAlign: TextAlign.center),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton(onPressed: onRetry, child: Text(appText.retry)),
              ElevatedButton(
                onPressed: () => exit(0),
                child: Text(appText.exit),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Hive locks a file next to each box while it's open. Earlier versions use the
/// same ones.
String _describe(Object error) =>
    error is FileSystemException && (error.path ?? '').endsWith('.lock')
    ? appText.anotherCopyOpen
    : '$error';
