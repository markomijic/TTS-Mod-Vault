import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_urls.dart' show EntryUrls;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show libraryUrlsProvider, modsProvider, urlCacheProvider;
import 'package:tts_mod_vault/src/library/library_state.dart' show ModsState;
import 'package:tts_mod_vault/src/library/loading/url_cache.dart' show UrlCache;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

void main() {
  late Directory root;
  late String data;
  late ProviderContainer container;

  Future<void> start() async {
    Hive.init(data);
    container = ProviderContainer();
    await container.read(storageProvider).initializeStorage();
    await container.read(backupCacheProvider).initialize();
    final dirs = container.read(directoriesProvider.notifier);
    await dirs.isModsDirectoryValid(p.join(root.path, 'Mods'));
    await dirs.isSavesDirectoryValid(p.join(root.path, 'Saves'));
    await container.read(modsProvider.future);
  }

  Future<ModsState> load({bool clearCache = false}) async {
    final result = await container
        .read(modsProvider.notifier)
        .loadModsData(clearCache: clearCache);
    // Writes that the load doesn't wait for.
    await container.read(urlCacheProvider).store({});
    await Hive.box<String>(UrlCache.boxName).flush();
    return result.requireValue;
  }

  Future<void> stop() async {
    container.dispose();
    await Hive.close();
  }

  Future<void> restart() async {
    await stop();
    await start();
  }

  File fileOf(String name) => File(p.join(root.path, 'Saves', '$name.json'));

  /// Always with the same time. [url] decides about the size.
  Future<File> save(String name, String url) async {
    final file = fileOf(name);
    await file.writeAsString(
        '{"SaveName":"$name","EpochTime":1700000000,"FaceURL":"https://example.org/$url"}');
    await file.setLastModified(DateTime(2026));
    return file;
  }

  Map<String, String> images(ModsState state) => {
        for (final mod in state.saves)
          mod.saveName: p.url.basename(mod.assetLists.images.single.url),
      };

  Set<dynamic> storedKeys() => Hive.box<String>(UrlCache.boxName).keys.toSet();

  setUp(() async {
    root = await Directory.systemTemp.createTemp('vault-urls-');
    data = p.join(root.path, 'TTS Mod Vault');
    await Directory(p.join(root.path, 'Mods', 'Workshop'))
        .create(recursive: true);
    await Directory(p.join(root.path, 'Saves')).create();
    await start();
    addTearDown(() async {
      await stop();
      await root.delete(recursive: true);
    });
  });

  test('a later start only reads definitions that changed', () async {
    await save('Same', 'a1');
    await save('Longer', 'b1');
    await save('Later', 'c1');
    expect(images(await load()), {'Same': 'a1', 'Longer': 'b1', 'Later': 'c1'});

    // The same time, size and date can't be told apart, which shows that this
    // one isn't read again.
    await save('Same', 'a2');
    await save('Longer', 'b22');
    await (await save('Later', 'c2')).setLastModified(DateTime(2026, 2));
    await restart();
    for (var i = 0; i < 2; i++) {
      final state = await load();
      expect(images(state), {'Same': 'a1', 'Longer': 'b22', 'Later': 'c2'});
      expect(state.scanIncomplete, isFalse);
    }
    // Cleanup and deletion go by these.
    expect(container.read(libraryUrlsProvider).all, hasLength(3));

    expect(images(await load(clearCache: true)),
        {'Same': 'a2', 'Longer': 'b22', 'Later': 'c2'});
  });

  test('a stored entry that is damaged now is not taken for complete',
      () async {
    await save('Cut', 'a1');
    await save('Empty', 'b1');
    await load();
    final cut = fileOf('Cut');
    final text = await cut.readAsString();
    await cut.writeAsString(text.substring(0, text.length - 2));
    await fileOf('Empty').writeAsString('');
    await restart();
    final state = await load();
    expect(state.saves, isEmpty);
    expect(state.skippedPaths, hasLength(2));
    expect(state.scanIncomplete, isTrue);
    expect(container.read(libraryUrlsProvider).all, isEmpty);
    // An incomplete load doesn't show that an entry is gone.
    expect(storedKeys(), hasLength(2));
  });

  test('forgets entries that are gone', () async {
    await save('Stays', 'a1');
    await save('Goes', 'b1');
    await load();
    expect(storedKeys(), hasLength(2));
    await fileOf('Goes').delete();
    await load();
    expect(storedKeys(), hasLength(1));
  });

  test('leaves the URLs of 2.1 alone', () async {
    final earlier = File(p.join(data, 'modurls.hive'));
    await earlier.writeAsString('2.1');
    await save('Game', 'a1');
    await load();
    expect(File(p.join(data, 'modurlsv4.hive')).lengthSync(), greaterThan(0));
    expect(earlier.readAsStringSync(), '2.1');
  });

  test('a damaged file is replaced', () async {
    await save('Game', 'a1');
    await load();
    await stop();
    final file = File(p.join(data, 'modurlsv4.hive'));
    final bytes = await file.readAsBytes();
    for (final damaged in [
      bytes.sublist(0, bytes.length - 5),
      [for (final byte in bytes) byte ^ 0x55],
    ]) {
      await file.writeAsBytes(damaged);
      await start();
      expect(images(await load()), {'Game': 'a1'});
      expect(storedKeys(), hasLength(1));
      await stop();
    }
    await start();
  });

  test('the library loads while the file is in use, and does not use it later',
      () async {
    await save('Game', 'a1');
    await load();
    await save('Game', 'a2');
    await stop();
    // Opening fails the same way as with the lock of another copy of the app.
    final lock = Directory(p.join(data, 'modurlsv4.lock'));
    final file = File(p.join(data, 'modurlsv4.hive'));
    final bytes = await file.readAsBytes();
    if (await File(lock.path).exists()) await File(lock.path).delete();
    await lock.create();
    await start();
    for (final clearCache in [false, true]) {
      final result = await container
          .read(modsProvider.notifier)
          .loadModsData(clearCache: clearCache);
      expect(images(result.requireValue), {'Game': 'a2'});
      expect(result.requireValue.scanIncomplete, isFalse);
      expect(result.requireValue.loadWarnings,
          clearCache ? [contains('Could not clear the cache')] : isEmpty);
    }
    expect(await file.readAsBytes(), bytes);

    // It opens now, with the old URLs that could not be cleared.
    await lock.delete();
    expect(images(await load()), {'Game': 'a2'});
    await restart();
    expect(images(await load()), {'Game': 'a2'});
  });

  test('loads that overlap leave the latest URLs', () async {
    await save('Game', 'a1');
    final library = container.read(modsProvider.notifier);
    final first = library.loadModsData();
    await save('Game', 'b22');
    await Future.wait([first, library.loadModsData()]);
    expect(images(await load()), {'Game': 'b22'});
    await restart();
    expect(images(await load()), {'Game': 'b22'});
  });

  test('stores the URLs with the revision of their file', () async {
    final cache = container.read(urlCacheProvider);
    await cache.open();
    await cache.store({
      'a': EntryUrls.of('1:2:3', {'https://example.org/é"': 'FaceURL'})
    });
    expect(Hive.box<String>(UrlCache.boxName).values.single,
        startsWith('1:2:3"'));
    await cache.keepOnly([]);
    expect(storedKeys(), isEmpty);
  });
}
