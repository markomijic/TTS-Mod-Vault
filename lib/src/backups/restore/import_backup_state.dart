class ImportBackupState {
  final List<String> failedPaths;
  final bool cancelled;
  final String? unindexedPath;

  const ImportBackupState({
    this.failedPaths = const [],
    this.cancelled = false,
    this.unindexedPath,
  });

  ImportBackupState copyWith({
    List<String>? failedPaths,
    String? unindexedPath,
  }) {
    return ImportBackupState(
      failedPaths: failedPaths ?? this.failedPaths,
      cancelled: cancelled,
      unindexedPath: unindexedPath ?? this.unindexedPath,
    );
  }
}
