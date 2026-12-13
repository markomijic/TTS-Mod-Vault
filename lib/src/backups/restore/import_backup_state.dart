class ImportBackupState {
  final int totalCount;
  final int currentCount;
  final List<String> failedPaths;
  final bool cancelled;
  final String? unindexedPath;

  const ImportBackupState({
    this.totalCount = 0,
    this.currentCount = 0,
    this.failedPaths = const [],
    this.cancelled = false,
    this.unindexedPath,
  });

  ImportBackupState copyWith({
    int? totalCount,
    int? currentCount,
    List<String>? failedPaths,
    String? unindexedPath,
  }) {
    return ImportBackupState(
      totalCount: totalCount ?? this.totalCount,
      currentCount: currentCount ?? this.currentCount,
      failedPaths: failedPaths ?? this.failedPaths,
      cancelled: cancelled,
      unindexedPath: unindexedPath ?? this.unindexedPath,
    );
  }
}
