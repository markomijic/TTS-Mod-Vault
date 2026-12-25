import 'dart:convert' show json, jsonDecode;
import 'dart:io';

import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:hive_ce_flutter/hive_flutter.dart' show Box, Hive;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_urls.dart' show CachedUrls;
import 'package:tts_mod_vault/src/settings/directories/directories_state.dart'
    show DirectoriesState;
import 'package:tts_mod_vault/src/library/mod.dart'
    show
        AudioAssetVisibility,
        InitialMod,
        ModStorageUpdate,
        ModTypeEnum,
        libraryEntryKey;
import 'package:tts_mod_vault/src/settings/settings_state.dart'
    show SettingsState;

class Storage {
  bool _initialized = false;
  late Box<String> _urlsBox;
  late Box<String> _metadataBox;
  late Box<String> _appDataBox;

  // Boxes
  // Rebuild derived data without pruning boxes used by earlier releases.
  static const String urlsBox = 'ModUrlsV3';
  static const String _previousUrlsBox = 'ModUrlsV2';
  static const String metadataBox = 'ModMetadataV2';
  static const String appDataBox = 'AppData';

  // Keys
  static const String _revisionSuffix = '_Revision';
  static const String showAudioAssetsSuffix = '_ShowAudioAssets';
  static const String _audioMigrationKey = 'AudioPreferencesMigratedV1';
  static const String _entryMigrationKey = 'AudioPreferencesBoundV2';
  // In AppData, so that clearing the cache doesn't bring the old one back.
  static const String _urlsConvertedKey = 'ModUrlsConvertedV3';
  static const String invalidUrlsSuffix = '_InvalidUrls';
  static const String modsDirKey = 'ModsDir';
  static const String savesDirKey = 'SavesDir';
  static const String backupsDirKey = 'BackupsDir';
  static const String settingsKey = 'TTSModVaultSettings';

  Future<void> initializeStorage() async {
    debugPrint("initializeStorage");

    if (!_initialized) {
      _metadataBox = await Hive.openBox<String>(metadataBox);
      _appDataBox = await Hive.openBox<String>(appDataBox);
      _urlsBox = await Hive.openBox<String>(urlsBox);
      await _convertPreviousUrls();
      await _migrateAudioPreferences();

      _initialized = true;
    }
  }

  // SETTINGS
  Future<void> saveSettings(SettingsState state,
      {DirectoriesState? directories}) async {
    await _appDataBox.putAll({
      settingsKey: json.encode(state.toJson()),
      if (directories != null) ...{
        modsDirKey: directories.modsDir,
        savesDirKey: directories.savesDir,
        backupsDirKey: directories.backupsDir,
      },
    });
  }

  Map<String, dynamic>? getSettings() {
    final jsonStr = _appDataBox.get(settingsKey);

    if (jsonStr == null) return null;

    return jsonDecode(jsonStr);
  }

  Future<void> deleteSettings() async {
    await _appDataBox.delete(settingsKey);
  }

  // MODS DIR
  Future<void> saveModsDir(String value) async {
    await _appDataBox.put(modsDirKey, value);
  }

  String? getModsDir() {
    return _appDataBox.get(modsDirKey);
  }

  Future<void> deleteModsDir() async {
    await _appDataBox.delete(modsDirKey);
  }

  // SAVES DIR
  Future<void> saveSavesDir(String value) async {
    await _appDataBox.put(savesDirKey, value);
  }

  String? getSavesDir() {
    return _appDataBox.get(savesDirKey);
  }

  Future<void> deleteSavesDir() async {
    await _appDataBox.delete(savesDirKey);
  }

  // BACKUPS DIR
  Future<void> saveBackupsDir(String value) async {
    await _appDataBox.put(backupsDirKey, value);
  }

  String? getBackupsDir() {
    return _appDataBox.get(backupsDirKey);
  }

  Future<void> deleteBackupsDir() async {
    await _appDataBox.delete(backupsDirKey);
  }

