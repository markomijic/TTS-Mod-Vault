import 'dart:convert' show json, jsonDecode;
import 'dart:io';

import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:hive_ce_flutter/hive_flutter.dart' show Box, Hive;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/state/directories/directories_state.dart'
    show DirectoriesState;
import 'package:tts_mod_vault/src/state/mods/mod_model.dart'
    show
        AudioAssetVisibility,
        InitialMod,
        ModStorageUpdate,
        ModTypeEnum,
        libraryEntryKey;
import 'package:tts_mod_vault/src/state/settings/settings_state.dart'
    show SettingsState;

class Storage {
  bool _initialized = false;
  late Box<dynamic> _urlsBox;
  late Box<String> _metadataBox;
  late Box<String> _appDataBox;

  // Boxes
  // Rebuild derived data without pruning boxes used by earlier releases.
  static const String urlsBox = 'ModUrlsV2';
  static const String metadataBox = 'ModMetadataV2';
  static const String appDataBox = 'AppData';

  // Keys
  static const String _revisionSuffix = '_Revision';
  static const String showAudioAssetsSuffix = '_ShowAudioAssets';
  static const String _audioMigrationKey = 'AudioPreferencesMigratedV1';
  static const String _entryMigrationKey = 'AudioPreferencesBoundV2';
  static const String invalidUrlsSuffix = '_InvalidUrls';
  static const String modsDirKey = 'ModsDir';
  static const String savesDirKey = 'SavesDir';
  static const String backupsDirKey = 'BackupsDir';
  static const String settingsKey = 'TTSModVaultSettings';

  Future<void> initializeStorage() async {
    debugPrint("initializeStorage");

    if (!_initialized) {
      _urlsBox = await Hive.openBox<dynamic>(urlsBox);
      _metadataBox = await Hive.openBox<String>(metadataBox);
      _appDataBox = await Hive.openBox<String>(appDataBox);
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
  Map<String, Map<String, String>> getFreshModUrls(
      Iterable<InitialMod> entries) {
    final hits = <String, Map<String, String>>{};
    for (final entry in entries) {
      final key = entry.entryKey;
      if (_metadataBox.get('$key$_revisionSuffix') != entry.revision) continue;
      final urls = getModUrls(key);
      if (urls != null) hits[key] = urls;
    }
    return hits;
  }

  Future<void> updateModUrls(
    String entryKey,
    Map<String, String> newUrls,
  ) async {
    await _urlsBox.put(entryKey, newUrls);
  }

  Map<String, String>? getModUrls(String entryKey) {
    final urls = _urlsBox.get(entryKey);
    if (urls == null) return null;
    return Map<String, String>.from(urls);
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
    await _urlsBox.putAll(allModData);
  }

  Future<void> saveModCache(List<ModStorageUpdate> updates) async {
    if (updates.isEmpty) return;
    final revisions = <String, String>{};
    final staleChecks = <String>[];
    for (final update in updates) {
      final key = '${update.entryKey}$_revisionSuffix';
      revisions[key] = update.revision;
      final checkKey = '${update.entryKey}$invalidUrlsSuffix';
      if (_metadataBox.get(key) != update.revision &&
          _metadataBox.containsKey(checkKey)) {
        staleChecks.add(checkKey);
      }
    }
    if (staleChecks.isNotEmpty) await _metadataBox.deleteAll(staleChecks);
    // Do not publish a new revision if the corresponding URL write failed.
    await _urlsBox
        .putAll({for (final update in updates) update.entryKey: update.urls});
    await _metadataBox.putAll(revisions);
  }

  Map<String, Map<String, String>?> getModUrlsBulk(List<String> entryKeys) {
    final Map<String, Map<String, String>?> result = {};

    for (final entryKey in entryKeys) {
      final urls = _urlsBox.get(entryKey);
      if (urls == null) {
        result[entryKey] = null;
      } else {
        result[entryKey] = Map<String, String>.from(urls);
      }
    }

    return result;
  }

  /// Get all mod URLs at once (more efficient than individual getModUrls calls)
  Map<String, Map<String, String>?> getAllModUrls() {
    final allData = _urlsBox.toMap();
    final Map<String, Map<String, String>?> result = {};

    for (final entry in allData.entries) {
      if (entry.value != null) {
        result[entry.key.toString()] = Map<String, String>.from(entry.value);
      } else {
        result[entry.key.toString()] = null;
      }
    }

    return result;
  }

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
