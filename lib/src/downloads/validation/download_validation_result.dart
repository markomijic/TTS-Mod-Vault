class DomainReachabilityResult {
  final String domain;
  final bool isReachable;

  const DomainReachabilityResult({
    required this.domain,
    required this.isReachable,
  });
}

class DownloadValidationResult {
  final String modName;
  final List<String> unreachableDomains;
  final List<String> invalidUrls;

  /// The server couldn't say whether these exist.
  final List<String> uncheckedUrls;

  const DownloadValidationResult({
    required this.modName,
    this.unreachableDomains = const [],
    this.invalidUrls = const [],
    this.uncheckedUrls = const [],
  });

  bool get hasIssues =>
      unreachableDomains.isNotEmpty ||
      invalidUrls.isNotEmpty ||
      uncheckedUrls.isNotEmpty;
}
