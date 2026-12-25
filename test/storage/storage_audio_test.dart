import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:tts_mod_vault/src/assets/asset_urls.dart';
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/storage/storage.dart';

void main() {
  late Directory root;

  Future<Storage> openStorage() async {
    Hive.init(root.path);
    final storage = Storage();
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
    await storage.updateModUrls('Campaign', {'https://example.org/a': 'URL'});
    await storage
        .saveModInvalidUrls('Campaign', 123, ['https://example.org/a']);
    await storage.setModAudioPreference(
        'Music', AudioAssetVisibility.alwaysShow);
    await storage.clearAllModData();
    await Hive.close();

    final reopened = await openStorage();
    expect(reopened.getAllCachedUrls(), isEmpty);
    expect(reopened.getAllModInvalidUrlResults(), isEmpty);
    expect(reopened.getAllModAudioPreferences(), {
      'Campaign': AudioAssetVisibility.alwaysHide,
      'Music': AudioAssetVisibility.alwaysShow,
    });
  });

  test('excluding a folder prunes cached references but keeps its override',
      () async {
    final storage = await openStorage();
    await storage.setModAudioPreference(
        'Hidden', AudioAssetVisibility.alwaysShow);
    await storage.updateModUrls('Hidden', {'https://example.org/a': 'URL'});
    await storage.pruneOrphanedModData({'Visible'});
    await Hive.close();
    final reopened = await openStorage();
    expect(reopened.getModUrls('Hidden'), isNull);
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

  test('the cache of the previous release is converted once and kept', () async {
    Hive.init(root.path);
    final urls = await Hive.openBox<dynamic>('ModUrlsV2');
    await urls.putAll({
      'known': {'https://example.org/b': 'URL', 'https://example.org/a': 'MeshURL'},
      'without revision': {'https://example.org/c': 'URL'},
    });
    final metadata = await Hive.openBox<String>('ModMetadataV2');
    await metadata.put('known_Revision', '1:2:3');
    await Hive.close();

    final storage = await openStorage();
    expect(storage.getAllCachedUrls().keys, ['known']);
    expect(storage.getAllCachedUrls()['known']!.isFor('1:2:3'), isTrue);
    expect(storage.getModUrls('known')!.entries.map((e) => '$e'), [
      'MapEntry(https://example.org/b: URL)',
      'MapEntry(https://example.org/a: MeshURL)',
    ]);
    // A changed list keeps its revision, so that a changed file is read again.
    await storage.updateModUrls('known', {'https://example.org/d': 'URL'});
    await Hive.close();

    final reopened = await openStorage();
    expect(reopened.getModUrls('known'), {'https://example.org/d': 'URL'});
    expect(reopened.getAllCachedUrls()['known']!.revision, '1:2:3');
    final previous = await Hive.openBox<dynamic>('ModUrlsV2');
    expect(previous.keys, hasLength(2));
  });

  test('an interrupted conversion is repeated, but not after clearing',
      () async {
    Hive.init(root.path);
    final urls = await Hive.openBox<dynamic>('ModUrlsV2');
    await urls.putAll({
      'a': {'https://example.org/a': 'URL'},
      'b': {'https://example.org/b': 'URL'},
    });
    final metadata = await Hive.openBox<String>('ModMetadataV2');
    await metadata.putAll({'a_Revision': '1:2:3', 'b_Revision': '1:2:3'});
    // Created, but not filled. Newer entries win.
    final current = await Hive.openBox<String>('ModUrlsV3');
    await current.put('b', CachedUrls.of('4:5:6', {}).text);
    await Hive.close();

    final storage = await openStorage();
    expect(storage.getModUrls('a'), {'https://example.org/a': 'URL'});
    expect(storage.getAllCachedUrls()['b']!.revision, '4:5:6');
    await storage.clearAllModData();
    await Hive.close();
    expect((await openStorage()).getAllCachedUrls(), isEmpty);
  });

  test('URL checks are kept as long as they fit the file', () async {
    final storage = await openStorage();
    Future<bool> keptAfter(String known, int checked, String now) async {
      await storage.saveModCache([
        (entryKey: 'x', revision: known, urls: CachedUrls.of(known, {})),
      ]);
      await storage.saveModInvalidUrls('x', checked, ['https://example.org']);
      await storage.saveModCache([
        (entryKey: 'x', revision: now, urls: CachedUrls.of(now, {})),
      ]);
      return storage.getAllModInvalidUrlResults().containsKey('x');
    }

    expect(await keptAfter('5000:1:', 5, '5000:1:'), isTrue);
    // Checked by an earlier release, which this cache doesn't know of.
    expect(await keptAfter('5000:1:', 7, '7000:2:'), isTrue);
    expect(await keptAfter('5000:1:', 5, '7000:2:'), isFalse);
    expect(await keptAfter('5000:1:', 5, '5000:2:'), isFalse);
  });

  test('a file changed while an earlier release ran is not taken from the cache',
      () async {
    final storage = await openStorage();
    await storage.saveModCache([
      (
        entryKey: 'x',
        revision: '1:1:',
        urls: CachedUrls.of('1:1:', {'https://example.org/a': 'URL'})
      ),
    ]);
    await Hive.close();
    final previous = await Hive.openBox<dynamic>('ModUrlsV2');
    await previous.put('x', {'https://example.org/b': 'URL'});
    final metadata = await Hive.openBox<String>('ModMetadataV2');
    await metadata.put('x_Revision', '2:2:');
    await Hive.close();
    final cached = (await openStorage()).getAllCachedUrls()['x']!;
    expect(cached.isFor('2:2:'), isFalse);
  });
}
