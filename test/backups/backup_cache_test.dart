import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider, existingBackupsProvider;
import 'package:tts_mod_vault/src/backups/catalog/backup_cache.dart';
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

class _FullDisk extends BackupCache {
  @override
  Future<void> putAll(Map<String, int> entries) async =>
      throw const FileSystemException('No space left on device');
}

void main() {
  late Directory root;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('vault-cache-');
    addTearDown(() async {
      await Hive.close();
      await root.delete(recursive: true);
    });
    Hive.init(root.path);
  });

  Future<BackupCache> open() async {
    final cache = BackupCache();
    await cache.initialize();
    return cache;
  }

  test('counts for long paths in any script survive a restart', () async {
    final keys = [
      for (final name in [
        'Game', 'Ж' * 120, '游戏' * 40, 'é' * 200, 'a' * 400, 'Ж' * 400, //
        // Keys around the limit of 255 bytes
        for (var length = 230; length < 250; length++) 'a' * length,
      ])
        BackupCache.cacheKey('/b/$name.ttsmod', 1700000000, 5),
    ];
    expect(keys.toSet(), hasLength(keys.length));
    expect(keys.first, '2|/b/Game.ttsmod|1700000000|5');
    final counts = {for (final (index, key) in keys.indexed) key: index};
    await (await open()).putAll(counts);
    await Hive.close();
    expect((await open()).getAll(), counts);
  });

  test('a long key still changes with the path, time and size', () {
    final name = 'Ж' * 300;
    expect(
        {
          BackupCache.cacheKey(name, 1, 2),
          BackupCache.cacheKey('${name}x', 1, 2),
          BackupCache.cacheKey(name, 2, 2),
          BackupCache.cacheKey(name, 1, 3),
        },
        hasLength(4));
  });

  test('a cache damaged by an earlier version is made again', () async {
    // How earlier versions stored the count of such a backup
    final box = await Hive.openBox<int>('BackupCache');
    await box.put('/b/${'Ж' * 120}.ttsmod|1700000000|5', 3);
    await Hive.close();
    await expectLater(Hive.openBox<int>('BackupCache'), throwsA(anything));

    final cache = await open();
    expect(cache.getAll(), isEmpty);
    await cache.put('a|1|2', 4);
    await Hive.close();
    expect((await open()).getAll(), {'a|1|2': 4});
  });

  test('a cache that is in use is not deleted', () async {
    await (await open()).put('a|1|2', 3);
    await Hive.close();
    // Opening fails the same way as with the lock of another copy of the app.
    final lock = File(p.join(root.path, 'backupcache.lock'));
    if (await lock.exists()) await lock.delete();
    await Directory(lock.path).create();
    await expectLater(open(), throwsA(isA<FileSystemException>()));
    await Directory(lock.path).delete();
    expect((await open()).getAll(), {'a|1|2': 3});
  });

  for (final (name, cache) in [
    ('a long name', BackupCache.new),
    ('a cache that cannot be written', _FullDisk.new),
  ]) {
    test('$name does not hide the backups', () async {
      final container = ProviderContainer(
          overrides: [backupCacheProvider.overrideWith((ref) => cache())]);
      addTearDown(container.dispose);
      await container.read(storageProvider).initializeStorage();
      await container.read(backupCacheProvider).initialize();
      // Together over 255 characters, with each name short enough for a file
      final folder = await Directory(
              p.join(root.path, 'Backups', 'Ж' * 100, 'Ж' * 100, 'Ж' * 60))
          .create(recursive: true);
      final archive = ZipEncoder().encode(Archive()
        ..addFile(ArchiveFile.string('Mods/Images/a.png', 'x')));
      final paths = [
        for (final name in ['Game', 'Ж' * 100])
          p.join(folder.path, '$name.ttsmod'),
      ];
      for (final path in paths) {
        await File(path).writeAsBytes(archive);
      }
      container
          .read(directoriesProvider.notifier)
          .updateBackupsDirectory(p.join(root.path, 'Backups'));
      for (var scan = 0; scan < 2; scan++) {
        await container
            .read(existingBackupsProvider.notifier)
            .loadExistingBackups();
        final backups = container.read(existingBackupsProvider).backups;
        expect(backups.map((b) => b.filepath), unorderedEquals(paths));
        expect(backups.map((b) => b.totalAssetCount), [1, 1]);
      }
    });
  }
}
