import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class DownloadByIdResult {
  final String modId;
  final String? modName;
  final bool success;
  final String? errorMessage;

  DownloadByIdResult({
    required this.modId,
    this.modName,
    required this.success,
    this.errorMessage,
  });
}

class DownloadByIdSummary {
  final List<DownloadByIdResult> results;

  DownloadByIdSummary(this.results);

  int get successCount => results.where((r) => r.success).length;
  int get failCount => results.where((r) => !r.success).length;
  int get totalCount => results.length;

  List<DownloadByIdResult> get successful =>
      results.where((r) => r.success).toList();
  List<DownloadByIdResult> get failed =>
      results.where((r) => !r.success).toList();

  String toDisplayString() {
    if (totalCount == 1) {
      final result = results.first;
      if (result.success) {
        return appText.downloadedModSuccessfully(
          result.modName ?? result.modId,
        );
      } else {
        return '[${result.modId}] ${result.errorMessage ?? appText.unknownError}';
      }
    }

    final buffer = StringBuffer();
    buffer.writeln(appText.downloadedModsOf(successCount, totalCount));

    if (successful.isNotEmpty) {
      buffer.writeln(appText.downloadedList);
      for (final result in successful) {
        buffer.writeln('  • ${result.modName ?? result.modId}');
      }
    }

    if (failed.isNotEmpty) {
      buffer.writeln(appText.failedList);
      for (final result in failed) {
        buffer.writeln(
          '  • [${result.modId}] ${result.errorMessage ?? appText.unknownError}',
        );
      }
    }

    return buffer.toString().trim();
  }
}
