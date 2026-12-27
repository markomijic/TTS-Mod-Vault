class ModUrlCheckResult {
  final String modName;
  final List<String> invalidUrls; // empty == all valid
  final List<String> unreachableDomains;

  /// The server couldn't say whether these exist.
  final List<String> uncheckedUrls;
  final bool cancelled; // check did not finish for this mod

  const ModUrlCheckResult({
    required this.modName,
    required this.invalidUrls,
    this.unreachableDomains = const [],
    this.uncheckedUrls = const [],
    this.cancelled = false,
  });
}
