import 'dart:io' show FileSystemException;

import 'package:hive_ce_flutter/hive_flutter.dart' show Box, Hive;
import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:tts_mod_vault/src/assets/asset_urls.dart' show EntryUrls;
import 'package:tts_mod_vault/src/library/mod.dart' show InitialMod;

/// Keeps the asset URLs of entries between starts, so that a load only reads
/// definitions that are new or changed. Reading all takes most of the time.
///
/// Only loads use it. Everything else asks `LibraryUrls`. Nothing here is needed:
/// when the file is in use, a load reads all definitions.
class UrlCache {
  /// Not ModUrls, ModUrlsV2 or ModUrlsV3. Those belong to earlier versions, which
  /// use the same folder.
  static const boxName = 'ModUrlsV4';

  /// Another number reads all definitions again. Change it together with the
  /// rules for finding URLs, or the format of [EntryUrls].
  static const _rules = 1;

  static String _keyOf(String entryKey) => '$_rules|$entryKey';

  Future<Box<String>?>? _opening;

  /// Why it isn't open.
  Object? _failure;

  /// Until [clear] worked, what is stored doesn't count.
  bool _mustClear = false;

  /// Opens the file, if it isn't open yet. Call this at the start of a load.
  /// Never fails. After a failure, the next call tries again.
  Future<void> open() async {
    final opening = _opening ??= _open();
    if (await opening == null && identical(_opening, opening)) _opening = null;
  }

  Future<Box<String>?> _open() async {
    try {
      try {
        return await Hive.openBox<String>(boxName);
      } on FileSystemException {
        rethrow;
      } catch (error) {
        debugPrint('UrlCache - starting again, damaged: $error');
        await Hive.deleteBoxFromDisk(boxName);
        return await Hive.openBox<String>(boxName);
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
    final box = await _opening;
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
      final box = await _opening;
      if (box != null) await change(box);
    } catch (error) {
      debugPrint('UrlCache - not saved: $error');
    }
  }

  /// Unlike the others, this fails when the URLs couldn't be removed. Loads then
  /// don't use them, and try again to remove them.
  Future<void> clear() async {
    _mustClear = true;
    final opening = _opening ??= _open();
    final box = await opening;
    if (box == null) {
      if (identical(_opening, opening)) _opening = null;
      throw _failure!;
    }
    await box.clear();
    _mustClear = false;
  }
}