  // MOD DATA
  /// Only pass cache hits to workers. The embedded TTS date alone cannot
  /// detect external edits or changes to undated files.
  Map<String, CachedUrls> getFreshModUrls(Iterable<InitialMod> entries) {
    final hits = <String, CachedUrls>{};
    for (final entry in entries) {
      final record = _urlsBox.get(entry.entryKey);
      if (record == null) continue;
      final urls = CachedUrls(record);
      if (urls.isFor(entry.revision)) hits[entry.entryKey] = urls;
    }
    return hits;
  }

  /// Convert the previous cache once, so that an update doesn't have to read
  /// the whole library again. Earlier releases keep their own box and revisions.
  /// Marked as done at the end, so that an interrupted conversion is repeated.
  Future<void> _convertPreviousUrls() async {
    if (_appDataBox.containsKey(_urlsConvertedKey)) return;
    if (!await Hive.boxExists(_previousUrlsBox)) return;

    try {
      final previous = await Hive.openBox<dynamic>(_previousUrlsBox);
      final records = <String, String>{};
      for (final key in previous.keys.whereType<String>()) {
        final revision = _metadataBox.get('$key$_revisionSuffix');
        final urls = previous.get(key);
        if (revision == null || urls is! Map || _urlsBox.containsKey(key)) {
          continue;
        }
        try {
          records[key] =
              CachedUrls.of(revision, Map<String, String>.from(urls)).text;
        } catch (error) {
          debugPrint('Skipping cached URLs for $key: $error');
        }
      }
      await _urlsBox.putAll(records);
      await previous.close();
      await _appDataBox.put(_urlsConvertedKey, '1');
    } catch (error) {
      // Only a cache. Missing entries are read from their files again.
      debugPrint('Could not convert cached URLs: $error');
    }
  }

  /// Keep the revision. If the file changed too, it no longer matches, and the
  /// next load reads the file.
  String _withKnownRevision(String entryKey, Map<String, String> urls) {
    final known = _urlsBox.get(entryKey);
    final revision = known == null ? '' : CachedUrls(known).revision;
    return CachedUrls.of(revision, urls).text;
  }

  Future<void> updateModUrls(
    String entryKey,
    Map<String, String> newUrls,
  ) async {
    await _urlsBox.put(entryKey, _withKnownRevision(entryKey, newUrls));
  }

  Map<String, String>? getModUrls(String entryKey) {
    final urls = _urlsBox.get(entryKey);
    return urls == null ? null : CachedUrls(urls).toMap();
  }

  // Audio choices belong to AppData. A filtered library scan can discard
  // all derived metadata for a hidden entry without resetting its override.
  Future<void> _migrateAudioPreferences() async {
    if (_appDataBox.containsKey(_audioMigrationKey)) return;

    final overrides = <String, String>{};
    final legacy = await Hive.openBox<String>('ModMetadata');
    for (final key in legacy.keys.whereType<String>()) {
      if (!key.endsWith(showAudioAssetsSuffix) ||
          _appDataBox.containsKey(key)) {
        continue;
      }
      final value = legacy.get(key);
      if (value == 'alwaysShow' || value == 'alwaysHide') {
        overrides[key] = value!;
      }
    }
    // Keep legacy data for rollback. Mark completion only
    // after copying so an interrupted migration can safely retry.
    if (overrides.isNotEmpty) await _appDataBox.putAll(overrides);
    await _appDataBox.put(_audioMigrationKey, '1');
  }

