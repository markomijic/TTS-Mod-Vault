import 'dart:collection' show UnmodifiableMapView;
import 'dart:convert' show json, jsonDecode;
import 'dart:io';

import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:hive_ce_flutter/hive_flutter.dart' show Box, Hive, HiveError;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/settings/directories/directories_state.dart'
    show DirectoriesState;
import 'package:tts_mod_vault/src/library/mod.dart'
    show
        AudioAssetVisibility,
        ModTypeEnum,
        libraryEntryKey;
import 'package:tts_mod_vault/src/settings/settings_state.dart'
    show SettingsState;

/// The outcome of a URL check. The revision is that of the checked file, if it
/// was known.
typedef InvalidUrlResult = ({
  int lastModifiedTimestamp,
  List<String> invalidUrls,
  String? revision,
});

class Storage {
  bool _initialized = false;
  late Box<String> _metadataBox;
  late Box<String> _appDataBox;

  /// Only kept until the app closes, because a file can be uploaded again under
  /// the same URL.
  final _urlChecks = <String, InvalidUrlResult>{};

  // Boxes
  // Rebuild derived data without pruning boxes used by earlier releases.
  /// Earlier versions keep asset URLs here: releases up to 2.1 in the first, and
  /// 2.2 development versions in the second. They stay for those who go back to
  /// one, until the Vault cache is cleared. Those versions can make them again.
  static const List<String> _previousUrlsBoxes = ['ModUrls', 'ModUrlsV2'];
  /// Only has data of earlier versions.
  static const String metadataBox = 'ModMetadataV2';
  static const String appDataBox = 'AppData';

  // Keys
  static const String _revisionSuffix = '_Revision';
  static const String showAudioAssetsSuffix = '_ShowAudioAssets';
  static const String _audioMigrationKey = 'AudioPreferencesMigratedV1';
  static const String _entryMigrationKey = 'AudioPreferencesBoundV2';
  static const String _earlierUrlChecksSuffix = '_InvalidUrls';
  static const String modsDirKey = 'ModsDir';
  static const String savesDirKey = 'SavesDir';
  static const String backupsDirKey = 'BackupsDir';
  static const String settingsKey = 'TTSModVaultSettings';
  static const String logPanelKey = 'LogPanel';
  static const String assetViewShareKey = 'AssetViewShare';
  static const String viewSizesKey = 'ViewSizes';

  Future<void> initializeStorage() async {
    debugPrint("initializeStorage");

    if (!_initialized) {
      _metadataBox = await Hive.openBox<String>(metadataBox);
      _appDataBox = await Hive.openBox<String>(appDataBox);
      await _migrateAudioPreferences();
      await _deleteEarlierUrlChecks();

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

  // LOG PANEL
  Future<void> saveLogPanel(({bool isOpen, double height}) panel) async {
    if (!_initialized) return;
    await _appDataBox.put(logPanelKey,
        json.encode({'isOpen': panel.isOpen, 'height': panel.height}));
  }

  /// Null when nothing usable is stored.
  ({bool isOpen, double height})? getLogPanel() {
    if (!_initialized) return null;
    try {
      if (jsonDecode(_appDataBox.get(logPanelKey) ?? '')
          case {'isOpen': final bool isOpen, 'height': final num height}) {
        return (isOpen: isOpen, height: height.toDouble());
      }
    } on FormatException {
      // Nothing was saved yet.
    } on HiveError catch (error) {
      // The log reads this too, and may not stop the action that writes to it.
      debugPrint('Failed to read the log panel: $error');
    }
    return null;
  }

  // ASSET VIEW
  Future<void> saveAssetViewShare(double share) async {
    if (!_initialized) return;
    await _appDataBox.put(assetViewShareKey, '$share');
  }

  /// Null when no number is stored.
  double? getAssetViewShare() {
    if (!_initialized) return null;
    return double.tryParse(_appDataBox.get(assetViewShareKey) ?? '');
  }

  // VIEW SIZES
  Future<void> saveViewSizes(({String grid, String list}) sizes) async {
    if (!_initialized) return;
    await _appDataBox.put(
        viewSizesKey, json.encode({'grid': sizes.grid, 'list': sizes.list}));
  }

  /// Null when nothing usable is stored.
  ({String grid, String list})? getViewSizes() {
    if (!_initialized) return null;
    try {
      if (jsonDecode(_appDataBox.get(viewSizesKey) ?? '')
          case {'grid': final String grid, 'list': final String list}) {
        return (grid: grid, list: list);
      }
    } on FormatException {
      // Nothing was saved yet.
    }
    return null;
  }

  // MODS DIR
  Future<void> saveModsDir(String value) async {
    await _appDataBox.put(modsDirKey, value);
  }

  String? getModsDir() {
    return _appDataBox.get(modsDirKey);
  }

  // SAVES DIR
  Future<void> saveSavesDir(String value) async {
    await _appDataBox.put(savesDirKey, value);
  }

  String? getSavesDir() {
    return _appDataBox.get(savesDirKey);
  }

  // BACKUPS DIR
  Future<void> saveBackupsDir(String value) async {
    await _appDataBox.put(backupsDirKey, value);
  }

  String? getBackupsDir() {
    return _appDataBox.get(backupsDirKey);
  }

  // MOD DATA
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

  /// Earlier versions stored the results of URL checks. Nothing reads them, so
  /// if they can't be deleted, the next start tries again.
  Future<void> _deleteEarlierUrlChecks() async {
    try {
      await _metadataBox.deleteAll([
        for (final key in _metadataBox.keys.whereType<String>())
          if (key.endsWith(_earlierUrlChecksSuffix)) key,
      ]);
    } catch (error) {
      debugPrint('Failed to delete earlier URL checks: $error');
    }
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

  // URL CHECKS
  void saveModInvalidUrls(
    String modName,
    int lastModifiedTimestamp,
    List<String> invalidUrls, {
    String revision = '',
  }) {
    _urlChecks[modName] = (
      lastModifiedTimestamp: lastModifiedTimestamp,
      invalidUrls: invalidUrls,
      revision: revision.isEmpty ? null : revision,
    );
  }

  void deleteModInvalidUrls(String modName) => _urlChecks.remove(modName);

  Map<String, InvalidUrlResult> getAllModInvalidUrlResults() =>
      UnmodifiableMapView(_urlChecks);

  Future<void> deleteMod(String modName) async {
    deleteModInvalidUrls(modName);
    await Future.wait([
      _metadataBox.delete('$modName$_revisionSuffix'),
      _metadataBox.delete('$modName$showAudioAssetsSuffix'),
      _appDataBox.delete('$modName$showAudioAssetsSuffix'),
    ]);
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
    _urlChecks.clear();
    await _metadataBox.clear();
    for (final box in _previousUrlsBoxes) {
      await Hive.deleteBoxFromDisk(box);
    }
  }

  Future<void> pruneOrphanedModData(Set<String> validEntryKeys) async {
    _urlChecks.removeWhere((key, _) => !validEntryKeys.contains(key));
    // Extract base entryKey from suffixed keys
    final metaKeysToDelete = <String>[];
    for (final key in _metadataBox.keys) {
      final k = key as String;
      String baseName;
      if (k.endsWith(_revisionSuffix)) {
        baseName = k.substring(0, k.length - _revisionSuffix.length);
      } else if (k.endsWith(showAudioAssetsSuffix)) {
        baseName = k.substring(0, k.length - showAudioAssetsSuffix.length);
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
