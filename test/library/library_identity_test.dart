import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/assets/asset_index.dart'
    show ExistingAssetsNotifier;
import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show cleanupProvider, deleteAssetsProvider, existingAssetListsProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show
        filteredModsProvider,
        libraryUrlsProvider,
        modsSearchQueryProvider,
        multiModsProvider,
        selectedModProvider,
        selectedModTypeProvider,
        modsProvider,
        sortAndFilterProvider;
import 'package:tts_mod_vault/src/logging/log_entry.dart' show LogLevel;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;
import 'package:tts_mod_vault/src/storage/storage.dart';

class _AssetIndex extends ExistingAssetsNotifier {
  _AssetIndex(super.ref);
  Future<void> Function()? beforeListing;

  // Changes to URLs use this, but a load doesn't.
  @override
  Future<void> loadExistingAssetsLists() async {
    await beforeListing?.call();
    await super.loadExistingAssetsLists();
  }
}

class _Storage extends Storage {
  bool failReads = false;
  bool failClear = false;
  Future<void> Function()? beforePruning;

  @override
  Future<void> pruneOrphanedModData(Set<String> validEntryKeys) async {
    await beforePruning?.call();
    await super.pruneOrphanedModData(validEntryKeys);
  }

  @override
  Future<void> clearAllModData() async {
    if (failClear) throw const FileSystemException('In use');
    await super.clearAllModData();
  }

  @override
  Map<String, InvalidUrlResult> getAllModInvalidUrlResults() {
    if (failReads) {
      throw const FileSystemException('Injected storage failure');
    }
    return super.getAllModInvalidUrlResults();
  }
}