  /// Older releases keyed audio preferences by stem. Resolve these once,
  /// including hidden folders so a filtered scan cannot invent a unique match.
  /// Keep ambiguous originals for recovery without assigning them later.
  Future<void> bindLegacyAudioPreferences(DirectoriesState dirs) async {
    if (_appDataBox.containsKey(_entryMigrationKey)) return;
    final pending = getAllModAudioPreferences()
      ..removeWhere((key, _) => key.startsWith('v2/'));
    if (pending.isEmpty) return;
    final matches = <String, String?>{};
    try {
      for (final root in [dirs.workshopDir, dirs.savesDir]) {
        if (!p.isAbsolute(root)) return;
        await for (final file
            in Directory(root).list(recursive: true, followLinks: false)) {
          if (file is! File ||
              p.extension(file.path).toLowerCase() != '.json') {
            continue;
          }
          final stem = p.basenameWithoutExtension(file.path);
          if (!pending.containsKey(stem)) continue;
          final kind = root == dirs.workshopDir
              ? ModTypeEnum.mod
              : p.isWithin(dirs.savedObjectsDir, file.path)
                  ? ModTypeEnum.savedObject
                  : ModTypeEnum.save;
          matches[stem] = matches.containsKey(stem)
              ? null
              : libraryEntryKey(kind, file.path);
        }
      }
    } on FileSystemException catch (error) {
      debugPrint('Deferring audio preference migration: $error');
      return;
    }

    final changes = <String, String>{};
    for (final entry in matches.entries) {
      if (entry.value == null) continue;
      final key = '${entry.value}$showAudioAssetsSuffix';
      if (!_appDataBox.containsKey(key)) {
        changes[key] = pending[entry.key]!.name;
      }
    }
    if (changes.isNotEmpty) await _appDataBox.putAll(changes);
    await _appDataBox.put(_entryMigrationKey, '1');
  }

  AudioAssetVisibility getModAudioPreference(String modName) =>
      switch (_appDataBox.get('$modName$showAudioAssetsSuffix')) {
        'alwaysShow' => AudioAssetVisibility.alwaysShow,
        'alwaysHide' => AudioAssetVisibility.alwaysHide,
        _ => AudioAssetVisibility.useGlobalSetting,
      };

  Future<void> setModAudioPreference(
    String modName,
    AudioAssetVisibility visibility,
  ) async {
    if (visibility == AudioAssetVisibility.useGlobalSetting) {
      // Clear the override - use global setting
      await _appDataBox.delete('$modName$showAudioAssetsSuffix');
    } else {
      // Store the override
      final value = switch (visibility) {
        AudioAssetVisibility.alwaysShow => 'alwaysShow',
        AudioAssetVisibility.alwaysHide => 'alwaysHide',
        AudioAssetVisibility.useGlobalSetting => throw StateError(
            'Should have been deleted',
          ),
      };
      await _appDataBox.put('$modName$showAudioAssetsSuffix', value);
    }
  }

  Future<void> saveModInvalidUrls(
    String modName,
    int lastModifiedTimestamp,
    List<String> invalidUrls,
  ) async {
    await _metadataBox.put(
      '$modName$invalidUrlsSuffix',
      json.encode({
        'lastModifiedTimestamp': lastModifiedTimestamp,
        'invalidUrls': invalidUrls,
      }),
    );
  }

  Map<String, ({int lastModifiedTimestamp, List<String> invalidUrls})>
      getAllModInvalidUrlResults() {
    final results =
        <String, ({int lastModifiedTimestamp, List<String> invalidUrls})>{};

    for (final entry in _metadataBox.toMap().entries) {
      final key = entry.key.toString();
      if (!key.endsWith(invalidUrlsSuffix)) continue;

      try {
        final decoded = jsonDecode(entry.value);
        if (decoded is! Map) continue;

        final timestamp = decoded['lastModifiedTimestamp'];
        final urls = decoded['invalidUrls'];
        if (timestamp is! int || urls is! List) continue;

        final modName = key.substring(0, key.length - invalidUrlsSuffix.length);
        results[modName] = (
          lastModifiedTimestamp: timestamp,
          invalidUrls: urls.map((url) => url.toString()).toList(),
        );
      } catch (e) {
        debugPrint('Failed to read cached invalid URLs for $key: $e');
      }
    }

    return results;
  }

  Future<void> deleteMod(String modName) async {
    await Future.wait([
      _metadataBox.delete('$modName$_revisionSuffix'),
      _metadataBox.delete('$modName$showAudioAssetsSuffix'),
      _appDataBox.delete('$modName$showAudioAssetsSuffix'),
      _metadataBox.delete('$modName$invalidUrlsSuffix'),
      _urlsBox.delete(modName),
    ]);
  }

