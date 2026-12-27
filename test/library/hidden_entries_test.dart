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
