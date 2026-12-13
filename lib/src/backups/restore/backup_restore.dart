import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart' show ArchiveFile, ZipDecoder, getCrc32;
import 'package:collection/collection.dart' show IterableExtension;
import 'package:path/path.dart' as p;

import 'package:tts_mod_vault/src/settings/directories/directories_state.dart';
import 'package:tts_mod_vault/src/state/enums/asset_type_enum.dart';
import 'package:tts_mod_vault/src/state/mods/mod_model.dart';
import 'package:tts_mod_vault/src/state/mods/mods_isolates.dart' show extractDateTimeStampFromString;

enum JsonConflictChoice { keepCurrent, useBackup, cancel }

class JsonImportConflict {
  final String jsonFileName;
  final String? localDateTimeStamp;
  final String? backupDateTimeStamp;
  final int existingAssetCount;
  final int backupAssetCount;
  final String targetPath;

  const JsonImportConflict({
    required this.jsonFileName,
    required this.localDateTimeStamp,
    required this.backupDateTimeStamp,
    required this.existingAssetCount,
    required this.backupAssetCount,
    required this.targetPath,
  });
}

typedef RestoreResult = ({
  String jsonPath,
  ModTypeEnum kind,
  bool keptCurrent,
  Map<AssetTypeEnum, Map<String, String>> assets,
  List<String> failed,
});

typedef _Entry = ({
  ArchiveFile file,
  String path,
  String root,
  AssetTypeEnum? asset,
  ModTypeEnum? kind,
});

/// The writer stores paths relative to the parent of Mods or the configured
/// Saves folder. Older archives may use Windows separators on any platform.
_Entry _locate(ArchiveFile file, DirectoriesState dirs) {
  final name = file.name.replaceAll('\\', '/');
  final parts = name.split('/');
  if (file.isSymbolicLink ||
      parts.length < 2 ||
      parts.any((s) =>
          s.isEmpty ||
          s == '.' ||
          s == '..' ||
          s.contains(':') ||
          (Platform.isWindows && (s.endsWith('.') || s.endsWith(' '))))) {
    throw FormatException('Invalid archive entry', name);
  }
  final top = parts.first.toLowerCase();
  final inMods = top == 'mods';
  final inSaves =
      top == 'saves' || top == p.basename(dirs.savesDir).toLowerCase();
  if (!inMods && !inSaves) throw FormatException('Unknown backup folder', name);
  final root = inMods ? dirs.modsDir : dirs.savesDir;
  if (!p.isAbsolute(root)) throw StateError('Missing restore folder');
  final relative = parts.sublist(1);
  final folder = relative.first.toLowerCase();
  final workshop = inMods && folder == 'workshop' && relative.length > 1;
  final savedObject =
      !inMods && folder == 'saved objects' && relative.length > 1;
  if (workshop) relative[0] = 'Workshop';
  if (savedObject) relative[0] = 'Saved Objects';
  final asset = inMods && relative.length == 2
      ? AssetTypeEnum.values
          .firstWhereOrNull((t) => t.label.toLowerCase() == folder)
      : null;
  if (asset != null) relative[0] = asset.label;
  final isJson =
      (workshop || !inMods) && p.extension(name).toLowerCase() == '.json';
  final kind = !isJson
      ? null
      : workshop
          ? ModTypeEnum.mod
          : savedObject
              ? ModTypeEnum.savedObject
              : ModTypeEnum.save;
  return (
    file: file,
    root: root,
    path: p.normalize(p.joinAll([root, ...relative])),
    kind: kind,
    asset: asset
  );
}

String _jsonDirectory(
    _Entry json, List<Mod> library, String? target, DirectoriesState dirs) {
  final name = p.basename(json.path).toLowerCase();
  final matches = library
      .where((entry) =>
          entry.modType == json.kind &&
          p.basename(entry.jsonFilePath).toLowerCase() == name)
      .toList();
  final directory = p.normalize(target ??
      (matches.length == 1
          ? p.dirname(matches.single.jsonFilePath)
          : p.dirname(json.path)));
  final root = switch (json.kind!) {
    ModTypeEnum.mod => dirs.workshopDir,
    ModTypeEnum.save => dirs.savesDir,
    ModTypeEnum.savedObject => dirs.savedObjectsDir,
  };
  if ((!p.equals(root, directory) && !p.isWithin(root, directory)) ||
      (json.kind == ModTypeEnum.save &&
          (p.equals(dirs.savedObjectsDir, directory) ||
              p.isWithin(dirs.savedObjectsDir, directory)))) {
    throw FormatException(
        'Restore folder does not match the entry type', directory);
  }
  return directory;
}

