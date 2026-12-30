import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_name.dart'
    show getFileNameFromURL;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider;
import 'package:tts_mod_vault/src/library/library.dart' show ModsStateNotifier;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;
import 'package:tts_mod_vault/src/logging/log_entry.dart' show LogEntry;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/settings/settings_state.dart'
    show SettingsState;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

/// A made-up game folder that goes away after the test.
class LibraryFixture {
  LibraryFixture._(this.root, this.container);

  final Directory root;
  final ProviderContainer container;

  static Future<LibraryFixture> create(
      {ModsStateNotifier Function() library = ModsStateNotifier.new}) async {
    final root = await Directory.systemTemp.createTemp('vault-library-');
    final container = ProviderContainer(
        overrides: [modsProvider.overrideWith(library)]);
    addTearDown(() async {
      container.dispose();
      await Hive.close();
      await root.delete(recursive: true);
    });
    for (final folder in ['Mods/Workshop', 'Mods/Images', 'Saves']) {
      await Directory(p.join(root.path, folder)).create(recursive: true);
    }
    Hive.init(p.join(root.path, 'Hive'));
    await container.read(storageProvider).initializeStorage();
    await container.read(backupCacheProvider).initialize();
    final dirs = container.read(directoriesProvider.notifier);
    await dirs.isModsDirectoryValid(p.join(root.path, 'Mods'));
    await dirs.isSavesDirectoryValid(p.join(root.path, 'Saves'));
    await container.read(modsProvider.future);
    return LibraryFixture._(root, container);
  }

  ModsStateNotifier get library => container.read(modsProvider.notifier);
  List<LogEntry> get log => container.read(logProvider).entries;

  File file(String path) => File(p.join(root.path, path));

  /// A definition with these images, such as `Saves/Game.json`.
  Future<File> entry(String path, List<String> urls,
      {String name = 'Game'}) async {
    final json = file(path);
    await json.parent.create(recursive: true);
    return json.writeAsString(jsonEncode({
      'SaveName': name,
      'EpochTime': 1700000000,
      'ObjectStates': [
        for (final url in urls) {'FaceURL': url}
      ],
    }));
  }

  /// The file of an image.
  File image(String url, [String extension = '.png']) =>
      file(p.join('Mods', 'Images', '${getFileNameFromURL(url)}$extension'));

  Future<File> addImage(String url, [String? content]) =>
      image(url).writeAsString(content ?? url);

  Future<void> set(Map<String, dynamic> settings) =>
      container.read(settingsProvider.notifier).saveSettings(
          SettingsState.fromJson({
        ...container.read(settingsProvider).toJson(),
        ...settings,
      }));

  /// The entries by their JSON file name.
  Future<Map<String, Mod>> load() async {
    await library.loadModsData();
    return {for (final mod in library.getAllMods()) mod.jsonFileName: mod};
  }
}
