import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:archive/archive_io.dart'
    show Archive, ArchiveFile, InputFileStream, OutputFileStream, ZipDecoder;
import 'package:path/path.dart' as p;

import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/settings/directories/directories_state.dart';
import 'package:tts_mod_vault/src/assets/asset_type.dart';
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart'
    show extractDateTimeStampFromString, gameNameIn;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

enum JsonConflictChoice { keepCurrent, useBackup, cancel }

class JsonImportConflict {
  final String jsonFileName;
  final String? localDateTimeStamp;
  final String? backupDateTimeStamp;
  final int existingAssetCount;
  final int backupAssetCount;

  /// The names of the games. They can be null, as in the file.
  final String? localName;
  final String? backupName;

  /// Whether the two files may not be the same game, although their file names
  /// are equal. The game gives each user the same ones, such as TS_Save_1.
  final bool hasOtherName;

  const JsonImportConflict({
    required this.jsonFileName,
    required this.localDateTimeStamp,
    required this.backupDateTimeStamp,
    required this.existingAssetCount,
    required this.backupAssetCount,
    this.localName,
    this.backupName,
    this.hasOtherName = false,
  });
}

typedef RestoreResult = ({
  String jsonPath,
  ModTypeEnum kind,
  bool keptCurrent,
  Map<AssetTypeEnum, Map<String, String>> assets,

  /// The reason by path.
  Map<String, String> failed,
});

typedef _Local = ({
  ModTypeEnum modType,
  String jsonFilePath,
  int existingAssetCount,
});

typedef _Entry = ({
  ArchiveFile file,
  String path,
  String root,
  AssetTypeEnum? asset,
  ModTypeEnum? kind,
});

final _modsFolders = {
  'workshop',
  for (final type in AssetTypeEnum.values) type.folderName.toLowerCase(),
};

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
          (Platform.isWindows &&
              (s.contains(':') || s.endsWith('.') || s.endsWith(' '))))) {
    throw FormatException(appText.invalidArchiveEntry, name);
  }
  final top = parts.first.toLowerCase();
  var inMods = top == 'mods';
  var inSaves =
      top == 'saves' || top == p.basename(dirs.savesDir).toLowerCase();
  if (!inMods && !inSaves) {
    // The folders can have had other names when the backup was made. Then the
    // subfolder tells what this is. Next to entries there are only images.
    final subfolder = parts.length > 2 ? parts[1].toLowerCase() : '';
    final extension = p.extension(name).toLowerCase();
    inMods = _modsFolders.contains(subfolder) &&
        // No asset is a JSON file, so this is a save in a folder of that name.
        (extension != '.json' || subfolder == 'workshop');
    inSaves = !inMods && const {'.json', '.png'}.contains(extension);
    if (!inMods && !inSaves) {
      throw FormatException(appText.unknownBackupFolder, name);
    }
  }
  final root = inMods ? dirs.modsDir : dirs.savesDir;
  if (!p.isAbsolute(root)) throw StateError(appText.missingRestoreFolder);
  final relative = parts.sublist(1);
  final folder = relative.first.toLowerCase();
  final workshop = inMods && folder == 'workshop' && relative.length > 1;
  final savedObject =
      !inMods && folder == 'saved objects' && relative.length > 1;
  if (workshop) relative[0] = 'Workshop';
  if (savedObject) relative[0] = 'Saved Objects';
  final asset = inMods && relative.length == 2
      ? AssetTypeEnum.values
          .where((t) => t.folderName.toLowerCase() == folder)
          .firstOrNull
      : null;
  if (asset != null) relative[0] = asset.folderName;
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
    _Entry json, List<_Local> library, String? target, DirectoriesState dirs) {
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
        appText.restoreFolderMismatch, directory);
  }
  return directory;
}

/// Stage beside the destination so a failed write preserves the previous file.
Future<void> _write(_Entry entry) async {
  final output = File(entry.path);
  await output.parent.create(recursive: true);
  final temp = await output.parent.createTemp('.vault-restore-');
  final staged = File(p.join(temp.path, 'entry.partial'));
  try {
    // With verify enabled, writeContent checks decoded size and CRC while
    // streaming into the staging file. Never publish a failed decode.
    final sink = OutputFileStream(staged.path, bufferSize: 64 * 1024);
    try {
      entry.file.writeContent(sink);
    } finally {
      sink.closeSync();
    }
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
}) async {
  // Keep the asset lists, UI callbacks and provider state out of the worker.
  final locals = [
    for (final mod in library)
      (
        modType: mod.modType,
        jsonFilePath: mod.jsonFilePath,
        existingAssetCount: mod.existingAssetCount,
      ),
  ];
  final events = ReceivePort();
  Object? promptError;
  StackTrace? promptStack;
  // The worker only sends questions.
  events.listen((event) async {
    final (JsonImportConflict conflict, SendPort reply) = event;
    try {
      reply.send(await onJsonConflict!(conflict));
    } catch (error, stack) {
      promptError = error;
      promptStack = stack;
      reply.send(JsonConflictChoice.cancel);
    }
  });
  try {
    final result = await _runRestore(
      archivePath,
      dirs,
      locals,
      targetJsonDir,
      onJsonConflict != null,
      events.sendPort,
    );
    if (promptError != null) {
      Error.throwWithStackTrace(promptError!, promptStack!);
    }
    return result;
  } finally {
    events.close();
  }
}

