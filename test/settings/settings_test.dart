import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/settings/directories/directories_state.dart';
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show selectedModTypeProvider, modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;
import 'package:tts_mod_vault/src/settings/settings_state.dart';

void main() {
  late ProviderContainer container;
  late Directory root;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('vault-settings-');
    Hive.init(root.path);
    container = ProviderContainer();
    addTearDown(() async {
      container.dispose();
      await Hive.close();
      await root.delete(recursive: true);
    });
    await container.read(storageProvider).initializeStorage();
    await container.read(backupCacheProvider).initialize();
    await Directory(p.join(root.path, 'Mods', 'Workshop'))
        .create(recursive: true);
    for (final folder in ['Hidden', 'Saved Objects']) {
      final file = await File(p.join(root.path, 'Saves', folder, 'Game.json'))
          .create(recursive: true);
      await file.writeAsString('{"SaveName":"Game","EpochTime":1700000000}');
    }
    final dirs = container.read(directoriesProvider.notifier);
    await dirs.isModsDirectoryValid(root.path);
    await dirs.isSavesDirectoryValid(root.path);
    await container.read(modsProvider.future);
    await container.read(modsProvider.notifier).loadModsData();
  });

  test('invalid Saves path leaves Mods and settings unchanged', () async {
    final old = container.read(directoriesProvider);
    final mods = await Directory(p.join(root.path, 'new', 'Mods'))
        .create(recursive: true);
    await expectLater(
        container.read(settingsProvider.notifier).saveSettings(
              SettingsState.fromJson({'showSavedObjects': true}),
              directories: DirectoriesState.fromDirs(
                  mods.path, p.join(root.path, 'missing'), ''),
            ),
        throwsFormatException);
    expect(container.read(directoriesProvider), same(old));
    expect(container.read(settingsProvider).showSavedObjects, isFalse);
    expect(container.read(storageProvider).getSettings(), isNull);
    expect(container.read(storageProvider).getModsDir(), isNull);
  });

  test('custom Saves persists and reloads, visual change skips reload',
      () async {
    final old = container.read(directoriesProvider);
    final custom = await Directory(p.join(root.path, 'custom')).create();
    final settings = container.read(settingsProvider.notifier);
    await settings.saveSettings(
        SettingsState.fromJson({'allowCustomSavesFolder': true}),
        directories: DirectoriesState.fromDirs(old.modsDir, custom.path, ''));
    expect(container.read(storageProvider).getSavesDir(), custom.path);
    expect(container.read(directoriesProvider).savesDir, custom.path);
    final loaded = container.read(modsProvider);
    expect(loaded.requireValue.saves, isEmpty);
    await settings.saveSettings(SettingsState.fromJson({
      'allowCustomSavesFolder': true,
      'showTitleOnCards': !container.read(settingsProvider).showTitleOnCards,
    }));
    expect(container.read(modsProvider), same(loaded));
  });

  test('the green tick is off by default and for older settings', () {
    expect(SettingsState.defaultState().showCompleteTick, isFalse);
    final older = SettingsState.defaultState().toJson()
      ..remove('showCompleteTick');
    expect(SettingsState.fromJson(older).showCompleteTick, isFalse);
    final on = SettingsState.fromJson({...older, 'showCompleteTick': true});
    expect(SettingsState.fromJson(on.toJson()).showCompleteTick, isTrue);
  });

  test('stored and compared names stay the same whatever their text', () {
    for (final (key, names) in [
      (
        'defaultSortOption',
        ['A-Z', 'Newest', 'Recently updated', 'Missing assets']
      ),
      (
        'defaultBackupSortOption',
        ['A-Z', 'Z-A', 'Largest', 'Smallest', 'Newest', 'Oldest']
      ),
    ]) {
      expect([
        for (final name in names) SettingsState.fromJson({key: name}).toJson()[key],
      ], names);
    }
    expect([for (final type in AssetTypeEnum.values) type.folderName],
        ['Assetbundles', 'Audio', 'Images', 'Models', 'PDF']);
  });

  test('a folder with Mods at the end of its name is searched first', () async {
    final root = await Directory.systemTemp.createTemp('vault-folders-');
    addTearDown(() => root.delete(recursive: true));
    final dirs = container.read(directoriesProvider.notifier);
    Future<String> make(String path) async =>
        (await Directory(p.join(root.path, path)).create(recursive: true)).path;
    final inside = await make(p.join('My TTS Mods', 'Mods'));
    final custom = await make('TTS_Mods');
    final usual = await make('Mods');
    final none = await make('Empty');
    expect(await dirs.resolveModsDirectory(p.dirname(inside)), inside);
    expect(await dirs.resolveModsDirectory(inside), inside);
    // Earlier versions took this, so it still has to work.
    expect(await dirs.resolveModsDirectory(custom), custom);
    expect(await dirs.resolveModsDirectory(root.path), usual);
    expect(await dirs.resolveModsDirectory(none), isNull);
  });

  test('malformed preferences survive startup and failed writes stay private',
      () async {
    final box = Hive.box<String>('AppData');
    await box.put('TTSModVaultSettings', '{');
    final settings = container.read(settingsProvider.notifier);
    await settings.initializeSettings();
    expect(box.get('TTSModVaultSettings'), '{');
    await box.close();
    await expectLater(
        settings
            .saveSettings(SettingsState.fromJson({'showSavedObjects': true})),
        throwsA(anything));
    expect(container.read(settingsProvider).showSavedObjects, isFalse);
  });

  test('Save and Reset immediately refresh visibility and selection', () async {
    final settings = container.read(settingsProvider.notifier);
    expect(container.read(modsProvider).requireValue.saves, hasLength(1));
    await settings.saveSettings(SettingsState.fromJson({
      'ignoredSubfolders': ['Hidden'],
      'showSavedObjects': true,
    }));
    expect(container.read(modsProvider).requireValue.saves, isEmpty);
    expect(
        container.read(modsProvider).requireValue.savedObjects, hasLength(1));
    container.read(selectedModTypeProvider.notifier).state =
        ModTypeEnum.savedObject;
    await settings.resetToDefaultSettings();
    expect(container.read(selectedModTypeProvider), ModTypeEnum.mod);
    expect(container.read(modsProvider).requireValue.savedObjects, isEmpty);
    expect(container.read(modsProvider).requireValue.saves, hasLength(1));
  });
}
