import 'dart:io'
    show
        File,
        FileStat,
        FileSystemEntity,
        FileSystemEntityType,
        FileSystemException;

import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/backups/archive/zip_central_directory_reader.dart'
    show ZipCentralDirectoryReader;
import 'package:tts_mod_vault/src/backups/backup_filename.dart'
    show getBackupFilenameByMod, getEarlierBackupFilenames;
import 'package:tts_mod_vault/src/backups/backup_status.dart'
    show isBackupOutOfDate;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show BulkBackupBehaviorEnum;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod, ModTypeEnum;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

sealed class BulkBackupPlan {
  const BulkBackupPlan();
}

/// Write a backup into [folder]. Without [replaceExisting] nothing was there,
/// and a file that appears in the meantime must be kept. With [replaceOnly] the
/// same goes for a file that no longer has that version.
class WriteBackup extends BulkBackupPlan {
  const WriteBackup(
    this.folder, {
    required this.replaceExisting,
    this.replaceOnly,
  });

  final String folder;
  final bool replaceExisting;
  final FileVersion? replaceOnly;
}

/// Tells whether a file changed since it was looked at.
typedef FileVersion = ({DateTime modified, int size});

/// Leave the backup at [path] alone. [isKnown] tells whether it's still the
/// one that the entry was matched with. Any other is worth a warning.
class KeepBackup extends BulkBackupPlan {
  const KeepBackup(this.path, {required this.isKnown});

  final String path;
  final bool isKnown;
}

/// Applies [behavior] to the files that are on disk now. The catalog can lack
/// a backup, such as one in a linked folder, or be older than the files.
///
/// Pass [mod] as it was before the bulk action. A backup that the action made
/// for another entry with the same name is then not taken for its own.
Future<BulkBackupPlan> planBulkBackup(
  Mod mod, {
  required BulkBackupBehaviorEnum behavior,
  required String selectedFolder,
  required String filename,
}) async {
  bool keeps(FileStat file) => switch (behavior) {
        BulkBackupBehaviorEnum.skip => true,
        BulkBackupBehaviorEnum.replace => false,
        // Keep what can't be judged.
        BulkBackupBehaviorEnum.replaceIfOutOfDate =>
          file.type != FileSystemEntityType.file ||
              !isBackupOutOfDate(_modifiedSeconds(file), mod.dateTimeStamp),
      };

  var folder = selectedFolder;
  final known = mod.backup;
  if (known != null && await isPathTaken(known.filepath)) {
    final file = await File(known.filepath).stat();
    if (keeps(file)) {
      return KeepBackup(known.filepath, isKnown: _isUnchanged(known, file));
    }
    folder = p.dirname(known.filepath);
  }

  // The known backup can have another name than the new one.
  final target = p.join(folder, filename);
  if (behavior == BulkBackupBehaviorEnum.replace) {
    return WriteBackup(folder, replaceExisting: true);
  }
  if (!await isPathTaken(target)) {
    return WriteBackup(folder, replaceExisting: false);
  }
  final file = await File(target).stat();
  if (keeps(file)) return KeepBackup(target, isKnown: false);
  return WriteBackup(
    folder,
    replaceExisting: true,
    replaceOnly: (modified: file.modified, size: file.size),
  );
}

/// The backups that one bulk action has made so far, and for which entries. Two
/// entries can have the same backup filename, and only the first gets a backup.
class WrittenBackups {
  final _entries = <String, Mod>{};

  Future<void> add(String path, Mod mod) async =>
      _entries[await _fileIdentity(path)] = mod;

  /// The entry that the backup at [path] was made for.
  Future<Mod?> entryOf(String path) async =>
      _entries.isEmpty ? null : _entries[await _fileIdentity(path)];
}

/// Most disks of Windows and macOS ignore case, so the name isn't enough. The
/// path of a file that exists comes back as it is on the disk. A new backup
/// replaces a link in its place, not the file that the link leads to.
Future<String> _fileIdentity(String path) async {
  try {
    if (await FileSystemEntity.isLink(path)) {
      final folder = await File(path).parent.resolveSymbolicLinks();
      return p.join(folder, p.basename(path));
    }
    return await File(path).resolveSymbolicLinks();
  } on FileSystemException {
    return p.canonicalize(path);
  }
}

/// Finds the entries of the library that can share a backup, because they have
/// the same backup filename.
class SharedBackups {
  SharedBackups(
    Iterable<Mod> library, {
    required bool forceJsonName,
    required this.nameInBackup,
  }) {
    for (final mod in library) {
      // With forced names, a backup without the JSON filename still counts.
      for (final filename in {
        getBackupFilenameByMod(mod, false),
        if (forceJsonName) getBackupFilenameByMod(mod, true),
        ...getEarlierBackupFilenames(mod, false),
        if (forceJsonName) ...getEarlierBackupFilenames(mod, true),
      }) {
        (_entries[_key(filename)] ??= []).add((filename, mod));
      }
    }
  }

  /// The entries by the name of their JSON file in a backup.
  late final _byJson = {
    for (final (_, mod) in _entries.values.expand((entries) => entries))
      if (nameInBackup(mod) case final name?) _withoutTop(name): mod,
  };