void main() {
  late ProviderContainer container;
  late Directory root;

  Future<void> start() async {
    Hive.init(root.path);
    container = ProviderContainer(
        overrides: [
          storageProvider.overrideWithValue(_Storage()),
          existingAssetListsProvider.overrideWith(_AssetIndex.new),
        ]);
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

  test('partial scan blocks cleanup and retry restores the selection',
      () async {
    final valid = await fixture('Saves', 'Valid');
    final broken = await fixture('Saves', 'Broken', 'Other');
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    container.read(selectedModTypeProvider.notifier).state = ModTypeEnum.save;
    library.setSelectedMod(byPath(valid));
    final key = byPath(broken).entryKey;
    await broken.writeAsString('{"SaveName":"Oops",');
    final partial = await library.loadModsData();
    expect(partial.requireValue.skippedPaths.keys, contains(broken.path));
    expect(library.getAllMods().map((m) => m.saveName), ['Valid']);
    expect(container.read(libraryUrlsProvider)[key], isNull);
    var prompted = false;
    await container
        .read(cleanupProvider.notifier)
        .startCleanup((_) => prompted = true);
    expect(prompted, isFalse);
    expect(
        container.read(cleanupProvider).errorMessage, contains('before a cleanup'));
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
    storage.saveModInvalidUrls(key, 1, []);

    await file.writeAsString('');
    final snapshot = (await library.loadModsData()).requireValue;
    expect(snapshot.scanIncomplete, isTrue);
    expect(snapshot.skippedPaths, contains(file.path));
    expect(snapshot.saves.single.saveName, 'Valid');
    expect(storage.getAllModInvalidUrlResults(), contains(key));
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
    expect(container.read(libraryUrlsProvider)[key], isNotNull);
    await away.rename(saves.path);
    await library.loadModsData();
    expect(byPath(valid).saveName, 'Valid');
  });

  test('startup storage failure preserves the cause and stack and can retry',
      () async {
    final file = await fixture('Saves', 'Cold');
    final library = container.read(modsProvider.notifier);
    final storage = container.read(storageProvider) as _Storage;
    storage.failReads = true;
    final failed = await library.loadModsData(persistDirectories: true);
    expect(failed.error, isA<FileSystemException>());
    expect(failed.stackTrace.toString(), contains('_Storage.getAllModInvalidUrlResults'));
    expect(container.read(modsProvider).error, same(failed.error));
    storage.failReads = false;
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

  test('a preserved date still refreshes titles and preview paths', () async {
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
    await library.loadModsData();
    expect(byPath(file).saveName, 'Edited');
    expect(p.equals(byPath(file).imageFilePath!, preview.path), isTrue);
    await preview.delete();
    await library.loadModsData();
    expect(byPath(file).imageFilePath, isNull);
  });

  for (final offset in [100, 1020, 2048]) {
    test('same-size edit is noticed at epoch offset $offset',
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

  test('changed length invalidates URL checks even if dates are preserved', () async {
    final file = await fixture('Saves', 'Before');
    await restart();
    final originalTime = await file.lastModified();
    container.read(modsProvider.notifier).updateModInvalidUrls(
      byPath(file),
      ['https://example.org/Before.png'],
    );
    await fixture('Saves', 'AfterExternalEdit');
    await file.setLastModified(originalTime);
    for (var i = 0; i < 2; i++) {
      await container.read(modsProvider.notifier).loadModsData();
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

  test('an entry that is cut off when added blocks cleanup', () async {
    final valid = await fixture('Saves', 'Valid');
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final cut = File(p.join(root.path, 'Saves', 'Cut.json'));
    await cut.writeAsString(
        '{"SaveName":"Cut","EpochTime":1700000000,"FaceURL":"https://example.org/a",');
    expect(await library.indexSingleMod(cut.path, ModTypeEnum.save), isNull);
    final snapshot = container.read(modsProvider).requireValue;
    expect(snapshot.scanIncomplete, isTrue);
    expect(snapshot.saves.single.jsonFilePath, byPath(valid).jsonFilePath);
    await container.read(cleanupProvider.notifier).startCleanup((_) {});
    expect(
        container.read(cleanupProvider).errorMessage, contains('before a cleanup'));
  });

  test('an action with an older entry does not bring back its URLs', () async {
    final file = await fixture('Saves', 'Before');
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final older = byPath(file);
    final urls = container.read(libraryUrlsProvider);
    List<String> images() => [
          for (final url in urls[older.entryKey]!.toMap().keys)
            if (url.endsWith('.png')) url,
        ];
    expect(images(), ['https://example.org/Before.png']);
    await library.updateModAsset(
      selectedMod: older,
      oldAsset: older.assetLists.images.single,
      assetType: AssetTypeEnum.image,
      newAssetUrl: 'https://example.org/After.png',
      renameFile: false,
    );
    library.updateModInvalidUrls(older, []);
    expect(images(), ['https://example.org/After.png']);
    await library.deleteMod(byPath(file));
    expect(urls[older.entryKey], isNull);
  });

  test('after a failed load, adding an entry cannot make the library complete',
      () async {
    await fixture('Saves', 'Old');
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final saves = Directory(p.join(root.path, 'Saves'));
    final away = await saves.rename(p.join(root.path, 'away'));
    expect((await library.loadModsData()).hasError, isTrue);
    await away.rename(saves.path);

    final added = await fixture('Saves', 'New', 'New');
    expect(await library.indexSingleMod(added.path, ModTypeEnum.save), isNull);
    expect(container.read(modsProvider).asData, isNull);
    await container.read(cleanupProvider.notifier).startCleanup((_) {});
    expect(
        container.read(cleanupProvider).errorMessage, contains('before a cleanup'));
    await library.loadModsData();
    expect(library.getAllMods(), hasLength(2));
  });

  test('sharing is unknown while a definition cannot be read', () async {
    await fixture('Saves', 'Valid');
    final broken = await fixture('Saves', 'Broken', 'Other');
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final assets = container.read(deleteAssetsProvider.notifier);
    expect(assets.canCheckSharing, isTrue);
    container.read(libraryUrlsProvider).remove(byPath(broken).entryKey);
    expect(assets.canCheckSharing, isFalse);
    await library.loadModsData();
    expect(assets.canCheckSharing, isTrue);
    await broken.writeAsString('{"SaveName":"Oops",');
    await library.loadModsData();
    expect(assets.canCheckSharing, isFalse);
  });

  test('URLs are unknown while they are changed, and after a failure',
      () async {
    final file = await fixture('Saves', 'Before');
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final entry = byPath(file);
    final urls = container.read(libraryUrlsProvider);
    Future<void> change(String from) => library.updateUrlPrefixes(
        entry, [from], 'https://example.net/', false);

    await change('https://elsewhere.org/');
    expect(urls[entry.entryKey]!.toMap().keys,
        contains('https://example.org/Before.png'));

    final changing = change('https://example.org/');
    expect(urls[entry.entryKey], isNull);
    await changing;
    expect(urls[entry.entryKey]!.toMap().keys,
        contains('https://example.net/Before.png'));

    await file.delete();
    container.read(logProvider.notifier).clear();
    await change('https://example.net/');
    expect(container.read(logProvider).entries.last.message,
        startsWith('URLs not updated: Before, '));
    expect(urls[entry.entryKey], isNull);
    await container.read(cleanupProvider.notifier).startCleanup((_) {});
    expect(
        container.read(cleanupProvider).errorMessage, contains('before a cleanup'));
  });

  test('a URL check made after renaming survives a reload, not a restart', () async {
    final file = await fixture('Saves', 'Before');
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    expect(await library.renameMod(byPath(file), 'After'), isTrue);
    library.updateModInvalidUrls(
        byPath(file), ['https://example.org/Before.png']);
    await library.loadModsData();
    expect(byPath(file).saveName, 'After');
    expect(byPath(file).invalidUrls, ['https://example.org/Before.png']);
    await restart();
    expect(byPath(file).saveName, 'After');
    expect(byPath(file).invalidUrls, isNull);
  });

  test('a bulk URL change goes on after an entry that fails', () async {
    final file = await fixture('Saves', 'Before');
    final other = await fixture('Saves', 'Other', 'Other');
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final entries = library.getAllMods();
    await file.delete();
    await container.read(bulkActionsProvider.notifier).updateUrlPrefixesAllMods(
        entries, ['https://example.org/'], 'https://example.net/', false);
    expect(
        container
            .read(logProvider)
            .entries
            .where((entry) => entry.level == LogLevel.error)
            .single
            .message,
        startsWith('URLs not updated: Before, '));
    expect(await other.readAsString(), contains('https://example.net/Other.png'));
    expect(
        container.read(logProvider).entries.map((entry) => entry.message),
        contains('Bulk URL update finished: 1 of 2 mods changed, 1 mod failed'));
    expect(container.read(actionInProgressProvider), isFalse);
    expect(library.getAllMods().single.jsonFilePath, other.path);
    expect(
        container.read(deleteAssetsProvider.notifier).canCheckSharing, isTrue);
  });

  test('backup counts are cleared when an old cache file is in use', () async {
    final cache = container.read(backupCacheProvider);
    await cache.put('a|1|2', 3);
    (container.read(storageProvider) as _Storage).failClear = true;
    final result = await container
        .read(modsProvider.notifier)
        .loadModsData(clearCache: true);
    expect(cache.getAll(), isEmpty);
    expect(result.requireValue.loadWarnings.single,
        contains('Could not clear the cache'));
  });

  test('a load does not undo URL changes that were made meanwhile', () async {
    final file = await fixture('Saves', 'Before');
    final other = await fixture('Saves', 'Other', 'Other');
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final entry = byPath(file), second = byPath(other);
    final urls = container.read(libraryUrlsProvider);
    final storage = container.read(storageProvider) as _Storage;

    // The load has read the definitions, and waits with its result.
    final waiting = Completer<void>(), go = Completer<void>();
    storage.beforePruning = () {
      waiting.complete();
      return go.future;
    };
    final loading = library.loadModsData();
    await waiting.future;
    urls.setEdited(entry.entryKey, {'https://example.net/a': 'FaceURL'});
    urls.remove(second.entryKey);
    go.complete();
    await loading;
    expect(urls[entry.entryKey]!.toMap().keys, ['https://example.net/a']);
    expect(urls[second.entryKey], isNull);
    expect(container.read(deleteAssetsProvider.notifier).canCheckSharing,
        isFalse);

    storage.beforePruning = null;
    await library.loadModsData();
    expect(urls[entry.entryKey]!.toMap().keys,
        contains('https://example.org/Before.png'));
    expect(
        container.read(deleteAssetsProvider.notifier).canCheckSharing, isTrue);
  });

  test('an entry added during a load keeps the library incomplete', () async {
    await fixture('Saves', 'Old');
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final storage = container.read(storageProvider) as _Storage;
    final waiting = Completer<void>(), go = Completer<void>();
    storage.beforePruning = () {
      waiting.complete();
      return go.future;
    };

    final early = await fixture('Saves', 'Early', 'Early');
    // Starts before the load and ends during it.
    final indexing = library.indexSingleMod(early.path, ModTypeEnum.save);
    final loading = library.loadModsData();
    await waiting.future;
    expect(await indexing, isNull);
    final late = await fixture('Saves', 'Late', 'Late');
    expect(await library.indexSingleMod(late.path, ModTypeEnum.save), isNull);
    expect(container.read(modsProvider).asData, isNull);
    go.complete();
    final snapshot = (await loading).requireValue;
    expect(snapshot.scanIncomplete, isTrue);
    expect(snapshot.skippedPaths.keys, containsAll([early.path, late.path]));

    storage.beforePruning = null;
    final complete = (await library.loadModsData()).requireValue;
    expect(complete.scanIncomplete, isFalse);
    expect(complete.saves, hasLength(3));
  });

  test('a load during a URL change leaves the URLs unknown until its end',
      () async {
    final file = await fixture('Saves', 'Before');
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final key = byPath(file).entryKey;
    final urls = container.read(libraryUrlsProvider);
    bool canCheck() =>
        container.read(deleteAssetsProvider.notifier).canCheckSharing;
    const changed = {'https://example.net/a': 'FaceURL'};

    urls.beginEdit(key);
    await library.loadModsData();
    expect(urls[key], isNull);
    expect(canCheck(), isFalse);
    urls.endEdit(key, changed);
    expect(urls[key]!.toMap(), changed);
    expect(canCheck(), isTrue);

    // Two changes at once. The first to end can't know the result of both.
    urls.beginEdit(key);
    urls.beginEdit(key);
    urls.endEdit(key, changed);
    expect(urls[key], isNull);
    urls.endEdit(key, null); // Failed
    expect(urls[key], isNull);
    expect(canCheck(), isFalse);

    await library.loadModsData();
    expect(canCheck(), isTrue);
  });

  test('a refresh while URLs are changed cannot bring the old ones back',
      () async {
    final file = await fixture('Saves', 'Before');
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final entry = byPath(file);
    final urls = container.read(libraryUrlsProvider);
    final index =
        container.read(existingAssetListsProvider.notifier) as _AssetIndex;
    final waiting = Completer<void>(), go = Completer<void>();
    index.beforeListing = () {
      waiting.complete();
      return go.future;
    };
    final changing = library.updateUrlPrefixes(
        entry, ['https://example.org/'], 'https://example.net/', false);
    await waiting.future;
    await library.loadModsData();
    expect(urls[entry.entryKey], isNull);
    go.complete();
    await changing;
    expect(urls[entry.entryKey]!.toMap().keys,
        contains('https://example.net/Before.png'));
  });

  for (final single in [true, false]) {
    test('changing URLs in a cut off definition blocks cleanup, single $single',
        () async {
      final file = await fixture('Saves', 'Before');
      final library = container.read(modsProvider.notifier);
      await library.loadModsData();
      final entry = byPath(file);
      final text = await file.readAsString();
      await file.writeAsString(text.substring(0, text.length - 2));
      if (single) {
        await library.updateModAsset(
          selectedMod: entry,
          oldAsset: entry.assetLists.images.single,
          assetType: AssetTypeEnum.image,
          newAssetUrl: 'https://example.org/After.png',
          renameFile: false,
        );
      } else {
        await library.updateUrlPrefixes(
            entry, ['https://elsewhere.org/'], 'https://example.net/', false);
      }
      expect(container.read(libraryUrlsProvider)[entry.entryKey], isNull);
      expect(container.read(modsProvider).requireValue.scanIncomplete, isTrue);
      await container.read(cleanupProvider.notifier).startCleanup((_) {});
      expect(container.read(cleanupProvider).errorMessage,
          contains('before a cleanup'));
    });
  }
}