  // Bulk operations for better performance with many mods
  Future<void> saveAllModUrlsData(
    Map<String, Map<String, String>> allModData,
  ) async {
    await _urlsBox.putAll({
      for (final entry in allModData.entries)
        entry.key: _withKnownRevision(entry.key, entry.value),
    });
  }

  Future<void> saveModCache(List<ModStorageUpdate> updates) async {
    if (updates.isEmpty) return;
    final staleChecks = [
      for (final update in updates)
        if (_isCheckStale(update)) '${update.entryKey}$invalidUrlsSuffix',
    ];
    if (staleChecks.isNotEmpty) await _metadataBox.deleteAll(staleChecks);
    await _urlsBox.putAll(
        {for (final update in updates) update.entryKey: update.urls.text});
  }

  /// Whether the URLs were checked for other contents of the file. An earlier
  /// release may have checked the current ones, which the cache doesn't show.
  bool _isCheckStale(ModStorageUpdate update) {
    final check = _metadataBox.get('${update.entryKey}$invalidUrlsSuffix');
    if (check == null) return false;
    int milliseconds(String revision) =>
        (int.tryParse(revision.split(':').first) ?? 0) ~/ 1000;
    final modified = milliseconds(update.revision);
    try {
      if (jsonDecode(check)['lastModifiedTimestamp'] != modified) return true;
    } catch (_) {
      return true;
    }
    // Different contents with the same time
    final known = _urlsBox.get(update.entryKey);
    if (known == null) return false;
    final urls = CachedUrls(known);
    return !urls.isFor(update.revision) &&
        milliseconds(urls.revision) == modified;
  }

  /// Cached URLs of many entries. Convert them with [CachedUrls.toMap] in a
  /// worker, because that takes a moment for a whole library.
  Map<String, CachedUrls?> getCachedUrlsBulk(Iterable<String> entryKeys) => {
        for (final key in entryKeys)
          key: switch (_urlsBox.get(key)) {
            final String record => CachedUrls(record),
            null => null,
          },
      };

  Map<String, CachedUrls> getAllCachedUrls() => {
        for (final key in _urlsBox.keys.cast<String>())
          key: CachedUrls(_urlsBox.get(key)!),
      };

  Map<String, AudioAssetVisibility> getAllModAudioPreferences() {
    final Map<String, AudioAssetVisibility> preferences = {};
    for (final key in _appDataBox.keys.whereType<String>()) {
      if (!key.endsWith(showAudioAssetsSuffix)) continue;
      final name = key.substring(0, key.length - showAudioAssetsSuffix.length);
      preferences[name] = getModAudioPreference(name);
    }

    return preferences;
  }

  Future<void> clearAllModData() async {
    await _urlsBox.clear();
    await _metadataBox.clear();
  }

  Future<void> pruneOrphanedModData(Set<String> validEntryKeys) async {
    // Prune _urlsBox
    final urlKeysToDelete = <dynamic>[];
    for (final key in _urlsBox.keys) {
      if (!validEntryKeys.contains(key as String)) {
        urlKeysToDelete.add(key);
      }
    }
    if (urlKeysToDelete.isNotEmpty) {
      await _urlsBox.deleteAll(urlKeysToDelete);
    }

    // Prune _metadataBox — extract base entryKey from suffixed keys
    final metaKeysToDelete = <String>[];
    for (final key in _metadataBox.keys) {
      final k = key as String;
      String baseName;
      if (k.endsWith(_revisionSuffix)) {
        baseName = k.substring(0, k.length - _revisionSuffix.length);
      } else if (k.endsWith(showAudioAssetsSuffix)) {
        baseName = k.substring(0, k.length - showAudioAssetsSuffix.length);
      } else if (k.endsWith(invalidUrlsSuffix)) {
        baseName = k.substring(0, k.length - invalidUrlsSuffix.length);
      } else {
        baseName = k;
      }
      if (!validEntryKeys.contains(baseName)) {
        metaKeysToDelete.add(k);
      }
    }
    if (metaKeysToDelete.isNotEmpty) {
      await _metadataBox.deleteAll(metaKeysToDelete);
    }
  }
}
