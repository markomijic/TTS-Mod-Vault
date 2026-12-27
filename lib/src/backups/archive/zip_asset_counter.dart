import 'package:tts_mod_vault/src/backups/archive/backup_contents.dart'
    show assetTypeInBackup;
import 'package:tts_mod_vault/src/backups/archive/zip_central_directory_reader.dart'
    show ZipCentralDirectoryReader;

/// Counts asset files in specific zip subdirectories without reading file data.
class ZipAssetCounter {
  /// Returns the total count of asset files across all asset folders.
  /// Returns 0 if the zip cannot be read or has no assets.
  static Future<int> countAssets(String zipPath) async {
    try {
      final fileNames =
          await ZipCentralDirectoryReader.readFileNames(zipPath);
      return countAssetsFromFileNames(fileNames);
    } catch (_) {
      return 0;
    }
  }

  /// Counts assets from an already-parsed list of filenames.
  static int countAssetsFromFileNames(List<String> fileNames) => fileNames
      .where((name) => !name.endsWith('/') && assetTypeInBackup(name) != null)
      .length;
}
