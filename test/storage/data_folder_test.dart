import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart'
    show MissingPlatformDirectoryException;
// ignore: depend_on_referenced_packages
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart'
    show PathProviderPlatform;
import 'package:tts_mod_vault/src/library/mod.dart' show AudioAssetVisibility;
import 'package:tts_mod_vault/src/storage/storage.dart';
import 'package:tts_mod_vault/src/storage/usual_data_folder.dart';

class _Paths extends PathProviderPlatform {
  _Paths(this.documents);

  final String? documents;

  @override
  Future<String?> getApplicationDocumentsPath() async => documents;
}

void main() {
  late Directory root;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('vault-data-');
    addTearDown(() async {
      await Hive.close();
      await root.delete(recursive: true);
    });
  });

  test('uses what 2.1 left in the same folder, and keeps it for 2.1', () async {
    Hive.init(root.path);
    const settings = '{"concurrentDownloads":7}';
    const urls = {'https://example.org/a': 'URL'};
    await (await Hive.openBox<String>('AppData'))
        .putAll({'ModsDir': '/m', 'TTSModVaultSettings': settings});
    await (await Hive.openBox<String>('ModMetadata'))
        .put('Game_ShowAudioAssets', 'alwaysHide');
    await (await Hive.openBox<int>('BackupCache')).put('a|1|2', 3);
    await (await Hive.openBox<dynamic>('ModUrls')).put('Game', urls);
    await Hive.close();

    final storage = Storage();
    await storage.initializeStorage();
    expect(storage.getModsDir(), '/m');
    expect(storage.getSettings(), {'concurrentDownloads': 7});
    expect(storage.getAllModAudioPreferences(),
        {'Game': AudioAssetVisibility.alwaysHide});
    await Hive.close();

    final app = await Hive.openBox<String>('AppData');
    expect((app.get('ModsDir'), app.get('TTSModVaultSettings')),
        ('/m', settings));
    expect((await Hive.openBox<String>('ModMetadata')).toMap(),
        {'Game_ShowAudioAssets': 'alwaysHide'});
    expect((await Hive.openBox<int>('BackupCache')).toMap(), {'a|1|2': 3});
    expect((await Hive.openBox<dynamic>('ModUrls')).get('Game'), urls);
  });

  test('the folder is in the documents', () async {
    final before = PathProviderPlatform.instance;
    addTearDown(() => PathProviderPlatform.instance = before);
    PathProviderPlatform.instance = _Paths(root.path);
    expect(await usualDataFolder(), p.join(root.path, 'TTS Mod Vault'));
    PathProviderPlatform.instance = _Paths(null);
    final unknown = usualDataFolder();
    if (Platform.isWindows) {
      await expectLater(
          unknown, throwsA(isA<MissingPlatformDirectoryException>()));
    } else {
      expect(await unknown,
          p.join(Platform.environment['HOME']!, 'Documents', 'TTS Mod Vault'));
    }
  });

  test('a missing drive is not the same as no documents', () async {
    final home = p.join(root.path, 'home');
    final documents = p.join(home, 'Documents');
    await Directory(home).create();
    await checkDocuments(home, home);
    await checkDocuments(documents, home);
    // An invalid setting on Linux gives this. The working folder is in the home.
    await checkDocuments('no such folder', p.dirname(p.current));
    await expectLater(checkDocuments(p.join(root.path, 'drive'), home),
        throwsA(isA<FileSystemException>()));
  });

  test('a link to a missing drive is not the same as no documents', () async {
    final home = p.join(root.path, 'home');
    final documents = p.join(home, 'Documents');
    await Directory(home).create();
    final elsewhere = p.join(root.path, 'drive', 'Documents');
    await Link(documents).create(elsewhere);
    for (final path in [documents, p.join(documents, 'Mine')]) {
      await expectLater(
          checkDocuments(path, home), throwsA(isA<FileSystemException>()));
    }
    await Directory(elsewhere).create(recursive: true);
    await checkDocuments(documents, home);
  }, skip: Platform.isWindows ? 'Links need extra rights' : false);
}
