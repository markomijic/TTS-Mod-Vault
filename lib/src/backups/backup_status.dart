import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

enum ExistingBackupStatusEnum {
  upToDate,
  outOfDate,
  assetCountMismatch,
  noBackup;

  String get label => switch (this) {
    upToDate => appText.upToDate,
    outOfDate => appText.outOfDate,
    assetCountMismatch => appText.assetCountMismatch,
    noBackup => appText.noBackup,
  };
}

/// Whether a backup last modified at [backupTimestamp] is no newer than its
/// entry. Both are in seconds. Without a known entry time it can't be told.
bool isBackupOutOfDate(int backupTimestamp, String? entryTimestamp) =>
    entryTimestamp != null && backupTimestamp <= int.parse(entryTimestamp);