/// Stage beside the destination so a failed write preserves the previous file.
Future<void> _write(_Entry entry) async {
  final bytes = entry.file.content;
  if (bytes.length != entry.file.size || getCrc32(bytes) != entry.file.crc32) {
    throw FormatException('Corrupt archive entry', entry.file.name);
  }
  final output = File(entry.path);
  await output.parent.create(recursive: true);
  final temp = await output.parent.createTemp('.vault-restore-');
  final staged = File(p.join(temp.path, 'entry.partial'));
  try {
    await staged.writeAsBytes(bytes);
    await staged.rename(output.path);
  } finally {
    try {
      if (await staged.exists()) await staged.delete();
      await temp.delete();
    } on FileSystemException {
      // A cleanup error must not hide a successful replacement.
    }
  }
}

/// Resolve every target before the first write. A cancelled conflict returns
/// null. Failure to restore the primary JSON stops the rest of the import.
Future<RestoreResult?> restoreBackup(
  String archivePath,
  DirectoriesState dirs,
  List<Mod> library, {
  String? targetJsonDir,
  Future<JsonConflictChoice> Function(JsonImportConflict)? onJsonConflict,
  required void Function(int current, int total) onProgress,
}) async {
  final archive =
      ZipDecoder().decodeBytes(await File(archivePath).readAsBytes());
  final entries =
      archive.where((f) => f.isFile).map((f) => _locate(f, dirs)).toList();
  final primary = entries.where((e) => e.kind != null).singleOrNull;
  if (primary == null) throw const FormatException('Expected one library JSON');
  final folder = _jsonDirectory(primary, library, targetJsonDir, dirs);
  final targets = <String>{};
  final checked = <String>{};
  final plan = <_Entry>[];
  for (final entry in [primary, ...entries.where((e) => e.kind == null)]) {
    final sibling = p.equals(p.dirname(entry.path), p.dirname(primary.path));
    final path = sibling ? p.join(folder, p.basename(entry.path)) : entry.path;
    if (!p.isWithin(entry.root, path) || !targets.add(p.canonicalize(path))) {
      throw FormatException('Invalid or duplicate restore destination', path);
    }
    // Existing links below the configured root must not redirect a write.
    var parent = p.dirname(path);
    while (p.isWithin(entry.root, parent) && checked.add(parent)) {
      if (await FileSystemEntity.isLink(parent)) {
        throw FileSystemException('Linked restore folder', parent);
      }
      parent = p.dirname(parent);
    }
    plan.add((
      file: entry.file,
      path: path,
      root: entry.root,
      asset: entry.asset,
      kind: entry.kind
    ));
  }

  final json = plan.first;
  final local = File(json.path);
  var kept = false;
  if (await local.exists() && onJsonConflict != null) {
    final backupDate = extractDateTimeStampFromString(
        utf8.decode(json.file.content, allowMalformed: true));
    final localDate =
        extractDateTimeStampFromString(await local.readAsString());
    final oldTime = int.tryParse(backupDate ?? '');
    final currentTime = int.tryParse(localDate ?? '');
    if (oldTime != null && currentTime != null && currentTime > oldTime) {
      final existing =
          library.firstWhereOrNull((m) => p.equals(m.jsonFilePath, json.path));
      final choice = await onJsonConflict(JsonImportConflict(
        jsonFileName: p.basename(json.path),
        localDateTimeStamp: localDate,
        backupDateTimeStamp: backupDate,
        existingAssetCount: existing?.existingAssetCount ?? 0,
        backupAssetCount: plan.where((e) => e.asset != null).length,
        targetPath: json.path,
      ));
      if (choice == JsonConflictChoice.cancel) return null;
      kept = choice == JsonConflictChoice.keepCurrent;
    }
  }

  final assets = <AssetTypeEnum, Map<String, String>>{};
  final failed = <String>[];
  for (final (index, entry) in plan.indexed) {
    onProgress(index + 1, plan.length);
    if (index == 0 && kept) continue;
    try {
      await _write(entry);
      final type = entry.asset;
      if (type != null) {
        (assets[type] ??= {})[p.basenameWithoutExtension(entry.path)] =
            entry.path;
      }
    } on Exception {
      if (index == 0) rethrow;
      failed.add(entry.path);
    }
  }
  return (
    jsonPath: json.path,
    kind: json.kind!,
    keptCurrent: kept,
    assets: assets,
    failed: failed
  );
}
