import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;
import 'package:tts_mod_vault/src/backups/archive/zip_central_directory_reader.dart'
    show ZipCentralDirectoryReader;

class BackupFile {
  const BackupFile({required this.name, required this.size, this.type});

  /// Without the folder.
  final String name;

  /// In bytes, unpacked.
  final int size;

  /// Null for the JSON file, its image and everything else.
  final AssetTypeEnum? type;
}

/// The files in a backup by name, without unpacking any. Throws when the backup
/// can't be read.
Future<List<BackupFile>> readBackupContents(String path) async {
  final entries = await ZipCentralDirectoryReader.readEntries(path);
  return [
    for (final (:name, :size) in entries)
      if (!name.endsWith('/'))
        BackupFile(name: name.split('/').last, size: size, type: _typeOf(name)),
  ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
}

/// Import reads folder names the same way, whatever their case.
AssetTypeEnum? _typeOf(String name) {
  final parts = name.toLowerCase().split('/');
  if (parts.length != 3 || parts.first != 'mods') return null;
  return AssetTypeEnum.values
      .where((type) => type.folderName.toLowerCase() == parts[1])
      .firstOrNull;
}
