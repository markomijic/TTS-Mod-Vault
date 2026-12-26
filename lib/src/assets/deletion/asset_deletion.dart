import 'dart:io';

import 'package:path/path.dart' as p;

import 'package:tts_mod_vault/src/assets/asset_name.dart';
import 'package:tts_mod_vault/src/assets/asset.dart';
import 'package:tts_mod_vault/src/assets/asset_type.dart';
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/assets/deletion/delete_assets_state.dart';
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

final _types = {
  for (final type in AssetTypeEnum.values)
    for (final subtype in type.subtypes) subtype: type,
};

/// Use the type and original path throughout confirmation. A stem alone can
/// resolve to a different file in a different TTS directory.
ScanResult planAssetDeletion(
  String selected,
  List<Asset> candidates,
  Map<String, Map<String, String>?> references,
  Map<String, ModTypeEnum> kinds,
) {
  final owners = <(AssetTypeEnum, String), Set<String>>{};
  for (final asset in candidates) {
    owners[(asset.type, assetUrlKey(asset.url))] = {};
  }
  for (final entry in references.entries) {
    for (final reference in entry.value!.entries) {
      final key = assetUrlKey(reference.key);
      final type = _types[reference.value];
      if (type == null) {
        // Older caches may lack a known subtype. Retain possible owners.
        for (final candidate in AssetTypeEnum.values) {
          owners[(candidate, key)]?.add(entry.key);
        }
      } else {
        owners[(type, key)]?.add(entry.key);
      }
    }
  }

  final exclusive = <Asset>[];
  final shared = <Asset>[];
  final details = <String, List<String>>{};
  final counts = <ModTypeEnum, int>{};
  final seen = <String>{};
  for (final asset in candidates) {
    final path = asset.filePath;
    if (path == null || path.isEmpty || !seen.add(p.normalize(path))) continue;
    final users = owners[(asset.type, assetUrlKey(asset.url))]!;
    if (!users.contains(selected)) continue;
    if (users.length == 1) {
      exclusive.add(asset);
      continue;
    }
    shared.add(asset);
    final others = users.where((owner) => owner != selected).toList();
    details[asset.url] = others;
    for (final owner in others) {
      final kind = kinds[owner]!;
      counts[kind] = (counts[kind] ?? 0) + 1;
    }
  }
  return ScanResult(
    filesToDelete: exclusive,
    sharedFilesToDelete: shared,
    sharedAssetInfo: SharedAssetInfo(
      sharedWithMods: counts[ModTypeEnum.mod] ?? 0,
      sharedWithSaves: counts[ModTypeEnum.save] ?? 0,
      sharedWithSavedObjects: counts[ModTypeEnum.savedObject] ?? 0,
      sharedAssetDetails: details,
    ),
  );
}

/// Recheck the approved paths against the current directory. Never substitute
/// a different extension or a newly discovered alias after confirmation.
/// Paths that can't be read or deleted go into [failures], with the reason.
Future<List<String>> deletePlannedAssets(
  List<Asset> assets,
  Map<AssetTypeEnum, String> directories, {
  Set<String>? archivedPaths,
  Map<String, String>? failures,
}) async {
  final deleted = <String>[];
  for (final type in AssetTypeEnum.values) {
    final root = directories[type];
    if (root == null || root.isEmpty) continue;
    final candidates = {
      for (final asset in assets)
        if (asset.type == type) assetUrlKey(asset.url): asset,
    };
    if (candidates.isEmpty) continue;
    final matches = <String, String?>{};
    try {
      await for (final file in Directory(root).list(followLinks: false)) {
        if (file is! File) continue;
        final ext = p.extension(file.path).toLowerCase();
        if (const {'.tmp', '.part', '.partial'}.contains(ext)) continue;
        final key = assetStemKey(p.basenameWithoutExtension(file.path));
        if (!candidates.containsKey(key)) continue;
        matches[key] = matches.containsKey(key) ? null : p.normalize(file.path);
      }
    } on FileSystemException catch (error) {
      failures?[root] = failureReason(error);
      // A partial directory listing cannot establish uniqueness.
      continue;
    }
    for (final entry in matches.entries) {
      final path = entry.value;
      final asset = candidates[entry.key]!;
      if (path == null || !p.equals(asset.filePath!, path)) {
        failures?[asset.filePath!] = appText.filesChangedSinceCheck;
        continue;
      }
      if (archivedPaths != null && !archivedPaths.contains(path)) continue;
      try {
        if (await FileSystemEntity.type(path, followLinks: false) !=
            FileSystemEntityType.file) {
          failures?[path] = appText.notAFileAnymore;
          continue;
        }
        await File(path).delete();
        deleted.add(getFileNameFromURL(asset.url));
      } on FileSystemException catch (error) {
        failures?[path] = failureReason(error);
        // Preserve best-effort deletion and report only confirmed changes.
        continue;
      }
    }
  }
  return deleted;
}
