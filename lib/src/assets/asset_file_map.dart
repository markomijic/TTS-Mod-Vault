import 'dart:collection' show UnmodifiableMapBase;
import 'dart:convert' show utf8;
import 'dart:typed_data' show Int32List, Uint8List;

import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_name.dart'
    show assetStemKey, assetUrlKey, getFileNameFromURL, newSteamUserContentUrl, oldCloudUrl;

/// The files of one asset folder, found by [assetStemKey] of their names.
///
/// Behaves like a `Map<String, String>` from key to path, but keeps all names in
/// one block of bytes. A map with a million entries takes seconds to build and
/// to copy to workers. This takes a fraction, and creates a path only when
/// somebody asks for it.
///
/// Immutable. [withFiles] shares the scanned files with the new instance.
class AssetFileMap extends UnmodifiableMapBase<String, String> {
  AssetFileMap._(this._names, this._hashes, this._slots, this._added);

  factory AssetFileMap.empty() => AssetFileMap.of(FolderNames(''));

  /// Later names replace earlier ones with the same key, as in a map.
  factory AssetFileMap.of(FolderNames names) {
    // At least half stays empty, so that searches end quickly.
    var size = 16;
    while (size < names.length * 2) {
      size *= 2;
    }
    final slots = Int32List(size);
    final hashes = Int32List(names.length);
    for (var index = 0; index < names.length; index++) {
      _lookup.setName(names, index);
      final hash = hashes[index] = _lookup.hash;
      var slot = hash & (size - 1);
      while (slots[slot] != 0) {
        final other = slots[slot] - 1;
        if (hashes[other] == hash &&
            (_candidate..setName(names, other)).matches(_lookup)) {
          break;
        }
        slot = (slot + 1) & (size - 1);
      }
      slots[slot] = index + 1;
    }
    return AssetFileMap._(names, hashes, slots, const {});
  }

  /// To find URLs of these files with [hasFileForUrl]. The paths mean nothing.
  factory AssetFileMap.ofStems(Iterable<String> stems) {
    final names = FolderNames('');
    for (final stem in stems) {
      // The dot keeps a stem that has one itself from being cut.
      final name = utf8.encode('$stem.');
      names.add(name, 0, name.length);
    }
    return AssetFileMap.of(names);
  }

  final FolderNames _names;
  final Int32List _hashes;

  /// Open addressing. Zero is empty, otherwise an index into [_names] plus one.
  final Int32List _slots;

  /// Files that appeared after the scan, by key.
  final Map<String, String> _added;

  /// [files] maps filename stems to paths.
  AssetFileMap withFiles(Map<String, String> files) =>
      AssetFileMap._(_names, _hashes, _slots, {
        ..._added,
        for (final entry in files.entries) assetStemKey(entry.key): entry.value,
      });

  /// The path for the URL at [start] to [end] of [text], or null if missing.
  /// Same result as looking up [assetUrlKey], without creating strings.
  String? pathForUrl(String text, int start, int end) {
    if (_added.isNotEmpty) {
      final added = _added[assetUrlKey(text.substring(start, end))];
      if (added != null) return added;
    }
    final index = _find(_lookup..setUrl(text, start, end));
    return index < 0 ? null : _names.path(index);
  }

  /// Whether [pathForUrl] finds a file. Faster, because it needs no path.
  bool hasFileForUrl(String text, int start, int end) =>
      _find(_lookup..setUrl(text, start, end)) >= 0 ||
      (_added.isNotEmpty &&
          _added.containsKey(assetUrlKey(text.substring(start, end))));

  @override
  String? operator [](Object? key) {
    if (key is! String) return null;
    final added = _added[key];
    if (added != null) return added;
    final index = _find(_lookup..setStem(key, 0, key.length));
    return index < 0 ? null : _names.path(index);
  }

  /// The index into [_names], or -1.
  int _find(_KeyBuffer wanted) {
    final hash = wanted.hash;
    final mask = _slots.length - 1;
    var slot = hash & mask;
    while (true) {
      final index = _slots[slot] - 1;
      if (index < 0) return -1;
      if (_hashes[index] == hash &&
          (_candidate..setName(_names, index)).matches(wanted)) {
        return index;
      }
      slot = (slot + 1) & mask;
    }
  }

  @override
  bool containsKey(Object? key) =>
      key is String &&
      (_added.containsKey(key) ||
          _find(_lookup..setStem(key, 0, key.length)) >= 0);

  @override
  Iterable<String> get keys sync* {
    for (final slot in _slots) {
      if (slot == 0) continue;
      final key = assetStemKey(_names.stem(slot - 1));
      if (!_added.containsKey(key)) yield key;
    }
    yield* _added.keys;
  }
}

