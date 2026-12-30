enum ModUpdateStatus {
  updated,
  upToDate,
  failed,
}

class ModUpdateResult {
  final String modName;
  final ModUpdateStatus status;
  final String? errorMessage;

  const ModUpdateResult({
    required this.modName,
    required this.status,
    this.errorMessage,
  });
}

class DownloadModUpdatesResult {
  final List<ModUpdateResult> results;
  final int successCount;
  final int failCount;
  final int skippedCount;

  const DownloadModUpdatesResult({
    required this.results,
    required this.successCount,
    required this.failCount,
    required this.skippedCount,
  });
}
