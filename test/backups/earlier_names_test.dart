import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show
        backupCacheProvider,
        backupProvider,
        existingBackupsProvider,
        filteredBackupsProvider,
        importBackupProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart';
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/shared/platform/unicode.dart' show composed;

import '../support/library_fixture.dart';

void main() {
  const image = 'https://example.org/a';
  late LibraryFixture fixture;
  late Directory backups;
  setUp(() async {
    fixture = await LibraryFixture.create();
    backups = await Directory(p.join(fixture.root.path, 'Backups')).create();
    fixture.container
        .read(directoriesProvider.notifier)
        .updateBackupsDirectory(backups.path);
  });

  Future<File> addBackup(String name, [List<String> contents = const []]) {
    final archive = Archive();
    for (final entry in contents) {
      archive.addFile(ArchiveFile.string(entry, '{"SaveName":"In backup"}'));
    }
    return File(p.join(backups.path, name))
        .writeAsBytes(ZipEncoder().encode(archive));
  }

  List<String> names() =>
      [for (final file in backups.listSync()) p.basename(file.path)]..sort();

  for (final (name, earlier, current) in [
    (r'The "Big" Game', r'The _ (12).ttsmod', 'The _Big_ Game (12).ttsmod'),
    (r'"Quoted"', r'_ (12).ttsmod', '_Quoted_ (12).ttsmod'),
    (r'A\B', r'A__B (12).ttsmod', 'A_B (12).ttsmod'),
    ('Café', r'Caf_u00e9 (12).ttsmod', 'Café (12).ttsmod'),
    ('A/B', r'A__B (12).ttsmod', 'A_B (12).ttsmod'),
    ('Tom & Jerry', r'Tom _u0026 Jerry (12).ttsmod',
        'Tom & Jerry (12).ttsmod'),
  ]) {
    test('$name keeps the backup that an earlier version made', () async {
      await fixture.entry('Mods/Workshop/12.json', [image], name: name);
      await fixture.addImage(image);
      final old = await addBackup(earlier, ['Mods/Workshop/12.json']);
      var mod = (await fixture.load())['12']!;
      expect(mod.saveName, name);
      expect(mod.backup?.filepath, old.path);
      // A new one has the right name, and comes first from then on.
      final before = await old.readAsBytes();
      await fixture.container.read(backupProvider.notifier).createBackup(mod,
          backupDirectory: backups.path, replaceExisting: true);
      expect(names(), {earlier, current}.toList()..sort());
      expect(await old.readAsBytes(), before);
      mod = (await fixture.load())['12']!;
      expect(mod.backup?.filename, current);
    });
  }

  test('escapes in a name are read, but line breaks stay in one line', () async {
    await fixture.file('Saves/A.json').writeAsString(
        r'{"SaveName":"Caf\u00e9 \"1\\2\" a\/b\nc","EpochTime":1}');
    expect((await fixture.load())['A']!.saveName, r'Café "1\2" a/b\nc');
  });

  test('a name with a line break and a quote also has an earlier one', () async {
    await fixture.file('Mods/Workshop/12.json').writeAsString(
        r'{"SaveName":"A\n\"B\"","EpochTime":1}');
    await addBackup('A_n_ (12).ttsmod');
    expect((await fixture.load())['12']!.backup, isNotNull);
  });

  group('renaming an entry leaves the backup of another one', () {
    test('that is a saved object in another folder', () async {
      await fixture.set({'showSavedObjects': true});
      await fixture.entry('Saves/Saved Objects/A/Dice.json', []);
      await fixture.entry('Saves/Saved Objects/B/Dice.json', []);
      final backup = await addBackup('Dice (saved object).ttsmod', [
        'Saves/Saved Objects/B/Dice.json',
        'Mods/Images/lost.png',
      ]);
      final before = await backup.readAsBytes();
      await fixture.load();
      final first = fixture.library
          .getAllMods()
          .singleWhere((mod) => p.basename(p.dirname(mod.jsonFilePath)) == 'A');
      expect(first.backup, isNotNull);
      expect(await fixture.library.renameMod(first, 'Cube', renameBackup: true),
          isTrue);
      expect(names(), ['Dice (saved object).ttsmod']);
      expect(
          fixture.log.map((entry) => entry.message),
          contains(startsWith(
              'Backup not renamed: Dice (saved object).ttsmod. It could')));

      // Even under the new name, it is the backup of the other one.
      final taken =
          await backup.rename(p.join(backups.path, 'Cube (saved object).ttsmod'));
      final mods = await fixture.load();
      await fixture.container.read(bulkActionsProvider.notifier).backupAllMods(
          [mods['Cube']!],
          BulkBackupBehaviorEnum.replace,
          backups.path,
          PostBackupDeletionEnum.none,
          false);
      expect(await taken.readAsBytes(), before);
    });

    test('that is a mod with the same name', () async {
      await fixture.entry('Mods/Workshop/one.json', [], name: 'Game');
      await fixture.entry('Mods/Workshop/two.json', [], name: 'Game');
      await addBackup('Game.ttsmod', ['Mods/Workshop/two.json']);
      final mods = await fixture.load();
      await fixture.library.renameMod(mods['one']!, 'New', renameBackup: true);
      expect(names(), ['Game.ttsmod']);
      await fixture.library.renameMod(
          fixture.library
              .getAllMods()
              .singleWhere((mod) => mod.jsonFileName == 'two'),
          'Newer',
          renameBackup: true);
      expect(names(), ['Newer.ttsmod']);
    });
  });

  test('two entries with one earlier name do not replace each other', () async {
    // Up to 2.2, both were "The _".
    await fixture.entry('Mods/Workshop/one.json', [], name: 'The "A" Game');
    await fixture.entry('Mods/Workshop/two.json', [], name: 'The "B" Game');
    final old = await addBackup('The _.ttsmod', ['Mods/Workshop/one.json']);
    final before = await old.readAsBytes();
    final mods = await fixture.load();
    await fixture.container.read(bulkActionsProvider.notifier).backupAllMods(
        [mods['two']!, mods['one']!],
        BulkBackupBehaviorEnum.skip,
        backups.path,
        PostBackupDeletionEnum.none,
        false);
    expect(await old.readAsBytes(), before);
    expect(
        fixture.log.where((entry) => entry.message.contains('two.json')),
        isNotEmpty);
  });

  test('a new name that only differs in case renames the backup', () async {
    await fixture.entry('Mods/Workshop/12.json', [], name: 'game');
    await addBackup('game (12).ttsmod');
    final mod = (await fixture.load())['12']!;
    await fixture.library.renameMod(mod, 'GAME', renameBackup: true);
    expect(names(), ['GAME (12).ttsmod']);
    expect((await fixture.load())['12']!.backup?.filename, 'GAME (12).ttsmod');
  });

  test('a backup on an older Mac disk matches a name with accents', () async {
    const separate = 'Cafe\u0301 Z\u030ceton (12).ttsmod';
    expect(composed(separate), 'Café Žeton (12).ttsmod');
    expect(composed('\u30ab\u3099\u30f3\u30bf\u3099\u30e0'), 'ガンダム');
    expect(composed('हिन्दी'), 'हिन्दी');
    await fixture.entry('Mods/Workshop/12.json', [], name: 'Café Žeton');
    await addBackup(separate);
    expect((await fixture.load())['12']!.backup, isNotNull);
  }, testOn: 'mac-os');

  test('one unreadable folder does not hide the other backups', () async {
    await fixture.entry('Mods/Workshop/12.json', [], name: 'Game');
    await addBackup('Game (12).ttsmod');
    final locked = await Directory(p.join(backups.path, 'Locked')).create();
    await Process.run('chmod', ['000', locked.path]);
    addTearDown(() => Process.run('chmod', ['700', locked.path]));
    try {
      locked.listSync();
      return markTestSkipped('This user can read every folder');
    } on FileSystemException {
      // As intended
    }
    expect((await fixture.load())['12']!.backup, isNotNull);
    final line = fixture.log.singleWhere(
        (entry) => entry.message.contains("backup folder can't be read"));
    expect(line.details.values.single, contains('Locked'));
  }, testOn: '!windows');

  group('a backup from folders with other names', () {
    Future<void> import(File backup) => fixture.container
        .read(importBackupProvider.notifier)
        .importBackupFromPath(backup.path);

    test('goes into the folders of now', () async {
      await import(await addBackup('a.ttsmod', [
        'TTS_Mods/Workshop/12.json',
        'TTS_Mods/AssetBundles/a.unity3d',
        'TTS_Mods/Images/a.png',
      ]));
      for (final path in [
        'Mods/Workshop/12.json',
        'Mods/Assetbundles/a.unity3d',
        'Mods/Images/a.png',
      ]) {
        expect(fixture.file(path).existsSync(), isTrue, reason: path);
      }
      final bundles = fixture.file('Mods').parent.path;
      expect(
          Directory(p.join(bundles, 'Mods'))
              .listSync()
              .map((folder) => p.basename(folder.path)),
          contains('Assetbundles'));
    });

    test('also for saves', () async {
      await import(await addBackup('b.ttsmod', ['My saves/Sub/One.json']));
      await import(await addBackup(
          'c.ttsmod', ['My saves/Saved Objects/Two.json']));
      expect(fixture.file('Saves/Sub/One.json').existsSync(), isTrue);
      expect(fixture.file('Saves/Saved Objects/Two.json').existsSync(), isTrue);
    });

    test('and its files are counted', () async {
      await fixture.entry('Mods/Workshop/12.json', [], name: 'Game');
      await addBackup('Game (12).ttsmod', [
        'TTS_Mods/Workshop/12.json',
        'TTS_Mods/AssetBundles/a.unity3d',
        'TTS_Mods/Images/a.png',
      ]);
      // The key from before the count changed.
      final file = File(p.join(backups.path, 'Game (12).ttsmod')).statSync();
      await fixture.container.read(backupCacheProvider).putAll({
        '${p.join(backups.path, 'Game (12).ttsmod')}'
            '|${file.modified.millisecondsSinceEpoch ~/ 1000}|${file.size}': 0,
      });
      expect((await fixture.load())['12']!.backup!.totalAssetCount, 2);
    });

    test('also for a save in a folder named like one for assets', () async {
      await import(await addBackup('f.ttsmod', ['My saves/Images/Three.json']));
      expect(fixture.file('Saves/Images/Three.json').existsSync(), isTrue);
    });

    test('with a colon in a name, where the system allows that', () async {
      await import(await addBackup('e.ttsmod', ['Saves/Game: two.json']));
      expect(fixture.file('Saves/Game: two.json').existsSync(),
          !Platform.isWindows);
    });

    test('but nothing else', () async {
      await import(await addBackup(
          'd.ttsmod', ['Mods/Workshop/12.json', 'Other/run.exe']));
      expect(fixture.file('Mods/Workshop/12.json').existsSync(), isFalse);
      expect(fixture.file('Saves/run.exe').existsSync(), isFalse);
    });
  });

  test('a backup that fits several entries counts as imported', () async {
    await fixture.entry('Mods/Workshop/one.json', [], name: 'Game');
    await fixture.entry('Mods/Workshop/two.json', [], name: 'Game');
    await addBackup('Game.ttsmod');
    await addBackup('Other.ttsmod');
    await fixture.load();
    final shown = {
      for (final backup in fixture.container.read(filteredBackupsProvider))
        backup.filename: backup,
    };
    expect(shown['Game.ttsmod']!.isImported, isTrue);
    expect(shown['Game.ttsmod']!.fitsSeveral, isTrue);
    expect(shown['Game.ttsmod']!.matchingModFilepath, isNull);
    expect(shown['Other.ttsmod']!.isImported, isFalse);
  });

  test('the catalog is empty, not broken, without a backup folder', () async {
    await backups.delete();
    await fixture.load();
    expect(
        fixture.container.read(existingBackupsProvider).backups, isEmpty);
  });
}
