import 'dart:isolate' show Isolate;

import 'package:tts_mod_vault/src/assets/asset_name.dart' show assetUrlKey;
import 'package:tts_mod_vault/src/assets/asset_urls.dart' show EntryUrls;

/// Which entries use some asset files, by the key of the file. A bulk action
/// keeps it, because going through all URLs for each entry takes hours in a large
/// library.
class AssetUsers {
  AssetUsers._(this._users);

  /// For when not all entries can be read. Then any file can be in use.
  AssetUsers.unknown() : _users = null;

  /// Looks for [files] in the URLs of all entries, by entry key.
  static Future<AssetUsers> find(
          Map<String, EntryUrls> urls, Set<String> files) async =>
      AssetUsers._(files.isEmpty ? {} : await _find(urls, files));

  final Map<String, Set<String>>? _users;

  /// The ones among [files] that entries other than [entryKey] use, or null if
  /// unknown.
  Set<String>? usedByOthers(String entryKey, Set<String> files) {
    final users = _users;
    if (users == null) return null;
    return {
      for (final file in files)
        if (users[file]?.any((entry) => entry != entryKey) ?? true) file,
    };
  }

  /// After the URLs of an entry changed.
  void update(String entryKey, Iterable<String> urls) {
    final users = _users;
    if (users == null) return;
    for (final entries in users.values) {
      entries.remove(entryKey);
    }
    for (final url in urls) {
      users[assetUrlKey(url)]?.add(entryKey);
    }
  }
}

// On its own, so that the closure carries nothing else along.
Future<Map<String, Set<String>>> _find(
        Map<String, EntryUrls> urls, Set<String> files) =>
    Isolate.run(() {
      final users = {for (final file in files) file: <String>{}};
      for (final MapEntry(key: entryKey, value: urls) in urls.entries) {
        for (final url in urls.toMap().keys) {
          users[assetUrlKey(url)]?.add(entryKey);
        }
      }
      return users;
    });