// File-backed ZIP decoding and decompression use synchronous I/O. Open the
// input once in the worker and keep it alive through any conflict dialog.
Future<RestoreResult?> _runRestore(
  String path,
  DirectoriesState dirs,
  List<_Local> library,
  String? target,
  bool ask,
  SendPort events,
) => Isolate.run(() async {
  final input = InputFileStream(path);
  try {
    final archive = ZipDecoder().decodeStream(input, verify: true);
    return await _restore(archive, dirs, library, target, ask, events);
  } finally {
    input.closeSync();
  }
});

Future<JsonConflictChoice> _ask(
  SendPort events,
  JsonImportConflict conflict,
) async {
  final reply = ReceivePort();
  try {
    events.send((conflict, reply.sendPort));
    return await reply.first as JsonConflictChoice;
  } finally {
    reply.close();
  }
}

Future<RestoreResult?> _restore(
  Archive archive,
  DirectoriesState dirs,
  List<_Local> library,
  String? targetJsonDir,
  bool ask,
  SendPort events,
) async {
  final entries =
      archive.where((f) => f.isFile).map((f) => _locate(f, dirs)).toList();
  final primary = entries.where((e) => e.kind != null).singleOrNull;
  if (primary == null) throw FormatException(appText.expectedOneLibraryJson);
  final folder = _jsonDirectory(primary, library, targetJsonDir, dirs);
  final targets = <String>{};
  final checked = <String>{};
  final plan = <_Entry>[];
  for (final entry in [primary, ...entries.where((e) => e.kind == null)]) {
    final sibling = p.equals(p.dirname(entry.path), p.dirname(primary.path));
    final path = sibling ? p.join(folder, p.basename(entry.path)) : entry.path;
    if (!p.isWithin(entry.root, path) || !targets.add(p.canonicalize(path))) {
      throw FormatException(appText.invalidOrDuplicateRestoreDestination, path);
    }
    // Existing links below the configured root must not redirect a write.
    var parent = p.dirname(path);
    while (p.isWithin(entry.root, parent) && checked.add(parent)) {
      if (await FileSystemEntity.isLink(parent)) {
        throw FileSystemException(appText.linkedRestoreFolder, parent);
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
  var isOtherGame = false;
  if (ask && await local.exists()) {
    final backupText = utf8.decode(json.file.content, allowMalformed: true);
    final localText =
        utf8.decode(await local.readAsBytes(), allowMalformed: true);
    final backupDate = extractDateTimeStampFromString(backupText);
    final localDate = extractDateTimeStampFromString(localText);
    final backupName = gameNameIn(backupText);
    final localName = gameNameIn(localText);
    // A number is the Workshop ID, so that is the same mod.
    final hasOtherName = backupName != localName &&
        !(json.kind == ModTypeEnum.mod &&
            RegExp(r'^\d+$').hasMatch(p.basenameWithoutExtension(json.path)));
    final oldTime = int.tryParse(backupDate ?? '');
    final currentTime = int.tryParse(localDate ?? '');
    if (hasOtherName ||
        oldTime != null && currentTime != null && currentTime > oldTime) {
      final existing =
          library.where((m) => p.equals(m.jsonFilePath, json.path)).firstOrNull;
      final choice = await _ask(
        events,
        JsonImportConflict(
          jsonFileName: p.basename(json.path),
          localDateTimeStamp: localDate,
          backupDateTimeStamp: backupDate,
          existingAssetCount: existing?.existingAssetCount ?? 0,
          backupAssetCount: plan.where((e) => e.asset != null).length,
          localName: localName,
          backupName: backupName,
          hasOtherName: hasOtherName,
        ),
      );
      if (choice == JsonConflictChoice.cancel) return null;
      kept = choice == JsonConflictChoice.keepCurrent;
      isOtherGame = hasOtherName;
    }
  }

  final assets = <AssetTypeEnum, Map<String, String>>{};
  final failed = <String, String>{};
  final cover = '${p.withoutExtension(json.path)}.png';
  for (final (index, entry) in plan.indexed) {
    // The image next to the JSON file belongs to it.
    final isKept = index == 0 ||
        p.equals(entry.path, cover) &&
            (isOtherGame || File(cover).existsSync());
    if (kept && isKept) {
      entry.file.clear();
      continue;
    }
    try {
      await _write(entry);
      final type = entry.asset;
      if (type != null) {
        (assets[type] ??= {})[p.basenameWithoutExtension(entry.path)] =
            entry.path;
      }
    } on Exception catch (error) {
      if (index == 0) rethrow;
      failed[entry.path] = failureReason(error);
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
