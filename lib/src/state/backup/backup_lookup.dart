import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/state/backup/backup_state.dart'
    show FilepathsIsolateData;
import 'package:tts_mod_vault/src/state/enums/asset_type_enum.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/utils.dart'
    show getFileNameFromURL, newSteamUserContentUrl, oldCloudUrl;

typedef BackupSources = ({
  Set<String> assets,
  List<String> files,
  int missing,
  int ambiguous,
});

/// Use the indexed file while it is valid. Only scan folders containing
/// stale or missing paths, and discard those snapshots after this backup.
BackupSources resolveBackupSources(FilepathsIsolateData data) {
  final assets = <String>{};
  var missing = 0;
  var ambiguous = 0;
  for (final type in AssetTypeEnum.values) {
    final directory = data.directories[type];
    if (directory == null || directory.isEmpty) continue;
    final dir = p.normalize(directory);
    Map<String, String?>? index;
    for (final asset in data.mod.getAssetsByType(type)) {
      final key = _key(getFileNameFromURL(asset.url));
      final cached = asset.filePath;
      if (cached != null &&
          cached.isNotEmpty &&
          p.equals(p.dirname(cached), dir) &&
          _assetKey(cached) == key &&
          FileSystemEntity.typeSync(cached, followLinks: false) ==
              FileSystemEntityType.file) {
        assets.add(p.normalize(cached));
        continue;
      }

      index ??= _indexDirectory(dir);
      final match = index[key];
      if (match != null) {
        assets.add(match);
      } else if (index.containsKey(key)) {
        ambiguous++;
      } else {
        missing++;
      }
    }
  }

  final files = [...assets, data.mod.jsonFilePath];
  final image = data.mod.imageFilePath;
  if (image != null && image.isNotEmpty && File(image).existsSync()) {
    files.add(image);
  }
  return (assets: assets, files: files, missing: missing, ambiguous: ambiguous);
}

final _legacy = getFileNameFromURL(oldCloudUrl).toLowerCase();
final _current = getFileNameFromURL(newSteamUserContentUrl).toLowerCase();

String _key(String stem) {
  final lower = stem.toLowerCase();
  return lower.startsWith(_legacy)
      ? _current + lower.substring(_legacy.length)
      : lower;
}

String? _assetKey(String path) {
  const incomplete = {'.tmp', '.part', '.partial'};
  if (incomplete.contains(p.extension(path).toLowerCase())) return null;
  return _key(p.basenameWithoutExtension(path));
}

Map<String, String?> _indexDirectory(String path) {
  final result = <String, String?>{};
  final dir = Directory(path);
  if (!dir.existsSync()) return result;
  for (final file in dir.listSync(followLinks: false)) {
    if (file is! File) continue;
    final key = _assetKey(file.path);
    if (key == null) continue;
    // Do not guess between duplicate extensions or Steam aliases.
    result[key] = result.containsKey(key) ? null : p.normalize(file.path);
  }
  return result;
}
