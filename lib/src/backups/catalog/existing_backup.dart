import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class ExistingBackup {
  final String filename;
  final String filepath;
  final String parentFolderName;
  final int lastModifiedTimestamp;
  final int totalAssetCount;
  final int fileSize; // in bytes
  final String? matchingModFilepath;

  /// The library has entries for it, but which one it belongs to isn't clear.
  final bool fitsSeveral;

  /// Whether the library has an entry for it.
  bool get isImported => matchingModFilepath != null || fitsSeveral;

  const ExistingBackup({
    required this.filename,
    required this.filepath,
    required this.parentFolderName,
    required this.lastModifiedTimestamp,
    required this.totalAssetCount,
    required this.fileSize,
    this.matchingModFilepath,
    this.fitsSeveral = false,
  });

  /// File size formatted in megabytes (e.g. "12.3 MB").
  String get fileSizeMB =>
      appText.sizeMegabytes((fileSize / (1024 * 1024)).toStringAsFixed(1));

  ExistingBackup copyWith({
    String? filename,
    String? filepath,
    String? parentFolderName,
    int? lastModifiedTimestamp,
    int? totalAssetCount,
    int? fileSize,
    String? matchingModFilepath,
    bool? fitsSeveral,
  }) {
    return ExistingBackup(
      filename: filename ?? this.filename,
      filepath: filepath ?? this.filepath,
      parentFolderName: parentFolderName ?? this.parentFolderName,
      lastModifiedTimestamp:
          lastModifiedTimestamp ?? this.lastModifiedTimestamp,
      totalAssetCount: totalAssetCount ?? this.totalAssetCount,
      fileSize: fileSize ?? this.fileSize,
      matchingModFilepath: matchingModFilepath ?? this.matchingModFilepath,
      fitsSeveral: fitsSeveral ?? this.fitsSeveral,
    );
  }
}
