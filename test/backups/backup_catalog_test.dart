import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/backups/catalog/existing_backups.dart';
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart';
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show
        backupCacheProvider,
        existingBackupsProvider,
        backupSortAndFilterProvider,
        filteredBackupsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;
import 'package:tts_mod_vault/src/settings/settings_state.dart';

/// Makes a junction on Windows, because links need special rights there.
Future<void> _linkFolder(String link, String target) async {
  if (Platform.isWindows) {
    final result =
        await Process.run('cmd', ['/c', 'mklink', '/J', link, target]);
    expect(result.exitCode, 0, reason: '${result.stderr}');
  } else {
    await Link(link).create(target);
  }
}

void main() {
  late ProviderContainer container;
  late Directory root;
  late Directory backups;
  late ExistingBackupsStateNotifier catalog;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('vault-catalog-');
    container = ProviderContainer();
    addTearDown(() async {
      container.dispose();
      await Hive.close();
      await root.delete(recursive: true);
    });
    Hive.init(root.path);
    await container.read(storageProvider).initializeStorage();
    await container.read(backupCacheProvider).initialize();
    backups = await Directory(p.join(root.path, 'Backups')).create();
    container
        .read(directoriesProvider.notifier)
        .updateBackupsDirectory(backups.path);
    await container.read(modsProvider.future);
    catalog = container.read(existingBackupsProvider.notifier);
  });

  Future<ExistingBackup> add(String folder, int day,
      [String name = 'Game.ttsmod']) async {
    final file =
        await File(p.join(backups.path, folder, name)).create(recursive: true);
    final archive = Archive()
      ..addFile(ArchiveFile.string('Mods/Workshop/piece.json', '{}'));
    await file.writeAsBytes(ZipEncoder().encode(archive));
    await file.setLastModified(DateTime.utc(2025, 1, day));
    final stat = await file.stat();
    final backup = ExistingBackup(
      filename: name,
      filepath: file.path,
      parentFolderName: folder,
      lastModifiedTimestamp: stat.modified.millisecondsSinceEpoch ~/ 1000,
      totalAssetCount: 0,
      fileSize: stat.size,
    );
    catalog.addBackup(backup);
    return backup;
  }

  Future<Mod> addMod(String stem) async {
    final file = await File(p.join(root.path, 'Mods', 'Workshop', '$stem.json'))
        .create(recursive: true);
    await file.writeAsString('{"SaveName":"Game"}');
    await container
        .read(modsProvider.notifier)
        .addSingleMod(file.path, ModTypeEnum.mod);
    return container.read(modsProvider).requireValue.mods.last;
  }

  List<String> paths() => container
      .read(existingBackupsProvider)
      .backups
      .map((b) => p.normalize(b.filepath))
      .toList();

  test('live path updates agree with a recursive scan', () async {
    final first = await add('A', 1);
    final second = await add('B', 2);
    expect(paths(), unorderedEquals([first.filepath, second.filepath]));
    expect(
        container.read(backupSortAndFilterProvider).backupFolders, {'A', 'B'});
    final game = await addMod('piece');
    expect(catalog.getBackupByMod(game)?.filepath, second.filepath);
    final overwritten = await add('A', 3);
    catalog.addBackup(overwritten.copyWith(
        filepath: p.join(backups.path, 'A', '.', 'Game.ttsmod')));
    expect(paths(), unorderedEquals([first.filepath, second.filepath]));
    expect(catalog.getBackupByMod(game)?.filepath, first.filepath);
    await catalog.loadExistingBackups();
    expect(paths(), unorderedEquals([first.filepath, second.filepath]));
    expect(catalog.getBackupByMod(game)?.filepath, first.filepath);
    final renamed = await catalog.renameBackupFile(first, 'Other.ttsmod');
    expect(renamed, isNotNull);
    expect(catalog.getBackupByMod(game)?.filepath, second.filepath);
    await catalog.deleteBackup(second);
    expect(paths(), [renamed!.filepath]);
    expect(container.read(backupSortAndFilterProvider).backupFolders, {'A'});
    final live = paths();
    await catalog.loadExistingBackups();
    expect(paths(), live);
    await catalog.deleteBackup(renamed);
    expect(container.read(backupSortAndFilterProvider).backupFolders, isEmpty);
  });

  test('a scan covers subfolders at any depth but not linked folders', () async {
    final direct = await add('.', 1, 'Direct.ttsmod');
    final deep = await add(p.join('A', 'B', 'C', 'D', 'E'), 2);
    final outside = await Directory(p.join(root.path, 'Outside')).create();
    await File(p.join(outside.path, 'Hidden.ttsmod')).create();
    for (final (name, target) in [
      ('Shortcut', outside.path),
      ('Folder.ttsmod', outside.path),
      ('Loop', backups.path),
    ]) {
      await _linkFolder(p.join(backups.path, 'A', name), target);
    }
    await catalog.loadExistingBackups();
    expect(paths(),
        unorderedEquals([p.normalize(direct.filepath), deep.filepath]));
  });

  test('a scan finds linked backup files, and ignores broken links', () async {
    final elsewhere = await File(p.join(root.path, 'Elsewhere', 'Game.ttsmod'))
        .create(recursive: true);
    await elsewhere.writeAsBytes(ZipEncoder().encode(Archive()
      ..addFile(ArchiveFile.string('Mods/Workshop/piece.json', '{}'))));
    final linked = p.join(backups.path, 'Linked.TTSMOD');
    await Link(linked).create(elsewhere.path);
    await Link(p.join(backups.path, 'Broken.ttsmod'))
        .create(p.join(root.path, 'Missing.ttsmod'));
    await catalog.loadExistingBackups();
    expect(paths(), [linked]);
    final backup = container.read(existingBackupsProvider).backups.single;
    expect(backup.fileSize, await elsewhere.length());
  }, skip: Platform.isWindows ? 'Links to files need special rights' : false);

  test('the backup folder can be a link', () async {
    await add(p.join('A', 'B'), 1);
    final link = p.join(root.path, 'Link to backups');
    await _linkFolder(link, backups.path);
    container.read(directoriesProvider.notifier).updateBackupsDirectory(link);
    await catalog.loadExistingBackups();
    expect(paths(), [p.join(link, 'A', 'B', 'Game.ttsmod')]);
  });

  test('a tied match is stable across rescans and deleting it falls back',
      () async {
    final other = await add('B', 1);
    final winner = await add('A', 1);
    final game = await addMod('piece');
    expect(game.backup?.filepath, winner.filepath);
    await catalog.loadExistingBackups();
    expect(catalog.getBackupByMod(game)?.filepath, winner.filepath);
    await catalog.deleteBackup(winner);
    final remaining = container.read(modsProvider).requireValue.mods.single;
    expect(remaining.backup?.filepath, other.filepath);
    expect(container.read(filteredBackupsProvider).single.matchingModFilepath,
        game.jsonFilePath);
  });

  test('a rename collision leaves both files untouched', () async {
    final first = await add('A', 1);
    final other = await add('A', 2, 'Taken.ttsmod');
    expect(await catalog.renameBackupFile(first, other.filename), isNull);
    expect(paths(), unorderedEquals([first.filepath, other.filepath]));
    expect(await File(first.filepath).exists(), isTrue);
    expect(await File(other.filepath).exists(), isTrue);
  });

  test('forced Workshop names take precedence with standard fallback',
      () async {
    final game = await addMod('piece');
    await container.read(settingsProvider.notifier).saveSettings(
          SettingsState.fromJson({'forceBackupJsonFilename': true}),
        );
    final standard = await add('A', 3);
    expect(catalog.getBackupByMod(game)?.filepath, standard.filepath);
    final forced = await add('B', 1, 'Game (piece).ttsmod');
    expect(catalog.getBackupByMod(game)?.filepath, forced.filepath);
    await catalog.deleteBackup(forced);
    expect(catalog.getBackupByMod(game)?.filepath, standard.filepath);
  });

  test('a lookup does not mutate the catalog or redirect ambiguous restores',
      () async {
    final game = await addMod('piece');
    final file = await add('A', 1);
    final before = container.read(existingBackupsProvider);
    expect(catalog.getBackupByMod(game)?.filepath, file.filepath);
    expect(container.read(existingBackupsProvider), same(before));
    await container.read(modsProvider.notifier).updateModBackup(game);
    expect(container.read(filteredBackupsProvider).single.matchingModFilepath,
        game.jsonFilePath);
    await addMod('other');
    expect(container.read(filteredBackupsProvider).single.matchingModFilepath,
        isNull);
    await catalog.deleteBackup(file);
    expect(container.read(modsProvider).requireValue.mods.map((m) => m.backup),
        everyElement(isNull));
  });
}
