import 'dart:io' show FileSystemException, exit;

import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;
import 'package:tts_mod_vault/src/storage/data_folder.dart'
    show CopyFailed, CopyProblem, CopyProblemKind, DataInUse;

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
                ? appText.couldNotOpenYourSettings
                : appText.settingsNotCopied,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SelectableText(_describe(error), textAlign: TextAlign.center),
          if (startWithout != null)
            Text(appText.startWithNewSettingsHint, textAlign: TextAlign.center),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton(onPressed: onRetry, child: Text(appText.retry)),
              if (startWithout != null)
                ElevatedButton(
                  onPressed: startWithout,
                  child: Text(appText.startWithNewSettings),
                ),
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

String _describe(Object error) => switch (error) {
  CopyFailed(:final cause) => _describe(cause),
  DataInUse() => appText.anotherCopyOpen,
  CopyProblem(:final kind, :final path) =>
    '${FileSystemException(switch (kind) {
      CopyProblemKind.changed => appText.filesChangedDuringTheCopy,
      CopyProblemKind.onlyInICloud => appText.notDownloadedFromIcloud,
      CopyProblemKind.different => appText.theCopyIsDifferent,
    }, path)}',
  _ => '$error',
};
