import 'dart:io'
    show
        File,
        FileStat,
        FileSystemEntity,
        FileSystemEntityType,
        FileSystemException;

import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/backups/backup_status.dart'
    show isBackupOutOfDate;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show BulkBackupBehaviorEnum;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;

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
/// one that the entry was matched with. Only then may cleanup rely on it.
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
      _entries[await _identity(path)] = mod;

  /// The entry that the backup at [path] was made for.
  Future<Mod?> entryOf(String path) async =>
      _entries.isEmpty ? null : _entries[await _identity(path)];

  /// Most disks of Windows and macOS ignore case, so the name isn't enough. The
  /// path of a file that exists comes back as it is on the disk. A new backup
  /// replaces a link in its place, not the file that the link leads to.
  static Future<String> _identity(String path) async {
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
}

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
