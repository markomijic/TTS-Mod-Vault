import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider, existingBackupsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart';
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/logging/log_entry.dart'
    show LogEntry, LogLevel;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/settings/settings_state.dart';
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

/// When the entries of these tests were last updated, in seconds.
const _updated = 1700000000;
final _older = DateTime.fromMillisecondsSinceEpoch((_updated - 60) * 1000);
final _newer = DateTime.fromMillisecondsSinceEpoch((_updated + 60) * 1000);

void main() {
  late ProviderContainer container;
  late Directory root;
  late Directory backups;
  late Directory unsearched;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('vault-bulk-backup-');
    container = ProviderContainer();
    addTearDown(() async {
      container.dispose();
      await Hive.close();
      await root.delete(recursive: true);
    });
    for (final folder in ['Mods/Workshop', 'Mods/Images', 'Saves']) {
      await Directory(p.join(root.path, folder)).create(recursive: true);
    }
    backups = await Directory(p.join(root.path, 'Backups')).create();
    unsearched = await Directory(p.join(root.path, 'Elsewhere')).create();

    Hive.init(p.join(root.path, 'Hive'));
    await container.read(storageProvider).initializeStorage();
    await container.read(backupCacheProvider).initialize();
    final dirs = container.read(directoriesProvider.notifier);
    await dirs.isModsDirectoryValid(p.join(root.path, 'Mods'));
    await dirs.isSavesDirectoryValid(p.join(root.path, 'Saves'));
    dirs.updateBackupsDirectory(backups.path);
    await container.read(modsProvider.future);
  });

  /// An entry with one image that is there, so nothing needs a download.
  Future<File> addMod(String stem,
      {String name = 'Game', bool dated = true}) async {
    await File(p.join(root.path, 'Mods', 'Workshop', '$stem.json'))
        .writeAsString('{"SaveName":"$name",'
            '${dated ? '"EpochTime":$_updated,' : ''}'
            '"FaceURL":"https://example.org/$stem.png"}');
    return File(p.join(
            root.path, 'Mods', 'Images', 'httpsexampleorg${stem}png.png'))
        .writeAsString('image of $stem');
  }

  /// A complete backup, with an image that is no longer among the local files.
  Future<File> addBackup(Directory folder, DateTime modified,
      [String name = 'Game (1).ttsmod', String? json]) async {
    final file = File(p.join(folder.path, name));
    await file.writeAsBytes(ZipEncoder().encode(Archive()
      ..addFile(ArchiveFile.string('Mods/Images/one.png', 'one'))
      ..addFile(ArchiveFile.string('Mods/Images/lost.png', 'lost'))
      ..addFile(ArchiveFile.string(json ?? 'other.json', '{}'))));
    await file.setLastModified(modified);
    return file;
  }

  Future<List<Mod>> load() async {
    await container.read(existingBackupsProvider.notifier).loadExistingBackups();
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    return library.getAllMods()
      ..sort((a, b) => a.jsonFilePath.compareTo(b.jsonFilePath));
  }

  /// A saved object in its own folder, with one image that is there.
  Future<File> addSavedObject(String folder, String stem) async {
    final directory = p.join(root.path, 'Saves', 'Saved Objects', folder);
    await Directory(directory).create(recursive: true);
    await File(p.join(directory, '$stem.json')).writeAsString(
        '{"SaveName":"","FaceURL":"https://example.org/$folder.png"}');
    return File(p.join(
            root.path, 'Mods', 'Images', 'httpsexampleorg${folder}png.png'))
        .writeAsString('image of $folder');
  }

  List<LogEntry> warnings() => [
        for (final entry in container.read(logProvider).entries)
          if (entry.level == LogLevel.warning) entry,
      ];

  List<String> names(File backup) =>
      ZipDecoder().decodeBytes(backup.readAsBytesSync()).map((e) => e.name).toList();

  const newContents = [
    'Mods/Images/httpsexampleorg1png.png',
    'Mods/Workshop/1.json',
  ];

  for (final download in [false, true]) {
    group(download ? 'download and backup:' : 'backup:', () {
      Future<void> run(
        List<Mod> mods,
        BulkBackupBehaviorEnum behavior,
        Directory folder, [
        PostBackupDeletionEnum deletion = PostBackupDeletionEnum.none,
      ]) async {
        final bulk = container.read(bulkActionsProvider.notifier);
        await (download ? bulk.downloadAndBackupAllMods : bulk.backupAllMods)(
            mods, behavior, folder.path, deletion, false);
        expect(container.read(bulkActionsProvider).status,
            BulkActionsStatusEnum.idle);
      }

      for (final (behavior, modified, dated) in [
        (BulkBackupBehaviorEnum.skip, _older, true),
        (BulkBackupBehaviorEnum.skip, _newer, true),
        (BulkBackupBehaviorEnum.replaceIfOutOfDate, _newer, true),
        (BulkBackupBehaviorEnum.replaceIfOutOfDate, _older, false),
      ]) {
        test(
            '${behavior.label} keeps an unknown '
            '${modified == _older ? 'older' : 'newer'} backup and the local '
            'files${dated ? '' : ' of an entry without a date'}', () async {
          final image = await addMod('1', dated: dated);
          final backup = await addBackup(unsearched, modified);
          final before = await backup.readAsBytes();
          final mods = await load();
          expect(mods.single.backup, isNull);
          await run(mods, behavior, unsearched,
              PostBackupDeletionEnum.deleteAllAssets);
          expect(await backup.readAsBytes(), before);
          expect(await image.exists(), isTrue);
          expect(await unsearched.list().length, 1);
        });
      }

      test('a backup behind a linked folder is kept', () async {
        await addMod('1');
        final backup = await addBackup(unsearched, _newer);
        final before = await backup.readAsBytes();
        final link = p.join(backups.path, 'Linked');
        await Link(link).create(unsearched.path);
        final mods = await load();
        expect(mods.single.backup, isNull);
        await run(
            mods, BulkBackupBehaviorEnum.replaceIfOutOfDate, Directory(link));
        expect(await backup.readAsBytes(), before);
      }, skip: Platform.isWindows ? 'Links need special rights' : false);

      test('unknown backups are replaced where the choice says so', () async {
        await addMod('1');
        final backup = await addBackup(unsearched, _older);
        final mods = await load();
        await run(mods, BulkBackupBehaviorEnum.replaceIfOutOfDate, unsearched);
        expect(names(backup), newContents);
        await addBackup(unsearched, _newer);
        await run(mods, BulkBackupBehaviorEnum.replace, unsearched);
        expect(names(backup), newContents);
      });

      test('a backup that became current since the search is kept', () async {
        final image = await addMod('1');
        final backup = await addBackup(backups, _older);
        final mods = await load();
        expect(mods.single.backup, isNotNull);
        await backup.setLastModified(_newer);
        final before = await backup.readAsBytes();
        await run(mods, BulkBackupBehaviorEnum.replaceIfOutOfDate, backups,
            PostBackupDeletionEnum.deleteAllAssets);
        expect(await backup.readAsBytes(), before);
        expect(await image.exists(), isTrue);
      });

      test('a changed size alone means it is not the known backup', () async {
        final image = await addMod('1');
        final backup = await addBackup(backups, _newer);
        final mods = await load();
        await backup.writeAsString('other');
        await backup.setLastModified(_newer);
        await run(mods, BulkBackupBehaviorEnum.skip, backups,
            PostBackupDeletionEnum.deleteAllAssets);
        expect(await backup.readAsString(), 'other');
        expect(await image.exists(), isTrue);
      });

      for (final behavior in [
        BulkBackupBehaviorEnum.replace,
        BulkBackupBehaviorEnum.replaceIfOutOfDate,
      ]) {
        test('${behavior.label} updates a known backup in its own folder',
            () async {
          await addMod('1');
          final backup = await addBackup(backups, _older);
          final mods = await load();
          await run(mods, behavior, unsearched);
          expect(names(backup), newContents);
          expect(await unsearched.list().isEmpty, isTrue);
        });
      }

      test('a backup that is gone since the search is made again', () async {
        final image = await addMod('1');
        final backup = await addBackup(backups, _newer);
        final mods = await load();
        await backup.delete();
        await run(mods, BulkBackupBehaviorEnum.skip, unsearched,
            PostBackupDeletionEnum.deleteAllAssets);
        expect(names(File(p.join(unsearched.path, 'Game (1).ttsmod'))),
            newContents);
        expect(await image.exists(), isFalse);
      });

      test('another name for the backup does not hide a file in its place',
          () async {
        await addMod('piece');
        await addBackup(backups, _older, 'Game.ttsmod');
        final mods = await load();
        expect(mods.single.backup?.filename, 'Game.ttsmod');
        await container.read(settingsProvider.notifier).saveSettings(
            SettingsState.fromJson({'forceBackupJsonFilename': true}));
        final backup = await addBackup(backups, _newer, 'Game (piece).ttsmod');
        final before = await backup.readAsBytes();
        await run(mods, BulkBackupBehaviorEnum.replaceIfOutOfDate, backups);
        expect(await backup.readAsBytes(), before);
      });

      for (final behavior in BulkBackupBehaviorEnum.values) {
        test('${behavior.label} backs up only the first of two equal names',
            () async {
          final first = await addMod('first');
          final second = await addMod('second');
          final mods = await load();
          await run(mods, behavior, backups,
              PostBackupDeletionEnum.deleteAllAssets);
          expect(names(File(p.join(backups.path, 'Game.ttsmod'))),
              contains('Mods/Workshop/first.json'));
          expect(await first.exists(), isFalse);
          expect(await second.exists(), isTrue);
          final warning = warnings().single;
          expect(warning.message, contains('Game (Workshop/first.json)'));
          expect(warning.message, contains('Game (Workshop/second.json)'));
          expect(warning.mod?.path, mods.last.jsonFilePath);
          expect(warning.details.values, contains(mods.first.jsonFilePath));
        });
      }

      for (final behavior in [
        BulkBackupBehaviorEnum.replace,
        BulkBackupBehaviorEnum.replaceIfOutOfDate,
      ]) {
        test('${behavior.label} replaces a backup that two entries match once',
            () async {
          final first = await addMod('first');
          final second = await addMod('second');
          final backup = await addBackup(
              backups, _older, 'Game.ttsmod', 'Mods/Workshop/first.json');
          final mods = await load();
          expect(mods.map((mod) => mod.backup?.filepath),
              [backup.path, backup.path]);
          await run(mods, behavior, backups,
              PostBackupDeletionEnum.deleteAllAssets);
          expect(names(backup), contains('Mods/Workshop/first.json'));
          expect(await first.exists(), isFalse);
          expect(await second.exists(), isTrue);
          expect(warnings().single.message, contains('first.json'));
        });
      }

      test('saved objects with the same name do not share a backup', () async {
        await container.read(settingsProvider.notifier).saveSettings(
            SettingsState.fromJson({'showSavedObjects': true}));
        final first = await addSavedObject('Blue', 'Dice');
        final second = await addSavedObject('Red', 'Dice');
        final mods = await load();
        expect(mods.map((mod) => mod.saveName), ['Dice', 'Dice']);
        await run(mods, BulkBackupBehaviorEnum.replace, backups,
            PostBackupDeletionEnum.deleteAllAssets);
        expect(names(File(p.join(backups.path, 'Dice (saved object).ttsmod'))),
            contains('Saves/Saved Objects/Blue/Dice.json'));
        expect(await first.exists(), isFalse);
        expect(await second.exists(), isTrue);
        final message = warnings().single.message;
        expect(message, contains('Dice (Blue/Dice.json)'));
        expect(message, contains('Dice (Red/Dice.json)'));
        expect(message, contains('rename its JSON file'));
        final later = await load();
        await run([later.last], BulkBackupBehaviorEnum.skip, backups,
            PostBackupDeletionEnum.deleteAllAssets);
        expect(await second.exists(), isTrue);
        expect(warnings().last.message, contains('Dice (Blue/Dice.json)'));
      });

      for (final behavior in BulkBackupBehaviorEnum.values) {
        test('${behavior.label} backs up an entry renamed after a clash',
            () async {
          await addMod('first');
          final second = await addMod('second');
          await run(await load(), BulkBackupBehaviorEnum.replace, backups);
          // Now both entries match the backup of the first.
          final mods = await load();
          final library = container.read(modsProvider.notifier);
          expect(await library.renameMod(mods.last, 'Other'), isTrue);
          final renamed = library
              .getAllMods()
              .singleWhere((mod) => mod.saveName == 'Other');
          expect(renamed.backup, isNull);
          await run([renamed], behavior, backups,
              PostBackupDeletionEnum.deleteAllAssets);
          expect(names(File(p.join(backups.path, 'Game.ttsmod'))),
              contains('Mods/Workshop/first.json'));
          expect(names(File(p.join(backups.path, 'Other.ttsmod'))),
              contains('Mods/Images/httpsexampleorgsecondpng.png'));
          expect(await second.exists(), isFalse);
        });
      }

      test('a link to a backup of this run is replaced, not its target',
          () async {
        await addMod('first');
        await addMod('second', name: 'Other');
        final mods = await load();
        final game = File(p.join(backups.path, 'Game.ttsmod'));
        final other = p.join(backups.path, 'Other.ttsmod');
        await Link(other).create(game.path);
        await run(mods, BulkBackupBehaviorEnum.replace, backups);
        expect(names(game), contains('Mods/Workshop/first.json'));
        expect(names(File(other)), contains('Mods/Workshop/second.json'));
        expect(warnings(), isEmpty);
      }, skip: Platform.isWindows ? 'Links need special rights' : false);

      for (final behavior in BulkBackupBehaviorEnum.values) {
        test('${behavior.label} leaves the backup of another entry alone later',
            () async {
          await addMod('first');
          final second = await addMod('second');
          final backup = await addBackup(
              backups, _older, 'Game.ttsmod', 'Mods/Workshop/first.json');
          final before = await backup.readAsBytes();
          final mods = await load();
          expect(mods.last.backup?.filepath, backup.path);
          // Also when the owner isn't selected.
          await run([mods.last], behavior, backups,
              PostBackupDeletionEnum.deleteAllAssets);
          expect(await backup.readAsBytes(), before);
          expect(await second.exists(), isTrue);
          final warning = warnings().single;
          expect(warning.message, contains('Game (Workshop/first.json)'));
          expect(warning.message, contains('Game (Workshop/second.json)'));
          expect(warning.mod?.path, mods.last.jsonFilePath);
          expect(warning.details.values, contains(mods.first.jsonFilePath));
        });

        test('${behavior.label} keeps a backup that could belong to either',
            () async {
          final first = await addMod('first');
          final second = await addMod('second');
          final backup = await addBackup(backups, _older, 'Game.ttsmod');
          final before = await backup.readAsBytes();
          await run(await load(), behavior, backups,
              PostBackupDeletionEnum.deleteAllAssets);
          expect(await backup.readAsBytes(), before);
          expect(await first.exists(), isTrue);
          expect(await second.exists(), isTrue);
          expect(warnings(), hasLength(2));
        });
      }

      test('the owner of a shared name still updates its backup', () async {
        final first = await addMod('first');
        final second = await addMod('second');
        final backup = await addBackup(
            backups, _older, 'Game.ttsmod', 'Mods/Workshop/first.json');
        final mods = await load();
        await run(mods.reversed.toList(), BulkBackupBehaviorEnum.replace,
            backups, PostBackupDeletionEnum.deleteAllAssets);
        expect(names(backup), [
          'Mods/Images/httpsexampleorgfirstpng.png',
          'Mods/Workshop/first.json',
        ]);
        expect(await first.exists(), isFalse);
        expect(await second.exists(), isTrue);
        expect(warnings(), hasLength(1));
      });

      test('Skip deletes nothing, also with the backup of the owner', () async {
        final first = await addMod('first');
        final second = await addMod('second');
        await addBackup(
            backups, _newer, 'Game.ttsmod', 'Mods/Workshop/first.json');
        await run(await load(), BulkBackupBehaviorEnum.skip, backups,
            PostBackupDeletionEnum.deleteAllAssets);
        expect(await first.exists(), isTrue);
        expect(await second.exists(), isTrue);
      });

      test('a damaged backup with a shared name is kept', () async {
        await addMod('first');
        await addMod('second');
        final backup = File(p.join(backups.path, 'Game.ttsmod'));
        await backup.writeAsString('damaged');
        await run(await load(), BulkBackupBehaviorEnum.replace, backups);
        expect(await backup.readAsString(), 'damaged');
        expect(warnings(), hasLength(2));
      });

      test('with JSON file names on, an older shared backup does not count',
          () async {
        await addMod('first');
        final second = await addMod('second');
        await addBackup(
            backups, _newer, 'Game.ttsmod', 'Mods/Workshop/first.json');
        await container.read(settingsProvider.notifier).saveSettings(
            SettingsState.fromJson({'forceBackupJsonFilename': true}));
        final mods = await load();
        expect(mods.last.backup?.filename, 'Game.ttsmod');
        await run([mods.last], BulkBackupBehaviorEnum.skip, backups,
            PostBackupDeletionEnum.deleteAllAssets);
        expect(await second.exists(), isTrue);
        await run([mods.last], BulkBackupBehaviorEnum.replace, backups);
        expect(names(File(p.join(backups.path, 'Game (second).ttsmod'))),
            contains('Mods/Workshop/second.json'));
      });

      test('a backup stays for an entry that has a new name or is gone',
          () async {
        await addMod('second');
        final backup = await addBackup(
            backups, _older, 'Game.ttsmod', 'Mods/Workshop/first.json');
        final before = await backup.readAsBytes();
        for (final isRenamed in [true, false]) {
          if (isRenamed) await addMod('first', name: 'New');
          final mods = await load();
          final second = mods.singleWhere((mod) => mod.saveName == 'Game');
          for (final behavior in BulkBackupBehaviorEnum.values) {
            await run([second], behavior, backups,
                PostBackupDeletionEnum.deleteAllAssets);
            expect(await backup.readAsBytes(), before);
            expect(warnings().last.message, contains('Workshop/first.json'));
          }
          expect(second.getAllAssets().single.filePath, isNotNull);
          expect(File(second.getAllAssets().single.filePath!).existsSync(),
              isTrue);
          if (isRenamed) {
            await File(p.join(root.path, 'Mods', 'Workshop', 'first.json'))
                .delete();
          }
        }
      });

      test('a backup stays its own when the entry moved to a folder', () async {
        await addMod('second');
        final backup = await addBackup(
            backups, _older, 'Game.ttsmod', 'Mods/Workshop/Sub/second.json');
        await run(await load(), BulkBackupBehaviorEnum.replace, backups);
        expect(names(backup), contains('Mods/Workshop/second.json'));
        expect(warnings(), isEmpty);
      });

      test('a renamed saved object keeps its backup, others do not get it',
          () async {
        await container.read(settingsProvider.notifier).saveSettings(
            SettingsState.fromJson({'showSavedObjects': true}));
        await addSavedObject('Red', 'Dice');
        final backup = await addBackup(backups, _older,
            'Dice (saved object).ttsmod', 'Saves/Saved Objects/Blue/Dice.json');
        final before = await backup.readAsBytes();
        await run(await load(), BulkBackupBehaviorEnum.replace, backups);
        expect(await backup.readAsBytes(), before);
        expect(warnings().single.message, contains('Blue/Dice.json'));

        await backup.delete();
        await addBackup(backups, _older, 'Dice (saved object).ttsmod',
            'Saves/Saved Objects/Red/Cube.json');
        await run(await load(), BulkBackupBehaviorEnum.replace, backups);
        expect(names(backup), contains('Saves/Saved Objects/Red/Dice.json'));
      });

      for (final (first, second) in [
        ('Caf\u00e9', 'Cafe\u0301'),
        ('Game', 'GAME'),
        ('Stra\u00dfe', 'Strasse'),
        ('\u4e2d\u56fd', '\u65e5\u672c'),
      ]) {
        test('the disk tells whether $first and $second share a backup',
            () async {
          await addMod('first', name: first);
          await addMod('second', name: second);
          final backup = await addBackup(
              backups, _older, '$first.ttsmod', 'Mods/Workshop/first.json');
          final before = await backup.readAsBytes();
          final mods = await load();
          final isSame =
              await File(p.join(backups.path, '$second.ttsmod')).exists();
          // Without that, this backup of the second is its own, whatever is in it.
          if (!isSame) await addBackup(backups, _older, '$second.ttsmod');
          await run([mods.last], BulkBackupBehaviorEnum.replace, backups);
          expect(await backup.readAsBytes(), before);
          expect(warnings(), hasLength(isSame ? 1 : 0));
        });
      }

      test('a linked backup is kept too when the names differ only in case',
          () async {
        await addMod('first');
        await addMod('second', name: 'GAME');
        final linked = await addBackup(
            unsearched, _older, 'Game.ttsmod', 'Mods/Workshop/first.json');
        final link = Link(p.join(backups.path, 'Game.ttsmod'));
        await link.create(linked.path);
        final mods = await load();
        final isSame = await File(p.join(backups.path, 'GAME.ttsmod')).exists();
        await run([mods.last], BulkBackupBehaviorEnum.replace, backups);
        expect(await FileSystemEntity.isLink(link.path), isTrue);
        expect(warnings(), hasLength(isSame ? 1 : 0));
      }, skip: Platform.isWindows ? 'Links need special rights' : false);

      test('the owner of a shared saved object still updates its backup',
          () async {
        await container.read(settingsProvider.notifier).saveSettings(
            SettingsState.fromJson({'showSavedObjects': true}));
        await addSavedObject('Blue', 'Dice');
        await addSavedObject('Red', 'Dice');
        // Older Windows versions wrote backslashes.
        final backup = await addBackup(
            backups,
            _older,
            'Dice (saved object).ttsmod',
            r'Saves\Saved Objects\Red\Dice.json');
        final mods = await load();
        await run(mods, BulkBackupBehaviorEnum.replace, backups);
        expect(names(backup), contains('Saves/Saved Objects/Red/Dice.json'));
        expect(warnings().single.message, startsWith('Dice (Blue/Dice.json)'));
      });

      test('names that differ in case only clash where the disk ignores it',
          () async {
        await addMod('first');
        final second = await addMod('second', name: 'GAME');
        final mods = await load();
        await run(mods, BulkBackupBehaviorEnum.replace, backups,
            PostBackupDeletionEnum.deleteAllAssets);
        final written = await backups.list().toList();
        final ignoresCase =
            await File(p.join(root.path, 'mods', 'workshop', 'FIRST.JSON'))
                .exists();
        expect(written, hasLength(ignoresCase ? 1 : 2));
        expect(await second.exists(), ignoresCase);
        expect(warnings(), hasLength(ignoresCase ? 1 : 0));
        expect(names(File(p.join(backups.path, 'Game.ttsmod'))),
            contains('Mods/Workshop/first.json'));
      });

      test('a shared file is in each backup before it is deleted', () async {
        for (final stem in ['1', '2']) {
          await File(p.join(root.path, 'Mods', 'Workshop', '$stem.json'))
              .writeAsString('{"SaveName":"Game $stem","EpochTime":$_updated,'
                  '"FaceURL":"https://example.org/both.png"}');
        }
        final image = File(p.join(
            root.path, 'Mods', 'Images', 'httpsexampleorgbothpng.png'));
        await image.writeAsString('both');
        await run(await load(), BulkBackupBehaviorEnum.replace, backups,
            PostBackupDeletionEnum.deleteAllAssets);
        for (final stem in ['1', '2']) {
          expect(names(File(p.join(backups.path, 'Game $stem ($stem).ttsmod'))),
              contains('Mods/Images/httpsexampleorgbothpng.png'));
        }
        expect(await image.exists(), isFalse);
      });

      test('a shared file stays for an entry without a backup', () async {
        for (final stem in ['1', '2']) {
          await File(p.join(root.path, 'Mods', 'Workshop', '$stem.json'))
              .writeAsString('{"SaveName":"Game $stem","EpochTime":$_updated,'
                  '"FaceURL":"https://example.org/both.png"}');
        }
        final image = File(p.join(
            root.path, 'Mods', 'Images', 'httpsexampleorgbothpng.png'));
        await image.writeAsString('both');
        final mods = await load();
        // A folder in place of the backup lets the first one fail.
        await Directory(p.join(backups.path, 'Game 1 (1).ttsmod', 'x'))
            .create(recursive: true);
        await run(mods, BulkBackupBehaviorEnum.replace, backups,
            PostBackupDeletionEnum.deleteAllAssets);
        expect(names(File(p.join(backups.path, 'Game 2 (2).ttsmod'))),
            contains('Mods/Images/httpsexampleorgbothpng.png'));
        expect(await image.exists(), isTrue);
      });

      test('an entry whose backup failed does not stop the next one', () async {
        final first = await addMod('first');
        final second = await addMod('second');
        final mods = await load();
        await File(mods.first.jsonFilePath).delete();
        await run(mods, BulkBackupBehaviorEnum.replace, backups,
            PostBackupDeletionEnum.deleteAllAssets);
        expect(names(File(p.join(backups.path, 'Game.ttsmod'))),
            contains('Mods/Workshop/second.json'));
        expect(await first.exists(), isTrue);
        expect(await second.exists(), isFalse);
        expect(warnings().where((w) => w.message.contains('first.json')),
            isEmpty);
      });

      test('the next run may replace the backups of the last one', () async {
        await addMod('first');
        final mods = await load();
        final backup = File(p.join(backups.path, 'Game.ttsmod'));
        await run(mods, BulkBackupBehaviorEnum.replace, backups);
        await backup.writeAsString('old');
        await run(mods, BulkBackupBehaviorEnum.replace, backups);
        expect(names(backup), contains('Mods/Workshop/first.json'));
        expect(warnings(), isEmpty);
      });

      test('files only go after a new backup', () async {
        final image = await addMod('1');
        final backup = await addBackup(backups, _newer);
        final before = await backup.readAsBytes();
        for (final behavior in [
          BulkBackupBehaviorEnum.skip,
          BulkBackupBehaviorEnum.replaceIfOutOfDate,
        ]) {
          await run(await load(), behavior, backups,
              PostBackupDeletionEnum.deleteAllAssets);
          expect(await backup.readAsBytes(), before);
          expect(await image.exists(), isTrue);
        }
        await run(await load(), BulkBackupBehaviorEnum.replace, backups,
            PostBackupDeletionEnum.deleteAllAssets);
        expect(names(backup), newContents);
        expect(await image.exists(), isFalse);
      });
    });
  }
}
