import 'dart:convert' show utf8;
import 'dart:io' show FileSystemException;

import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:hive_ce_flutter/hive_flutter.dart' show Box, Hive;

/// Manages a dedicated Hive box that caches backup zip asset counts.
///
/// Each entry is keyed by [cacheKey] and stores the `int` asset count. This
/// avoids re-reading zip central directories for files that haven't changed.
class BackupCache {
  static const String _boxName = 'BackupCache';

  late Box<int> _box;
  bool _initialized = false;

  /// Starts again with an empty cache when the file is damaged, because the
  /// counts can be read from the backups. A file that is in use or can't be
  /// reached is left alone.
  Future<void> initialize() async {
    if (!_initialized) {
      try {
        _box = await Hive.openBox<int>(_boxName);
      } on FileSystemException {
        rethrow;
      } catch (error) {
        debugPrint('BackupCache - starting again, damaged: $error');
        await Hive.deleteBoxFromDisk(_boxName);
        _box = await Hive.openBox<int>(_boxName);
      }
      _initialized = true;
    }
  }

  /// Another number counts all backups again, after a change to what counts.
  static const _rules = 2;

  /// Hive stores the length of a key in one byte. Release builds don't check it,
  /// and debug builds only count the characters. A key with more bytes makes the
  /// file unreadable.
  static const _maxKeyBytes = 255;

  /// Build the composite cache key for a backup file. A long one is replaced by
  /// its hash.
  static String cacheKey(String filepath, int lastModified, int fileSize) {
    final key = '$_rules|$filepath|$lastModified|$fileSize';
    final bytes = utf8.encode(key);
    return bytes.length <= _maxKeyBytes ? key : '${sha256.convert(bytes)}';
  }

  /// Look up a cached asset count. Returns null on cache miss.
  int? get(String key) {
    return _box.get(key);
  }

  /// Store a computed asset count.
  Future<void> put(String key, int assetCount) async {
    await _box.put(key, assetCount);
  }

  /// Bulk-put multiple entries at once.
  Future<void> putAll(Map<String, int> entries) async {
    await _box.putAll(entries);
  }

  /// Return all cached entries as a map.
  Map<String, int> getAll() {
    return Map<String, int>.from(_box.toMap());
  }

  /// Remove entries whose keys are not in [validKeys].
  Future<void> pruneStaleEntries(Set<String> validKeys) async {
    final keysToDelete = <String>[];
    for (final key in _box.keys) {
      if (!validKeys.contains(key as String)) {
        keysToDelete.add(key);
      }
    }
    if (keysToDelete.isNotEmpty) {
      await _box.deleteAll(keysToDelete);
    }
  }

  /// Clear the entire cache.
  Future<void> clear() async {
    await _box.clear();
  }
}
