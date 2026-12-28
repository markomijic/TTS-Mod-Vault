import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show cleanupProvider, deleteAssetsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show PostBackupDeletionEnum;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show hiddenEntriesProvider, libraryUrlsProvider;
import 'package:tts_mod_vault/src/library/mod.dart' show ModTypeEnum;

import '../support/library_fixture.dart';

void main() {
  const shown = 'https://example.org/shown';
  const hidden = 'https://example.org/hidden';
  const unused = 'https://example.org/unused';
  late LibraryFixture fixture;
  setUp(() async => fixture = await LibraryFixture.create());

  Future<List<String>> cleanup() async {
    final notifier = fixture.container.read(cleanupProvider.notifier);
    await notifier.startCleanup((_) {});
    return [
      for (final path in fixture.container.read(cleanupProvider).filesToDelete)
        p.basename(path)
    ];
  }

  for (final (title, path) in [
    ('Saved Objects that are off', 'Saves/Saved Objects/Dice/Dice.json'),
    ('an excluded folder of saves', 'Saves/Old/Game.json'),
    ('an excluded folder of mods', 'Mods/Workshop/Old/12.json'),
    ('a folder called Saved Objects', 'Saves/Sub/Saved Objects/Dice.json'),
  ]) {
    test('files of $title are in use', () async {
      await fixture.set({
        'ignoredSubfolders': ['Old']
      });
      await fixture.entry('Mods/Workshop/1.json', [shown, hidden]);
      await fixture.entry(path, [hidden]);
      for (final url in [shown, hidden, unused]) {
        await fixture.addImage(url);
      }
      final mods = await fixture.load();
      expect(mods.keys, ['1']);
      final deletion = fixture.container.read(deleteAssetsProvider.notifier);
      expect((await deletion.getModsSharingAsset(hidden, mods['1']!.entryKey)),
          hasLength(1));
      expect(deletion.canCheckSharing, isTrue);
      await deletion.scanModAssets(mods['1']!);
      final plan = fixture.container.read(deleteAssetsProvider);
      expect(plan.filesToDelete.map((asset) => asset.url), [shown]);
      expect(plan.sharedFilesToDelete.map((asset) => asset.url), [hidden]);
      expect(deletion.hiddenNames.values.single, contains(p.basename(path)));
      deletion.resetState();

      await fixture.file('Mods/Workshop/1.json').delete();
      await fixture.entry('Mods/Workshop/1.json', [shown]);
      await fixture.load();
      expect(await cleanup(), [p.basename(fixture.image(unused).path)]);
    });
  }

  test('a save that the game added since the load counts too', () async {
    await fixture.entry('Mods/Workshop/1.json', [shown]);
    await fixture.addImage(hidden);
    await fixture.load();
    await fixture.entry('Saves/TS_Save_1.json', [hidden]);
    expect(await cleanup(), isEmpty);
    // And changes to it after it was read.
    await fixture.entry('Saves/TS_Save_1.json', [shown, shown, shown]);
    expect(await cleanup(), hasLength(1));
  });

  test('a loaded save counts as it is now', () async {
    final save = await fixture.entry('Saves/TS_AutoSave.json', [shown]);
    await fixture.addImage(shown);
    final image = await fixture.addImage(hidden);
    final mods = await fixture.load();
    await fixture.entry('Saves/TS_AutoSave.json', [hidden, hidden]);
    await save.setLastModified(DateTime.now().add(const Duration(seconds: 5)));
    // The one that it used before stays until the next load.
    expect(await cleanup(), isEmpty);
    final deletion = fixture.container.read(deleteAssetsProvider.notifier);
    expect(
        await deletion.deleteModAssets(mods['TS_AutoSave']!,
            PostBackupDeletionEnum.deleteNonSharedAssets),
        [p.basenameWithoutExtension(fixture.image(shown).path)]);
    expect(await image.exists(), isTrue);
  });

  test('a definition that Windows left displaced counts', () async {
    await fixture.entry('Mods/Workshop/1.json', [shown]);
    final json = await fixture.entry('Saves/Saved Objects/D.JSON', [hidden]);
    await json.rename('${json.path}.vault-previous');
    await fixture.addImage(hidden);
    await fixture.load();
    expect(await cleanup(), isEmpty);
    await fixture.set({'showSavedObjects': true});
    expect((await fixture.load()).keys, containsAll(['1', 'D']));
    expect(await json.exists(), isTrue);
  });

  test('an entry behind a link to a missing drive counts as unknown', () async {
    await fixture.entry('Mods/Workshop/1.json', [shown]);
    await fixture.addImage(unused);
    final link = Link(fixture.file('Mods/Workshop/Elsewhere').path);
    await link.create(p.join(fixture.root.path, 'missing'));
    final loaded = await fixture.library.loadModsData();
    expect(loaded.requireValue.scanIncomplete, isTrue);
    expect(loaded.requireValue.loadWarnings.single, contains(link.path));
    expect(await cleanup(), isEmpty);
    // An excluded one is only a problem for cleanup.
    await fixture.set({
      'ignoredSubfolders': ['Elsewhere']
    });
    expect((await fixture.library.loadModsData()).requireValue.loadWarnings,
        isEmpty);
    expect(await cleanup(), isEmpty);
    expect(fixture.log.last.message, contains('Mods/Workshop'));
    await link.delete();
    expect(await cleanup(), hasLength(1));
  }, skip: Platform.isWindows ? 'Links need special rights' : false);

  test('a link to a folder that contains it does no harm', () async {
    await fixture.entry('Mods/Workshop/1.json', [shown]);
    await fixture.addImage(unused);
    final workshop = p.join(fixture.root.path, 'Mods', 'Workshop');
    await Link(p.join(workshop, 'loop')).create(workshop);
    final loaded = (await fixture.library.loadModsData()).requireValue;
    expect(loaded.loadWarnings, isEmpty);
    expect(await cleanup(), hasLength(1));
  }, skip: Platform.isWindows ? 'Links need special rights' : false);

  test('a Workshop folder that is a link to a missing drive is no empty one',
      () async {
    await fixture.entry('Saves/Game.json', [shown]);
    await fixture.addImage(unused);
    final workshop = Directory(p.join(fixture.root.path, 'Mods', 'Workshop'));
    await workshop.delete();
    await Link(workshop.path).create(p.join(fixture.root.path, 'missing'));
    expect((await fixture.library.loadModsData()).requireValue.scanIncomplete,
        isTrue);
    expect(await cleanup(), isEmpty);
  }, skip: Platform.isWindows ? 'Links need special rights' : false);

  test('the library loads without an asset folder that cannot be read',
      () async {
    await fixture.entry('Mods/Workshop/1.json', [shown]);
    final models = await Directory(p.join(fixture.root.path, 'Mods', 'Models'))
        .create();
    await Process.run('chmod', ['000', models.path]);
    addTearDown(() => Process.run('chmod', ['700', models.path]));
    try {
      models.listSync();
      return markTestSkipped('This user can read every folder');
    } on FileSystemException {
      // As intended
    }
    final loaded = (await fixture.library.loadModsData()).requireValue;
    expect(loaded.mods, hasLength(1));
    expect(loaded.loadWarnings.single, contains('Models'));
    expect(loaded.scanIncomplete, isTrue);
  }, skip: Platform.isWindows);

  test('one unreadable folder does not hide the other entries', () async {
    await fixture.entry('Mods/Workshop/A/1.json', [shown]);
    await fixture.entry('Mods/Workshop/Z/2.json', [shown]);
    final locked = Directory(p.join(fixture.root.path, 'Mods/Workshop/Locked'));
    await locked.create();
    await Process.run('chmod', ['000', locked.path]);
    addTearDown(() => Process.run('chmod', ['700', locked.path]));
    try {
      locked.listSync();
      return markTestSkipped('This user can read every folder');
    } on FileSystemException {
      // As intended
    }
    final loaded = (await fixture.library.loadModsData()).requireValue;
    expect(loaded.mods, hasLength(2));
    expect(loaded.scanIncomplete, isTrue);
    expect(loaded.loadWarnings.single, contains('Locked'));
  }, skip: Platform.isWindows);

  test('the hidden files of a Mac on other drives are no entries', () async {
    await fixture.entry('Mods/Workshop/1.json', [shown]);
    for (final name in ['._1.json', '._1.png']) {
      await fixture.file('Mods/Workshop/$name').writeAsBytes([0, 5, 22, 7]);
    }
    await fixture.addImage(unused);
    final loaded = (await fixture.library.loadModsData()).requireValue;
    expect(loaded.mods, hasLength(1));
    expect(loaded.scanIncomplete, isFalse);
    expect(await cleanup(), hasLength(1));
  });

  test('a URL as a model and an image is two assets', () async {
    // Written in both orders, plain and in a script.
    await fixture.file('Saves/A.json').writeAsString(
        '{"SaveName":"A","EpochTime":1,"MeshURL":"$shown","DiffuseURL":"$shown"}');
    await fixture.file('Saves/B.json').writeAsString(
        r'{"SaveName":"B","EpochTime":1,"L":"{\"DiffuseURL\":\"' '$shown'
        r'\",\"MeshURL\":\"' '$shown' r'\"}"}');
    final model = fixture.file('Mods/Models/httpsexampleorgshown.obj');
    await model.create(recursive: true);
    for (final name in ['A', 'B']) {
      final mod = (await fixture.load())[name]!;
      expect(mod.assetCount, 2);
      expect(mod.existingAssetCount, 1);
      expect(p.normalize(mod.assetLists.models.single.filePath!),
          p.normalize(model.path));
      expect(mod.assetLists.images.single.fileExists, isFalse);
      // The same after a change to a single entry.
      final updated = await fixture.library.updateSelectedMod(mod);
      expect(updated.assetCount, 2);
      expect(updated.assetLists.models.single.fileExists, isTrue);
    }
    await fixture.addImage(shown);
    final mods = await fixture.load();
    expect(mods['A']!.existingAssetCount, 2);
    await fixture.library.updateUrlPrefixes(
        mods['A']!, ['https://example.org/'], 'https://example.net/', true);
    final changed = (await fixture.load())['A']!;
    expect(changed.assetCount, 2);
    expect(changed.existingAssetCount, 2);
  });

  test('a file in two roles counts in both', () async {
    // The model of A is an image in B, where a later role hides the first.
    await fixture.file('Saves/A.json').writeAsString(
        '{"SaveName":"A","EpochTime":1,"MeshURL":"$shown"}');
    await fixture.file('Saves/B.json').writeAsString(
        '{"SaveName":"B","EpochTime":1,"MeshURL":"$shown","DiffuseURL":"$shown"}');
    final model = fixture.file('Mods/Models/httpsexampleorgshown.obj');
    await model.create(recursive: true);
    final mods = await fixture.load();
    expect(
        await fixture.container
            .read(deleteAssetsProvider.notifier)
            .deleteModAssets(
                mods['A']!, PostBackupDeletionEnum.deleteNonSharedAssets),
        isEmpty);
    expect(await model.exists(), isTrue);
  });

  test('nothing is deleted while the URLs of an entry change', () async {
    await fixture.entry('Saves/A.json', [hidden]);
    await fixture.entry('Saves/B.json', [shown]);
    final image = await fixture.addImage(shown);
    final mods = await fixture.load();
    final urls = fixture.container.read(libraryUrlsProvider);
    urls.beginEdit(mods['A']!.entryKey);
    final deletion = fixture.container.read(deleteAssetsProvider.notifier);
    expect(
        await deletion.deleteModAssets(
            mods['B']!, PostBackupDeletionEnum.deleteNonSharedAssets),
        isEmpty);
    expect(await cleanup(), isEmpty);
    expect(await image.exists(), isTrue);
  });

  test('nothing is deleted while a folder is gone', () async {
    await fixture.entry('Mods/Workshop/1.json', [shown]);
    await fixture.entry('Saves/Saved Objects/Dice.json', [hidden]);
    await fixture.addImage(hidden);
    await fixture.load();
    for (final folder in ['Saves', 'Mods/Workshop']) {
      final directory = Directory(p.join(fixture.root.path, folder));
      final away = await directory.rename('${directory.path}-away');
      expect(await cleanup(), isEmpty);
      expect(fixture.log.last.message, contains('Cleanup failed'));
      await away.rename(directory.path);
    }
  });

  test('nothing is deleted while a hidden file cannot be read', () async {
    await fixture.entry('Mods/Workshop/1.json', [shown]);
    final broken = await fixture.entry('Saves/Saved Objects/Dice.json', []);
    await fixture.addImage(unused);
    final image = await fixture.addImage(shown);
    await broken.writeAsString('{"SaveName":"Cut');
    final mod = (await fixture.load())['1']!;
    expect(await cleanup(), isEmpty);
    expect(fixture.log.last.message, contains('Dice.json'));
    final deletion = fixture.container.read(deleteAssetsProvider.notifier);
    expect(
        await deletion.deleteModAssets(
            mod, PostBackupDeletionEnum.deleteNonSharedAssets),
        isEmpty);
    expect(fixture.log.last.details.values.join(), contains('Dice.json'));
    expect(await image.exists(), isTrue);
    await deletion.getModsSharingAsset(shown, mod.entryKey);
    expect(deletion.canCheckSharing, isFalse);

    await broken.delete();
    expect(await cleanup(), hasLength(1));
  });

  test('complete JSON files of other programs do no harm', () async {
    await fixture.set({
      'ignoredSubfolders': ['Old']
    });
    await fixture.entry('Mods/Workshop/1.json', [shown]);
    final list = fixture.file('Saves/Old/list.json');
    await list.parent.create(recursive: true);
    await list.writeAsString('[1, 2, 3]');
    await fixture.addImage(unused);
    await fixture.load();
    expect(await cleanup(), hasLength(1));
  });

  test('a bulk action reads the hidden entries once, the next one again',
      () async {
    await fixture.entry('Mods/Workshop/1.json', [shown]);
    final mods = await fixture.load();
    final entries = fixture.container.read(hiddenEntriesProvider);
    final first = await entries.scan();
    expect(first.kinds, isEmpty);
    await fixture.entry('Saves/Saved Objects/Dice.json', [shown]);
    final image = await fixture.addImage(shown);
    await fixture.load();
    await fixture.container.read(bulkActionsProvider.notifier).deleteAssetsAllMods(
        [mods['1']!, ...(await fixture.load()).values],
        PostBackupDeletionEnum.deleteNonSharedAssets);
    expect(await image.exists(), isTrue);
    expect((await entries.scan()).kinds.values, [ModTypeEnum.savedObject]);
    expect(File(image.path).existsSync(), isTrue);
  });
}
