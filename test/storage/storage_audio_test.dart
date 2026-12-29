import 'dart:async' show Completer, TimeoutException;
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/storage/storage.dart';

void main() {
  late Directory root;

  Future<Storage> openStorage() async {
    Hive.init(root.path);
    final storage = Storage(earlierFolder: () async => root.path);
    await storage.initializeStorage();
    return storage;
  }

  setUp(() async {
    root = await Directory.systemTemp.createTemp('vault-storage-');
    addTearDown(() async {
      await Hive.close();
      await root.delete(recursive: true);
    });
  });

  test('clearing cached mod data retains existing audio choices on restart',
      () async {
    // Fixture from the original ModMetadata layout.
    Hive.init(root.path);
    final legacy = await Hive.openBox<String>('ModMetadata');
    await legacy.putAll({
      'Campaign_ShowAudioAssets': 'alwaysHide',
      'CampaignDateTimeStamp': '123',
      'Campaign': 'Campaign',
    });
    await Hive.close();

    final storage = await openStorage();
    storage.saveModInvalidUrls('Campaign', 123, ['https://example.org/a']);
    await storage.setModAudioPreference(
        'Music', AudioAssetVisibility.alwaysShow);
    await storage.clearAllModData();
    expect(storage.getAllModInvalidUrlResults(), isEmpty);
    await Hive.close();

    final reopened = await openStorage();
    expect(reopened.getAllModAudioPreferences(), {
      'Campaign': AudioAssetVisibility.alwaysHide,
      'Music': AudioAssetVisibility.alwaysShow,
    });
  });

  test('excluding a folder prunes its URL checks but keeps its override',
      () async {
    final storage = await openStorage();
    await storage.setModAudioPreference(
        'Hidden', AudioAssetVisibility.alwaysShow);
    storage.saveModInvalidUrls('Hidden', 1, []);
    storage.saveModInvalidUrls('Visible', 1, []);
    await storage.pruneOrphanedModData({'Visible'});
    expect(storage.getAllModInvalidUrlResults().keys, ['Visible']);
    await Hive.close();
    final reopened = await openStorage();
    expect(reopened.getModAudioPreference('Hidden'),
        AudioAssetVisibility.alwaysShow);
    await reopened.deleteMod('Hidden');
    expect(reopened.getAllModAudioPreferences(), isEmpty);
  });

  test('a reset to global is not resurrected from legacy metadata', () async {
    Hive.init(root.path);
    final legacy = await Hive.openBox<String>('ModMetadata');
    await legacy.put('Game_ShowAudioAssets', 'alwaysHide');
    await Hive.close();
    final storage = await openStorage();
    expect(
        storage.getModAudioPreference('Game'), AudioAssetVisibility.alwaysHide);
    await storage.setModAudioPreference(
        'Game', AudioAssetVisibility.useGlobalSetting);
    await Hive.close();
    final reopened = await openStorage();
    expect(reopened.getModAudioPreference('Game'),
        AudioAssetVisibility.useGlobalSetting);
    expect(reopened.getAllModAudioPreferences(), isEmpty);
  });

  test('retrying a partial migration preserves the newer choice', () async {
    Hive.init(root.path);
    final legacy = await Hive.openBox<String>('ModMetadata');
    final current = await Hive.openBox<String>('AppData');
    await legacy.putAll({
      'Game_ShowAudioAssets': 'alwaysHide',
      'Other_ShowAudioAssets': 'alwaysHide',
      'NotAnOverride_ShowAudioAssets': 'NotAnOverride_ShowAudioAssets',
    });
    await current.put('Game_ShowAudioAssets', 'alwaysShow');
    await Hive.close();
    final storage = await openStorage();
    expect(storage.getAllModAudioPreferences(), {
      'Game': AudioAssetVisibility.alwaysShow,
      'Other': AudioAssetVisibility.alwaysHide,
    });
  });

  test('cached URLs of earlier releases stay until the cache is cleared',
      () async {
    Hive.init(root.path);
    final urls = await Hive.openBox<dynamic>('ModUrlsV2');
    await urls.put('known', {'https://example.org/a': 'URL'});
    final metadata = await Hive.openBox<String>('ModMetadataV2');
    await metadata.put('known_Revision', '1:2:3');
    await Hive.close();

    final storage = await openStorage();
    await storage.pruneOrphanedModData({'known'});
    await Hive.close();
    final kept = await Hive.openBox<dynamic>('ModUrlsV2');
    expect(kept.get('known'), {'https://example.org/a': 'URL'});
    expect((await Hive.openBox<String>('ModMetadataV2')).get('known_Revision'),
        '1:2:3');
    await Hive.close();

    await (await openStorage()).clearAllModData();
    await Hive.close();
    expect(await Hive.boxExists('ModUrlsV2'), isFalse);
    await (await openStorage()).clearAllModData(); // Nothing left to delete
  });

  test('clearing the cache deletes the URLs of 2.1 and nothing else', () async {
    Hive.init(root.path);
    final urls = await Hive.openBox<dynamic>('ModUrls');
    await urls.put('Game', {'https://example.org/a': 'URL'});
    final legacy = await Hive.openBox<String>('ModMetadata');
    await legacy.put('Game_ShowAudioAssets', 'alwaysHide');
    final backups = await Hive.openBox<int>('BackupCache');
    await backups.put('a|1|2', 3);
    final app = await Hive.openBox<String>('AppData');
    await app.putAll({'ModsDir': '/m', 'TTSModVaultSettings': '{"a":1}'});
    await Hive.close();
    // What a crash can leave, and files that only look alike.
    for (final name in ['modurls.lock', 'modurls.hivec']) {
      await File('${root.path}/$name').writeAsString('');
    }
    final others = ['modurls.hive.bak', 'modurls2.hive', 'my modurls.hive'];
    for (final name in others) {
      await File('${root.path}/$name').writeAsString(name);
    }
    final legacyFile = File('${root.path}/modmetadata.hive');
    final legacyBytes = await legacyFile.readAsBytes();

    var storage = await openStorage();
    expect(await Hive.boxExists('ModUrls'), isTrue); // Until it's cleared
    await storage.clearAllModData();
    await Hive.close();

    final names = root.listSync().map((file) => file.uri.pathSegments.last);
    expect(names.where((name) => name.contains('modurls')),
        unorderedEquals(others));
    expect(await legacyFile.readAsBytes(), legacyBytes);
    storage = await openStorage();
    expect(storage.getModsDir(), '/m');
    expect(storage.getSettings(), {'a': 1});
    expect(storage.getAllModAudioPreferences(),
        {'Game': AudioAssetVisibility.alwaysHide});
    expect((await Hive.openBox<int>('BackupCache')).toMap(), {'a|1|2': 3});
  });

  test('URL checks keep the revision of the checked file until a restart',
      () async {
    var storage = await openStorage();
    storage.saveModInvalidUrls('a', 1, ['x'], revision: '1:2:3');
    storage.saveModInvalidUrls('b', 2, []);
    final checks = storage.getAllModInvalidUrlResults();
    expect(checks['a']!.revision, '1:2:3');
    expect(checks['a']!.invalidUrls, ['x']);
    expect(checks['b']!.revision, isNull);
    expect(checks['b']!.lastModifiedTimestamp, 2);
    await Hive.close();
    storage = await openStorage();
    expect(storage.getAllModInvalidUrlResults(), isEmpty);
  });

  test('URL checks of earlier versions are deleted, and nothing else',
      () async {
    Hive.init(root.path);
    final metadata = await Hive.openBox<String>('ModMetadataV2');
    await metadata.putAll({
      'Game_InvalidUrls': '{"lastModifiedTimestamp":1,"invalidUrls":["x"]}',
      'Broken_InvalidUrls': '{',
      'Game_Revision': '1:2:3',
    });
    final appData = await Hive.openBox<String>('AppData');
    await appData.putAll({'ModsDir': '/m', 'Game_ShowAudioAssets': 'alwaysHide'});
    await Hive.close();
    final storage = await openStorage();
    expect(storage.getAllModInvalidUrlResults(), isEmpty);
    expect(Hive.box<String>('ModMetadataV2').toMap(),
        {'Game_Revision': '1:2:3'});
    expect(storage.getModsDir(), '/m');
    expect(storage.getModAudioPreference('Game'),
        AudioAssetVisibility.alwaysHide);
  });

  test('clearing does not wait forever for the documents', () async {
    Hive.init(root.path);
    final storage = Storage(
      earlierFolder: () => Completer<String?>().future,
      patience: const Duration(milliseconds: 20),
    );
    await storage.initializeStorage();
    await expectLater(storage.clearAllModData(), throwsA(isA<TimeoutException>()));
  });
}