// One pair for each isolate.
final _lookup = _KeyBuffer();
final _candidate = _KeyBuffer();

/// The names of the files in one folder, as UTF-8 bytes one after another.
class FolderNames {
  FolderNames(this.folder);

  final String folder;
  Uint8List _bytes = Uint8List(1024);

  /// Where each name ends.
  Int32List _ends = Int32List(64);
  int length = 0;

  void add(Uint8List source, int start, int end) {
    if (length == _ends.length) {
      _ends = Int32List(length * 2)..setRange(0, length, _ends);
    }
    final from = _start(length);
    final to = from + end - start;
    if (to > _bytes.length) {
      _bytes = Uint8List(to * 2)..setRange(0, from, _bytes);
    }
    _bytes.setRange(from, to, source, start);
    _ends[length++] = to;
  }

  int _start(int index) => index == 0 ? 0 : _ends[index - 1];

  /// Same rule as `basenameWithoutExtension`: a leading dot starts no extension.
  int _stemEnd(int index) {
    final start = _start(index), end = _ends[index];
    for (var i = end - 1; i > start; i--) {
      if (_bytes[i] == 0x2e) return i;
    }
    return end;
  }

  String stem(int index) => utf8.decode(
      Uint8List.sublistView(_bytes, _start(index), _stemEnd(index)),
      allowMalformed: true);

  String path(int index) => p.join(
      folder,
      utf8.decode(Uint8List.sublistView(_bytes, _start(index), _ends[index]),
          allowMalformed: true));
}

final _legacy = utf8.encode(getFileNameFromURL(oldCloudUrl).toLowerCase());
final _current =
    utf8.encode(getFileNameFromURL(newSteamUserContentUrl).toLowerCase());

/// Reusable bytes of one lookup key. Gives the same keys as [assetStemKey] and
/// [assetUrlKey]. The tests compare them.
class _KeyBuffer {
  Uint8List _bytes = Uint8List(512);
  int _length = 0;

  void setName(FolderNames names, int index) {
    final start = names._start(index), end = names._stemEnd(index);
    _reserve(end - start);
    final from = names._bytes, bytes = _bytes;
    var length = 0;
    for (var i = start; i < end; i++) {
      final c = from[i];
      if (c >= 0x80) {
        final stem = names.stem(index);
        return setStem(stem, 0, stem.length);
      }
      bytes[length++] = c >= 0x41 && c <= 0x5a ? c | 0x20 : c;
    }
    _length = length;
    _replaceLegacyHost();
  }

  void setStem(String text, int start, int end) {
    _reserve(end - start);
    final bytes = _bytes;
    var length = 0;
    for (var i = start; i < end; i++) {
      final c = text.codeUnitAt(i);
      if (c >= 0x80) {
        // Unicode has its own rules for lower case, so leave it to Dart.
        final key = utf8.encode(assetStemKey(text.substring(start, end)));
        _reserve(key.length);
        _bytes.setRange(0, key.length, key);
        _length = key.length;
        return;
      }
      bytes[length++] = c >= 0x41 && c <= 0x5a ? c | 0x20 : c;
    }
    _length = length;
    _replaceLegacyHost();
  }

  void setUrl(String text, int start, int end) {
    _reserve(end - start);
    final bytes = _bytes;
    var length = 0;
    for (var i = start; i < end; i++) {
      final c = text.codeUnitAt(i);
      final lower = c | 0x20;
      if (c < 0x80 && lower >= 0x61 && lower <= 0x7a) {
        bytes[length++] = lower;
      } else if (c >= 0x30 && c <= 0x39) {
        bytes[length++] = c;
      }
    }
    _length = length;
    _replaceLegacyHost();
  }

  void _reserve(int length) {
    final needed = length + _current.length;
    if (_bytes.length < needed) _bytes = Uint8List(needed * 2);
  }

  void _replaceLegacyHost() {
    if (_length < _legacy.length) return;
    for (var i = 0; i < _legacy.length; i++) {
      if (_bytes[i] != _legacy[i]) return;
    }
    final length = _length - _legacy.length + _current.length;
    _bytes.setRange(_current.length, length, _bytes, _legacy.length);
    _bytes.setRange(0, _current.length, _current);
    _length = length;
  }

  int get hash {
    final bytes = _bytes;
    var hash = 0x811c9dc5;
    for (var i = 0; i < _length; i++) {
      hash = ((hash ^ bytes[i]) * 0x01000193) & 0xffffffff;
    }
    // Signed, as Int32List returns it.
    return (hash ^ (hash >> 15)).toSigned(32);
  }

  bool matches(_KeyBuffer other) {
    if (_length != other._length) return false;
    final a = _bytes, b = other._bytes;
    // The ends of links differ most.
    for (var i = _length - 1; i >= 0; i--) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
