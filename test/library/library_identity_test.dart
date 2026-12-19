import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show cleanupProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show
        filteredModsProvider,
        modsSearchQueryProvider,
        multiModsProvider,
        selectedModProvider,
        selectedModTypeProvider,
        modsProvider,
        sortAndFilterProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;
import 'package:tts_mod_vault/src/storage/storage.dart';

class _Storage extends Storage {
  bool failWrites = false;
  @override
  Future<void> saveModCache(List<ModStorageUpdate> updates) async {
    if (failWrites) {
      throw const FileSystemException('Injected cache write failure');
    }
    await super.saveModCache(updates);
  }
}

void main() {
  late ProviderContainer container;
  late Directory root;

  Future<void> start() async {
    Hive.init(root.path);
    container = ProviderContainer(
        overrides: [storageProvider.overrideWithValue(_Storage())]);
    await container.read(storageProvider).initializeStorage();
    await container.read(backupCacheProvider).initialize();
    final dirs = container.read(directoriesProvider.notifier);
    await dirs.isModsDirectoryValid(p.join(root.path, 'Mods'));
    await dirs.isSavesDirectoryValid(p.join(root.path, 'Saves'));
    await container.read(modsProvider.future);
  }

  Future<void> restart() async {
    container.dispose();
    await Hive.close();
    await start();
    await container.read(modsProvider.notifier).loadModsData();
  }

  Future<File> fixture(String folder, String title,
      [String name = 'Game']) async {
    final file = await File(p.join(root.path, folder, '$name.json'))
        .create(recursive: true);
    return file.writeAsString(
        '{"SaveName":"$title","EpochTime":1700000000,"FaceURL":"https://example.org/$title.png","CurrentAudioURL":"https://example.org/$title.mp3"}');
  }

  setUp(() async {
    root = await Directory.systemTemp.createTemp('vault-identity-');
    await Directory(p.join(root.path, 'Mods', 'Workshop'))
        .create(recursive: true);
    await Directory(p.join(root.path, 'Saves')).create();
    await start();
    addTearDown(() async {
      container.dispose();
      await Hive.close();
      await root.delete(recursive: true);
    });
  });

  Mod byPath(File file) => container
      .read(modsProvider.notifier)
      .getAllMods()
      .singleWhere((mod) => p.equals(mod.jsonFilePath, file.path));

  test('search and alphabetical order follow rename and refresh at the same path',
      () async {
    final folder = p.join('Mods', 'Workshop');
    final file = await fixture(folder, 'Zulu', '1');
    await fixture(folder, 'Bravo', '2');
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final query = container.read(modsSearchQueryProvider.notifier);
    List<String> titles() =>
        container.read(filteredModsProvider).map((m) => m.saveName).toList();

    expect(titles(), ['Bravo', 'Zulu']);
    query.state = 'uL';
    expect(titles(), ['Zulu']);
    expect(await library.renameMod(byPath(file), 'Alpha'), isTrue);
    expect(titles(), isEmpty);
    query.state = 'LPH';
    expect(titles(), ['Alpha']);
    query.state = '';
    expect(titles(), ['Alpha', 'Bravo']);

    query.state = 'alpha';
    await fixture(folder, 'Replaced', '1');
    await library.loadModsData();
    expect(titles(), isEmpty);
    query.state = 'pLaC';
    expect(titles(), ['Replaced']);
    query.state = '';
    expect(titles(), ['Bravo', 'Replaced']);
  });

  test('Unicode search preserves ties, original casing and tab isolation',
      () async {
    final folder = p.join('Mods', 'Workshop');
    await fixture(folder, 'Étoile', '1');
    await fixture(folder, 'éTOILE', '2');
    await fixture(folder, 'Etoile', '3');
    await fixture('Saves', 'Étoile save', '1');
    await container.read(modsProvider.notifier).loadModsData();
    final query = container.read(modsSearchQueryProvider.notifier);
    final tab = container.read(selectedModTypeProvider.notifier);
    Iterable<String> titles() =>
        container.read(filteredModsProvider).map((m) => m.saveName);

    query.state = 'éTo';
    expect(titles(), unorderedEquals(['Étoile', 'éTOILE']));
    expect(query.state, 'éTo');
    tab.state = ModTypeEnum.save;
    expect(titles(), ['Étoile save']);
    tab.state = ModTypeEnum.mod;
    expect(titles(), unorderedEquals(['Étoile', 'éTOILE']));
    query.state = ' Éto';
    expect(titles(), isEmpty);
    query.state = '';
    expect(titles().first, 'Etoile');
  });

  test('publishes the snapshot in the same turn as its folders', () async {
    await fixture(p.join('Saves', 'Campaign'), 'Save');
    late Future<bool> published;
    container.listen(sortAndFilterProvider, (_, filters) {
      if (filters.savesFolders.contains('Campaign')) {
        // Observe the next microtask without imposing a filesystem time limit.
        published = Future.microtask(
            () => container.read(modsProvider).value?.saves.length == 1);
      }
    });
    final refresh = container.read(modsProvider.notifier).loadModsData();
    expect(container.read(modsProvider).isLoading, isTrue);
    await refresh;
    expect(await published, isTrue);
  });

  test('a reload replaces folder filters for each library type', () async {
    final save = await fixture(p.join('Saves', 'Campaign'), 'Save');
    await fixture(p.join('Mods', 'Workshop'), 'Mod');
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();

    final folders = container.read(sortAndFilterProvider);
    expect(folders.modsFolders, {'Workshop'});
    expect(folders.savesFolders, {'Campaign'});
    expect(folders.savedObjectsFolders, isEmpty);

    await save.delete();
    await library.loadModsData();
    final refreshed = container.read(sortAndFilterProvider);
    expect(refreshed.modsFolders, {'Workshop'});
    expect(refreshed.savesFolders, isEmpty);
  });

  test('partial scan keeps cached entries and retry restores the selection',
      () async {
    final valid = await fixture('Saves', 'Valid');
    final broken = await fixture('Saves', 'Broken', 'Other');
    final library = container.read(modsProvider.notifier);
    final storage = container.read(storageProvider);
    await library.loadModsData();
    container.read(selectedModTypeProvider.notifier).state = ModTypeEnum.save;
    library.setSelectedMod(byPath(valid));
    final key = byPath(broken).entryKey;
    final before = storage.getModUrls(key);
    await broken.writeAsString('{"SaveName":"Oops",');
    final partial = await library.loadModsData();
    expect(partial.requireValue.skippedPaths.keys, contains(broken.path));
    expect(library.getAllMods().map((m) => m.saveName), ['Valid']);
    expect(storage.getModUrls(key), before);
    var prompted = false;
    await container
        .read(cleanupProvider.notifier)
        .startCleanup((_) => prompted = true);
    expect(prompted, isFalse);
    expect(
        container.read(cleanupProvider).errorMessage, contains('incomplete'));
    expect(container.read(selectedModProvider)?.saveName, 'Valid');
    await fixture('Saves', 'Repaired', 'Other');
    await library.loadModsData();
    expect(byPath(broken).saveName, 'Repaired');
    expect(container.read(modsProvider).requireValue.skippedPaths, isEmpty);
  });

  test('an empty definition among valid entries cannot trigger cache pruning',
      () async {
    await fixture('Saves', 'Valid');
    final file = await fixture('Saves', 'Other', 'Other');
    final library = container.read(modsProvider.notifier);
    final storage = container.read(storageProvider);
    await library.loadModsData();
    final key = byPath(file).entryKey;
    final cached = storage.getModUrls(key);
    expect(cached, isNotNull);

    await file.writeAsString('');
    final snapshot = (await library.loadModsData()).requireValue;
    expect(snapshot.scanIncomplete, isTrue);
    expect(snapshot.skippedPaths, contains(file.path));
    expect(snapshot.saves.single.saveName, 'Valid');
    expect(storage.getModUrls(key), cached);
  });

  test('a missing configured root is a load failure, not an empty library',
      () async {
    final valid = await fixture('Saves', 'Valid');
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final key = byPath(valid).entryKey;
    final saves = Directory(p.join(root.path, 'Saves'));
    final away = await saves.rename(p.join(root.path, 'away'));
    await library.loadModsData();
    expect(container.read(modsProvider).error, isA<FileSystemException>());
    expect(container.read(storageProvider).getModUrls(key), isNotNull);
    await away.rename(saves.path);
    await library.loadModsData();
    expect(byPath(valid).saveName, 'Valid');
  });

  test('startup cache failure preserves the cause and stack and can retry',
      () async {
    final file = await fixture('Saves', 'Cold');
    final library = container.read(modsProvider.notifier);
    final storage = container.read(storageProvider) as _Storage;
    storage.failWrites = true;
    final failed = await library.loadModsData(persistDirectories: true);
    expect(failed.error, isA<FileSystemException>());
    expect(failed.stackTrace.toString(), contains('_Storage.saveModCache'));
    expect(container.read(modsProvider).error, same(failed.error));
    storage.failWrites = false;
    final recovered = await library.loadModsData(persistDirectories: true);
    expect(recovered.requireValue.saves.single.jsonFilePath, file.path);
    expect(storage.getSavesDir(), p.join(root.path, 'Saves'));
  });

  test('bulk URL results survive selection changes and early cancellation',
      () async {
    final first = await fixture('Saves', 'First');
    final second = await fixture('Saves', 'Second', 'Other');
    for (final file in [first, second]) {
      await file.writeAsString('{"SaveName":"Example","EpochTime":1700000000}');
    }
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final entries = library.getAllMods();
    final bulk = container.read(bulkActionsProvider.notifier);
    container.read(multiModsProvider.notifier).state = {
      first.path,
      second.path
    };
    final pending = bulk.checkUrlsAllMods(entries);
    await bulk.cancelBulkAction();
    final stopped = await pending;
    expect(stopped.wasCancelled, isTrue);
    expect(stopped.results, isEmpty);
    expect(container.read(multiModsProvider), hasLength(2));
    final update = bulk.updateModsAll(entries, false);
    await bulk.cancelBulkAction();
    final cancelledUpdate = await update;
    expect(cancelledUpdate.wasCancelled, isTrue);
    expect(cancelledUpdate.results, isEmpty);
    final checked = await bulk.checkUrlsAllMods(entries);
    expect(checked.wasCancelled, isFalse);
    expect(checked.results, hasLength(2));
    expect(container.read(multiModsProvider), {entries.last.jsonFilePath});
    expect(container.read(actionInProgressProvider), isFalse);
  });

  test('warm URL hits still refresh titles and preview paths', () async {
    final file = await fixture('Saves', 'Before');
    final time = DateTime.utc(2024);
    await file.setLastModified(time);
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    expect(byPath(file).imageFilePath, isNull);

    final text = await file.readAsString();
    await file.writeAsString(text.replaceFirst('Before', 'Edited'));
    await file.setLastModified(time);
    final preview = await File(p.setExtension(file.path, '.png')).create();
    // A cache hit must not require another URL write.
    final storage = container.read(storageProvider) as _Storage;
    storage.failWrites = true;
    await library.loadModsData();
    expect(byPath(file).saveName, 'Edited');
    expect(p.equals(byPath(file).imageFilePath!, preview.path), isTrue);
    await preview.delete();
    await library.loadModsData();
    expect(byPath(file).imageFilePath, isNull);
  });

  for (final offset in [100, 1020, 2048]) {
    test('same-size edit invalidates cached URLs at epoch offset $offset',
        () async {
      final file = await fixture('Saves', 'Before');
      final time = DateTime.utc(2024);
      Future<void> write(String name, int epoch) async {
        final prefix = '{"SaveName":"$name","EpochTime":';
        await file.writeAsString(
            '${prefix.padRight(offset)}$epoch,"FaceURL":"https://example.org/$name.png"}');
        await file.setLastModified(time);
      }

      await write('Before', 1700000000);
      final library = container.read(modsProvider.notifier);
      await library.loadModsData();
      final original = await file.stat();
      expect(byPath(file).assetLists.images.single.url,
          'https://example.org/Before.png');
      await write('Edited', 1700000001);
      final edited = await file.stat();
      expect(edited.size, original.size);
      expect(edited.modified, original.modified);
      await library.loadModsData();
      expect(byPath(file).saveName, 'Edited');
      expect(byPath(file).dateTimeStamp, '1700000001');
      expect(byPath(file).assetLists.images.single.url,
          'https://example.org/Edited.png');
      await restart();
      expect(byPath(file).assetLists.images.single.url,
          'https://example.org/Edited.png');
    });
  }

  test('changed length invalidates URLs even if dates are preserved', () async {
    final file = await fixture('Saves', 'Before');
    await restart();
    final originalTime = await file.lastModified();
    await container.read(modsProvider.notifier).updateModInvalidUrls(
      byPath(file),
      ['https://example.org/Before.png'],
    );
    await fixture('Saves', 'AfterExternalEdit');
    await file.setLastModified(originalTime);
    for (var i = 0; i < 2; i++) {
      await restart();
      expect(byPath(file).assetLists.images.single.url,
          'https://example.org/AfterExternalEdit.png');
      expect(byPath(file).invalidUrls, isNull);
    }
  });

  test('legacy overrides bind only once and only to a unique file', () async {
    final first = await fixture('Saves/A', 'First');
    final hidden = await fixture('Saves/Saved Objects', 'Hidden');
    final unique = await fixture('Saves/B', 'Unique', 'Music');
    final storage = container.read(storageProvider);
    await storage.setModAudioPreference(
        'Game', AudioAssetVisibility.alwaysHide);
    await storage.setModAudioPreference(
        'Music', AudioAssetVisibility.alwaysShow);
    await restart();
    expect(byPath(unique).audioVisibility, AudioAssetVisibility.alwaysShow);
    expect(
        byPath(first).audioVisibility, AudioAssetVisibility.useGlobalSetting);
    await container.read(modsProvider.notifier).setAudioVisibility(
          byPath(unique).jsonFilePath,
          AudioAssetVisibility.useGlobalSetting,
        );
    await hidden.delete();
    await restart();
    expect(
        byPath(first).audioVisibility, AudioAssetVisibility.useGlobalSetting);
    expect(
        byPath(unique).audioVisibility, AudioAssetVisibility.useGlobalSetting);
  });

  test(
      'equal stems keep separate URLs and preferences across restart and deletion',
      () async {
    final first = await fixture('Saves/A', 'First');
    final second = await fixture('Saves/B', 'Second');
    final workshop = await fixture('Mods/Workshop', 'Workshop');
    final mods = container.read(modsProvider.notifier);
    await mods.addSingleMod(first.path, ModTypeEnum.save);
    await mods.addSingleMod(second.path, ModTypeEnum.save);
    await mods.addSingleMod(workshop.path, ModTypeEnum.mod);
    await mods.setAudioVisibility(
        byPath(first).jsonFilePath, AudioAssetVisibility.alwaysShow);
    expect(byPath(first).assetLists.images.single.url,
        'https://example.org/First.png');
    await mods.setAudioVisibility(
        byPath(second).jsonFilePath, AudioAssetVisibility.alwaysHide);
    await restart();
    expect(byPath(first).audioVisibility, AudioAssetVisibility.alwaysShow);
    expect(byPath(second).audioVisibility, AudioAssetVisibility.alwaysHide);
    expect(byPath(workshop).audioVisibility,
        AudioAssetVisibility.useGlobalSetting);
    expect(byPath(workshop).assetLists.images.single.url,
        'https://example.org/Workshop.png');
    expect(byPath(second).assetLists.images.single.url,
        'https://example.org/Second.png');
    await container.read(modsProvider.notifier).deleteMod(byPath(second));
    await restart();
    expect(byPath(first).audioVisibility, AudioAssetVisibility.alwaysShow);
    expect(byPath(first).assetLists.images.single.url,
        'https://example.org/First.png');
    expect(await second.exists(), isFalse);
  });
}
