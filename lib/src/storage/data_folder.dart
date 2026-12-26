import 'dart:io';

import 'package:path/path.dart' as p;

/// The folder with the app's own data.
///
/// Versions before 2.2 kept it in the user's documents. [prepare] copies it from
/// there once, and never changes the files there, so those versions still work.
class DataFolder {
  DataFolder(this.path, {required this.earlier});

  final String path;

  /// Where earlier versions keep their data, or null when there's no such place.
  /// Throws when it can't be reached.
  final Future<String?> Function() earlier;

  /// The boxes to copy. The asset URLs of earlier versions are left behind,
  /// because this one reads them from the library.
  ///
  /// AppData comes last. Once it's here everything is, and nothing is copied
  /// over it anymore.
  static const _boxes = ['modmetadata', 'modmetadatav2', 'backupcache', _last];
  static const _last = 'appdata';

  /// Call this before opening a box. When it throws, no box may be opened: that
  /// makes an AppData box, so the earlier one would never be copied.
  Future<void> prepare() => _unlessReady(() async {
        try {
          await _copy();
        } on DataInUse {
          rethrow;
        } catch (error) {
          throw CopyFailed(error);
        }
      });

  /// Instead of [prepare], when the user doesn't want to wait for the earlier
  /// data. It won't be copied later.
  Future<void> startEmpty() =>
      _unlessReady(() => File(p.join(path, '$_last.hive')).create());

  Future<void> _unlessReady(Future<void> Function() action) async {
    if (_isReady(await _names(path))) return;
    await Directory(path).create(recursive: true);
    // Another copy of the app can be doing this now. Wait for it.
    final lock = await File(p.join(path, 'copying.lock')).open(
        mode: FileMode.append);
    try {
      await lock.lock(FileLock.blockingExclusive);
      if (!_isReady(await _names(path))) await action();
    } finally {
      await lock.close();
    }
  }

  static bool _isReady(Set<String> names) =>
      names.contains('$_last.hive') || names.contains('$_last.hivec');

  /// Empty when there's no such folder. Throws when it can't be read, because
  /// that doesn't mean that nothing is there.
  static Future<Set<String>> _names(String folder) async {
    try {
      return {
        await for (final file in Directory(folder).list(followLinks: false))
          p.basename(file.path).toLowerCase(),
      };
    } on FileSystemException catch (error) {
      // Not exists(), and not PathNotFoundException: they also mean a drive or
      // server that doesn't answer. A link can lead to a drive that isn't there.
      final code = error.osError?.errorCode;
      final notFound = code == 2 || Platform.isWindows && code == 3;
      if (notFound && !await FileSystemEntity.isLink(folder)) return {};
      rethrow;
    }
  }

  Future<void> _copy() async {
    final from = await earlier();
    if (from == null) return;
    final locks = await _lockBoxes(from, await _names(from));
    try {
      final files = _filesToCopy(await _names(from));
      final contents = <String, List<int>>{};
      for (final name in files) {
        final content = await File(p.join(from, name)).readAsBytes();
        final copy = File(p.join(path, '$name.copy'));
        await copy.writeAsBytes(content, flush: true);
        _expectSame(content, await copy.readAsBytes(), copy.path);
        contents[name] = content;
      }
      // An earlier version may have started meanwhile.
      if (_filesToCopy(await _names(from)).join('/') != files.join('/')) {
        throw CopyProblem(CopyProblemKind.changed, from);
      }
      for (final MapEntry(key: name, value: content) in contents.entries) {
        final file = File(p.join(from, name));
        _expectSame(content, await file.readAsBytes(), file.path);
      }
      for (final name in files) {
        await File(p.join(path, '$name.copy')).rename(p.join(path, name));
      }
    } finally {
      for (final lock in locks) {
        await lock.close();
      }
    }
  }

  static List<String> _filesToCopy(Set<String> names) => [
    for (final box in _boxes)
      if (names.contains('$box.hive'))
        '$box.hive'
      // What older versions of macOS leave of a file that's only in iCloud.
      else if (names.contains('.$box.hive.icloud') ||
          names.contains('.$box.hivec.icloud'))
        throw CopyProblem(CopyProblemKind.onlyInICloud, '$box.hive')
      // All there is after a crash while Hive made the file smaller.
      else if (names.contains('$box.hivec'))
        '$box.hivec',
  ];

  /// Hive locks these while a box is open. Holding them keeps an earlier version
  /// from changing the files during the copy.
  static Future<List<RandomAccessFile>> _lockBoxes(
      String folder, Set<String> names) async {
    final locks = <RandomAccessFile>[];
    try {
      for (final box in _boxes) {
        if (!names.contains('$box.lock')) continue;
        final file =
            await File(p.join(folder, '$box.lock')).open(mode: FileMode.append);
        locks.add(file);
        try {
          await file.lock();
        } on FileSystemException {
          throw const DataInUse();
        }
      }
      return locks;
    } catch (_) {
      for (final lock in locks) {
        await lock.close();
      }
      rethrow;
    }
  }

  static void _expectSame(List<int> a, List<int> b, String path) {
    var same = a.length == b.length;
    for (var i = 0; same && i < a.length; i++) {
      same = a[i] == b[i];
    }
    if (!same) throw CopyProblem(CopyProblemKind.different, path);
  }
}

/// The earlier data couldn't be copied. Any other error is about the folder that
/// this version uses, and starting without the earlier data can't help.
class CopyFailed implements Exception {
  const CopyFailed(this.cause);

  final Object cause;

  @override
  String toString() => '$cause';
}

class DataInUse implements Exception {
  const DataInUse();
}

enum CopyProblemKind { changed, onlyInICloud, different }

/// This file has no text for users, because the text needs Flutter and this has
/// to work without. The data folder error has the words.
class CopyProblem implements Exception {
  const CopyProblem(this.kind, this.path);

  final CopyProblemKind kind;
  final String path;

  @override
  String toString() => 'CopyProblem: ${kind.name}, $path';
}
