import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/backups/restore/import_backup.dart'
    show JsonConflictChoice, JsonImportConflict;
import 'package:tts_mod_vault/src/shared/formatting.dart' show formatTimestamp;

/// Shown when an imported backup's JSON is OLDER than the local (already
/// imported) JSON file. Lets the user choose which file to keep.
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
          title: const Text('Backup is older than your current file'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'The backup for "${conflict.jsonFileName}" contains an older '
                'version of the file than the one you currently have.\n\n'
                'Choose which file to keep:',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              Text(
                'Your current file: '
                '${formatTimestamp(conflict.localDateTimeStamp) ?? 'N/A'}\n'
                '${conflict.existingAssetCount} asset files',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                'Backup file: '
                '${formatTimestamp(conflict.backupDateTimeStamp) ?? 'N/A'}\n'
                '${conflict.backupAssetCount} asset files',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              Text(
                'Either way, the asset files from the backup will be imported — '
                'only the JSON file is affected by your choice.',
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
              child: const Text('Cancel'),
            ),
            ElevatedButton.icon(
              onPressed: () =>
                  Navigator.of(context).pop(JsonConflictChoice.useBackup),
              icon: const Icon(Icons.unarchive),
              label: const Text('Use backup JSON file'),
            ),
            ElevatedButton.icon(
              onPressed: () =>
                  Navigator.of(context).pop(JsonConflictChoice.keepCurrent),
              icon: const Icon(Icons.shield),
              label: const Text('Keep current JSON file'),
            ),
          ],
        ),
      );
    },
  );

  return result ?? JsonConflictChoice.cancel;
}
