enum ExistingBackupStatusEnum {
  upToDate('Up to date'),
  outOfDate('Out of date'),
  assetCountMismatch('Asset count mismatch'),
  noBackup('No backup');

  const ExistingBackupStatusEnum(this.label);

  final String label;
}

/// Whether a backup last modified at [backupTimestamp] is no newer than its
/// entry. Both are in seconds. Without a known entry time it can't be told.
bool isBackupOutOfDate(int backupTimestamp, String? entryTimestamp) =>
    entryTimestamp != null && backupTimestamp <= int.parse(entryTimestamp);
