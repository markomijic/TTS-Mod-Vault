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
      [String name = 'Game (1).ttsmod']) async {
    final file = File(p.join(folder.path, name));
    await file.writeAsBytes(ZipEncoder().encode(Archive()
      ..addFile(ArchiveFile.string('Mods/Images/one.png', 'one'))
      ..addFile(ArchiveFile.string('Mods/Images/lost.png', 'lost'))));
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

      for (final behavior in [
        BulkBackupBehaviorEnum.skip,
        BulkBackupBehaviorEnum.replaceIfOutOfDate,
      ]) {
        test('${behavior.label} keeps the backup of an entry with the same name',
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
        });
      }

      test('Skip still cleans up after a backup from the search', () async {
        final image = await addMod('1');
        final backup = await addBackup(backups, _newer);
        final before = await backup.readAsBytes();
        final mods = await load();
        await run(mods, BulkBackupBehaviorEnum.skip, backups,
            PostBackupDeletionEnum.deleteAllAssets);
        expect(await backup.readAsBytes(), before);
        expect(await image.exists(), isFalse);
      });
    });
  }
}
