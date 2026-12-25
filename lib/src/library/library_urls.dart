import 'package:tts_mod_vault/src/assets/asset_urls.dart' show EntryUrls;

/// The asset URLs of all loaded entries, by entry key.
///
/// Cleanup and deletion rely on them to know which files are in use. They are
/// kept apart from the entries, because an entry is replaced as a whole by
/// actions that may have started before its URLs changed.
///
/// An entry whose URLs aren't known is absent. That isn't the same as an entry
/// without URLs, and nothing may be deleted on that basis.
class LibraryUrls {
  final _byEntry = <String, EntryUrls>{};

  /// When each entry was last changed other than by a load.
  final _changes = <String, int>{};
  int _time = 0;

  /// How many changes to the definition of an entry are running.
  final _edits = <String, int>{};

  /// Pass this to [replaceAll]. Get it before reading any definition.
  int get time => _time;

  /// Takes the result of a complete load that began at [since].
  ///
  /// Entries that changed since then stay as they are, also if they are unknown
  /// now. The load may have read their definitions before that.
  void replaceAll(Map<String, EntryUrls> urls, {required int since}) {
    bool isNewer(String key) =>
        _edits.containsKey(key) || (_changes[key] ?? 0) > since;
    _byEntry.removeWhere((key, _) => !isNewer(key));
    for (final MapEntry(:key, :value) in urls.entries) {
      if (!isNewer(key)) _byEntry[key] = value;
    }
  }

  EntryUrls? operator [](String entryKey) => _byEntry[entryKey];

  /// A copy, so that a worker can get it.
  Map<String, EntryUrls> get all => {..._byEntry};

  void setScanned(String entryKey, EntryUrls urls) {
    _changes[entryKey] = ++_time;
    if (!_edits.containsKey(entryKey)) _byEntry[entryKey] = urls;
  }

  /// After a change by the Vault itself. The revision of the file isn't known.
  void setEdited(String entryKey, Map<String, String> urls) =>
      setScanned(entryKey, EntryUrls.of('', urls));

  /// Call this before the Vault changes the URLs in a definition, and [endEdit]
  /// in any case after it. The URLs are unknown until then, also for a load that
  /// ends meanwhile. Otherwise files that were renamed to match the new URLs
  /// would look unused.
  void beginEdit(String entryKey) {
    remove(entryKey);
    _edits[entryKey] = (_edits[entryKey] ?? 0) + 1;
  }

  /// Without [urls], after an error, the entry stays unknown until a load that
  /// begins later.
  void endEdit(String entryKey, Map<String, String>? urls) {
    final others = _edits[entryKey]! - 1;
    others == 0 ? _edits.remove(entryKey) : _edits[entryKey] = others;
    urls == null ? remove(entryKey) : setEdited(entryKey, urls);
  }

  void remove(String entryKey) {
    _changes[entryKey] = ++_time;
    _byEntry.remove(entryKey);
  }
}
