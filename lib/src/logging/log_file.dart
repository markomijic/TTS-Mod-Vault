import 'dart:convert' show utf8;
import 'dart:io';
import 'dart:math' show max;
import 'dart:typed_data' show BytesBuilder;

import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:path/path.dart' as p;

/// Keeps the log of this run and of the runs before it in [folder].
///
/// Callers never wait for the disk. Lines that arrive during a write go into the
/// next one, so many at once don't mean many writes. When something goes wrong,
/// lines are lost, but the app goes on.
class LogFile {
  LogFile(this.folder, {this.maxBytes = 1024 * 1024, this.maxFiles = 5});

  final String folder;

  /// Per file. The oldest lines go first when a run has more.
  final int maxBytes;

  /// Including the one of this run.
  final int maxFiles;

  final _waiting = <String>[];
  Future<void>? _writing;
  var _started = false;
  var _size = 0;

  String get path => _pathOf(0);

  String _pathOf(int age) =>
      p.join(folder, age == 0 ? 'vault.log' : 'vault.$age.log');

  void write(String text) {
    _waiting.add(text);
    _writing ??= _writeAll();
  }

  /// Completes when every line so far is in the file, or lost.
  Future<void> flush() => _writing ?? Future.value();

  Future<void> _writeAll() async {
    // Lines that are added right after this one can still join it.
    await null;
    try {
      while (_waiting.isNotEmpty) {
        final text = _waiting.map((line) => '$line\n').join();
        _waiting.clear();
        try {
          await _append(utf8.encode(text));
        } on FileSystemException catch (error) {
          debugPrint('Could not write the log: $error');
        }
      }
    } finally {
      _writing = null;
    }
  }

  Future<void> _append(List<int> bytes) async {
    if (!_started) {
      await Directory(folder).create(recursive: true);
      await _makeRoom();
      _started = true;
      final file = File(path);
      _size = await file.exists() ? await file.length() : 0;
    }
    if (_size + bytes.length > maxBytes) {
      bytes = await _newest(bytes);
      // Beside it first, so that a crash can't take the lines that stay.
      final shorter = File('$path.new');
      await shorter.writeAsBytes(bytes);
      await shorter.rename(path);
      _size = bytes.length;
    } else {
      await File(path).writeAsBytes(bytes, mode: FileMode.append);
      _size += bytes.length;
    }
  }

  /// The last lines of the file and [added] that fill half of it. A full one
  /// would have to be written again for the next line.
  Future<List<int>> _newest(List<int> added) async {
    final file = File(path);
    final all = BytesBuilder(copy: false);
    if (await file.exists()) all.add(await file.readAsBytes());
    all.add(added);
    final bytes = all.takeBytes();
    var start = max(0, bytes.length - maxBytes ~/ 2);
    if (start > 0) {
      // Not in the middle of an entry, whose later lines are indented.
      const newline = 10, space = 32;
      int next(bool Function(int) fits) {
        for (var i = start; i < bytes.length; i++) {
          if (bytes[i - 1] == newline && fits(i)) return i;
        }
        return -1;
      }

      final entry = next((i) => bytes[i] != space);
      // The last entry alone can be longer. Then keep its last lines.
      final line = entry >= 0 ? entry : next((_) => true);
      if (line >= 0) start = line;
    }
    return bytes.sublist(start);
  }

  /// Each file becomes one run older, and the oldest is deleted.
  Future<void> _makeRoom() async {
    for (var age = maxFiles - 1; age >= 0; age--) {
      final file = File(_pathOf(age));
      try {
        if (!await file.exists()) continue;
        if (age == maxFiles - 1) {
          await file.delete();
        } else {
          await file.rename(_pathOf(age + 1));
        }
      } on FileSystemException catch (error) {
        // Such as a file that is open in another app on Windows.
        debugPrint('Could not move a log file: $error');
      }
    }
  }
}
