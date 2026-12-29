import 'dart:async' show TimeoutException, unawaited;
import 'dart:io' show FileSystemException;

import 'package:hive_ce_flutter/hive_flutter.dart' show Box, Hive;
import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:tts_mod_vault/src/assets/asset_urls.dart' show EntryUrls;
import 'package:tts_mod_vault/src/library/mod.dart' show InitialMod;

/// Keeps the asset URLs of entries between starts, so that a load only reads
/// definitions that are new or changed. Reading all takes most of the time.
///
/// Only loads use it. Everything else asks `LibraryUrls`. Nothing here is needed:
/// without the folder, or when the file is in use, a load reads all definitions.
class UrlCache {
  UrlCache({this.folder, this.patience = const Duration(seconds: 10)});

  /// The folder of earlier versions, in the user's documents. Without it,
  /// nothing is stored.
  final Future<String?> Function()? folder;

  /// How long a load waits for a folder that doesn't answer.
  final Duration patience;

  /// Not ModUrls, ModUrlsV2 or ModUrlsV3. Those belong to earlier versions, and
  /// the first two are in the same folder.
  static const boxName = 'ModUrlsV4';

  /// Another number reads all definitions again. Change it together with the
  /// rules for finding URLs, or the format of [EntryUrls].
  static const _rules = 1;

  static String _keyOf(String entryKey) => '$_rules|$entryKey';

  Future<Box<String>?>? _opening;

  /// Why it isn't open. Null when there's no folder for it.
  Object? _failure;

  /// Until [clear] worked, what is stored doesn't count.
  bool _mustClear = false;

  /// Opens the file, if it isn't open yet. Call this at the start of a load.
  /// Never fails. After a failure, the next call tries again.
  Future<void> open() async {
    final opening = _opening ??= _open();
    if (await opening == null && identical(_opening, opening)) _opening = null;
  }

  /// Null when it isn't open. One that is only slow can still be of use later.
  Future<Box<String>?> _box() async =>
      _opening?.timeout(patience, onTimeout: () {
        _failure = TimeoutException(null, patience);
        return null;
      });

  Future<Box<String>?> _open() async {
    _failure = null;
    try {
      final path = await folder?.call();
      if (path == null) return null;
      try {
        return await Hive.openBox<String>(boxName, path: path);
      } on FileSystemException {
        rethrow;
      } catch (error) {
        debugPrint('UrlCache - starting again, damaged: $error');
        await Hive.deleteBoxFromDisk(boxName, path: path);
        return await Hive.openBox<String>(boxName, path: path);
      }
    } catch (error) {
      debugPrint('UrlCache - not opened: $error');
      _failure = error;
      return null;
    }
  }

  /// The URLs of those [entries] whose file is still the same, by entry key.
  Future<Map<String, EntryUrls>> unchanged(Iterable<InitialMod> entries) async {
    if (_mustClear) {
      try {
        await clear();
      } catch (error) {
        debugPrint('UrlCache - still not cleared: $error');
      }
      return {};
    }
    final box = await _box();
    if (box == null) return {};
    final found = <String, EntryUrls>{};
    for (final entry in entries) {
      final text = box.get(_keyOf(entry.entryKey));
      if (text == null) continue;
      final urls = EntryUrls(text);
      if (urls.revision == entry.revision) found[entry.entryKey] = urls;
    }
    return found;
  }

  /// Stores the URLs of definitions as they were read. Never fails, because the
  /// next load can read them again.
  Future<void> store(Map<String, EntryUrls> urls) => _change((box) => box.putAll({
        for (final MapEntry(:key, :value) in urls.entries)
          _keyOf(key): value.text,
      }));

  /// Removes all entries but these. Only call this after a complete load.
  Future<void> keepOnly(Iterable<String> entryKeys) => _change((box) {
        final keep = entryKeys.map(_keyOf).toSet();
        return box.deleteAll(
            [for (final key in box.keys) if (!keep.contains(key)) key]);
      });

  Future<void> _change(Future<void> Function(Box<String>) change) async {
    try {
      final box = await _box();
      if (box != null) await change(box);
    } catch (error) {
      debugPrint('UrlCache - not saved: $error');
    }
  }

  /// Unlike the others, this fails when the URLs couldn't be removed. Loads then
  /// don't use them, and try again to remove them.
  Future<void> clear() async {
    _mustClear = true;
    unawaited(open());
    final box = await _box();
    if (box != null) {
      await box.clear().timeout(patience);
    } else if (_failure case final failure?) {
      throw failure;
    }
    _mustClear = false;
  }
}