  /// The name that the JSON file of an entry has in its backup.
  final String? Function(Mod mod) nameInBackup;
  final _entries = <String, List<(String, Mod)>>{};

  /// By path, so that each name is looked up once in a folder.
  final _identities = <String, Future<String>>{};

  static const _folded = {
    'ß': 'ss',
    'ſ': 's',
    'ŉ': 'n',
    'ẚ': 'a',
    '\u212a': 'k',
    '\u037e': ';',
    '\u1fef': '`',
    'ﬀ': 'ff',
    'ﬁ': 'fi',
    'ﬂ': 'fl',
    'ﬃ': 'ffi',
    'ﬄ': 'ffl',
    'ﬅ': 'st',
    'ﬆ': 'st',
  };

  /// The same for all names that a disk can treat as one. Windows and macOS
  /// ignore case, and macOS also how an accent or "ß" is written. Other names
  /// can have the same key too, so [_isSameFile] has the last word.
  static String _key(String filename) => filename
      .replaceAll('\u0130', 'i\u0307')
      .toLowerCase()
      .replaceAllMapped(RegExp('[${_folded.keys.join()}]'),
          (match) => _folded[match[0]]!)
      .replaceAll(RegExp('.?[\u0300-\u036f]+'), '')
      .replaceAll(RegExp(r'[^\x00-\x7f]'), '');

  Future<bool> _isSameFile(String path, String filename) async {
    if (p.basename(path) == filename) return true;
    final other = p.join(p.dirname(path), filename);
    // The path of a link doesn't come back as it is on the disk.
    if (await FileSystemEntity.isLink(path)) {
      try {
        return await FileSystemEntity.identical(path, other);
      } on FileSystemException {
        return false;
      }
    }
    return await _identityOf(path) == await _identityOf(other);
  }

  Future<String> _identityOf(String path) =>
      _identities[path] ??= _fileIdentity(path);

  /// Another entry that the backup at [path] could belong to. Null when no other
  /// has that filename or its JSON file in it, or when the JSON file of [mod] is in the backup. The other
  /// can also have a new name now, or be gone.
  Future<OtherOwner?> otherOwner(String path, Mod mod) async {
    final others = [
      for (final (filename, other)
          in _entries[_key(p.basename(path))] ?? const <(String, Mod)>[])
        if (other.entryKey != mod.entryKey && await _isSameFile(path, filename))
          other,
    ];
    // With the JSON filename in it, the name alone says whose it is. A link is
    // replaced itself, and the backup that it leads to stays.
    final isClear = mod.modType != ModTypeEnum.savedObject &&
            p.basename(path).contains('(${mod.jsonFileName})') ||
        await FileSystemEntity.isLink(path);
    if (others.isEmpty && isClear) return null;

    Set<String> names;
    try {
      names = {
        for (final entry in await ZipCentralDirectoryReader.readEntries(path))
          if (entry.name.replaceAll('\\', '/') case final name
              when name.contains('/'))
            _withoutTop(name),
      };
    } catch (_) {
      // Nobody can tell whose it is.
      names = const {};
    }
    bool has(Mod mod) {
      final name = nameInBackup(mod);
      return name != null && names.contains(_withoutTop(name));
    }

    if (has(mod)) return null;
    // Also one whose file name doesn't lead to this backup.
    final other = names.map((name) => _byJson[name]).nonNulls.firstOrNull;
    if (other != null) return ownerOf(other);
    final stranger = isClear ? null : _strangerIn(names, mod);
    if (stranger != null) {
      return (name: appText.entryNotInLibrary(stranger), jsonPath: stranger);
    }
    return others.isEmpty ? null : ownerOf(others.first);
  }
}

/// The JSON file in a backup, if it isn't the one of [mod]. Moving a file to
/// another folder makes no difference, except that saved objects in several
/// folders often have the same name. After a new name for one of those, its
/// backup still has the old one.
String? _strangerIn(Set<String> names, Mod mod) {
  final own = '${mod.jsonFileName}.json'.toLowerCase();
  final files = names.where((name) => name.toLowerCase().endsWith('.json'));
  bool isOwnName(String name) => name.split('/').last.toLowerCase() == own;
  if (mod.modType == ModTypeEnum.savedObject) {
    return files.where(isOwnName).firstOrNull;
  }
  return files.any(isOwnName) ? null : files.firstOrNull;
}

typedef OtherOwner = ({String name, String jsonPath});

OtherOwner ownerOf(Mod mod) =>
    (name: mod.nameAndFile, jsonPath: mod.jsonFilePath);

/// The Mods and Saves folders may have had other names than now.
String _withoutTop(String name) => name.substring(name.indexOf('/') + 1);

/// Whether anything is at [path], including a link that leads nowhere.
Future<bool> isPathTaken(String path) async =>
    await FileSystemEntity.type(path, followLinks: false) !=
    FileSystemEntityType.notFound;

bool _isUnchanged(ExistingBackup known, FileStat file) =>
    file.type == FileSystemEntityType.file &&
    file.size == known.fileSize &&
    _modifiedSeconds(file) == known.lastModifiedTimestamp;

int _modifiedSeconds(FileStat file) =>
    file.modified.millisecondsSinceEpoch ~/ 1000;
