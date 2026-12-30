import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/backups/restore/import_backup.dart'
    show JsonConflictChoice, JsonImportConflict;
import 'package:tts_mod_vault/src/shared/formatting.dart' show formatTimestamp;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

/// Shown when an imported backup's JSON is OLDER than the local (already
/// imported) JSON file, or has another name. Lets the user choose which file to keep.
Future<JsonConflictChoice> showJsonConflictDialog(
  BuildContext context,
  JsonImportConflict conflict,
) async {
  final result = await showDialog<JsonConflictChoice>(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: AlertDialog(
          scrollable: true,
          title: Text(
            conflict.hasOtherName
                ? appText.conflictOtherTitle
                : appText.conflictTitle,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                conflict.hasOtherName
                    ? appText.conflictOtherQuestion(
                        conflict.jsonFileName,
                        conflict.localName ?? appText.notAvailable,
                        conflict.backupName ?? appText.notAvailable,
                      )
                    : appText.conflictQuestion(conflict.jsonFileName),
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              Text(
                appText.conflictCurrentFile(
                  formatTimestamp(conflict.localDateTimeStamp) ??
                      appText.notAvailable,
                  conflict.existingAssetCount,
                ),
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                appText.conflictBackupFile(
                  formatTimestamp(conflict.backupDateTimeStamp) ??
                      appText.notAvailable,
                  conflict.backupAssetCount,
                ),
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              Text(
                appText.conflictAssetsNote,
                style: TextStyle(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () =>
                  Navigator.of(context).pop(JsonConflictChoice.cancel),
              child: Text(appText.cancel),
            ),
            ElevatedButton.icon(
              onPressed: () =>
                  Navigator.of(context).pop(JsonConflictChoice.useBackup),
              icon: const Icon(Icons.unarchive),
              label: Text(appText.useBackupJsonFile),
            ),
            ElevatedButton.icon(
              style: primaryButtonStyle,
              onPressed: () =>
                  Navigator.of(context).pop(JsonConflictChoice.keepCurrent),
              icon: const Icon(Icons.shield),
              label: Text(appText.keepCurrentJsonFile),
            ),
          ],
        ),
      );
    },
  );

  return result ?? JsonConflictChoice.cancel;
}
