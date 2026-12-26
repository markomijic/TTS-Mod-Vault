import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/assets/asset_index.dart'
    show ExistingAssetsNotifier;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show existingAssetListsProvider;
import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart';
import 'package:tts_mod_vault/src/library/library.dart' show ModsStateNotifier;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

/// Something that no action expects to fail.
class _Library extends ModsStateNotifier {
  var failsToRefresh = false;
  var failsAfterBackup = false;

  @override
  void setSelectedMod(Mod mod) {
    if (mod.saveName == 'Bad') throw StateError('Out of cards');
    super.setSelectedMod(mod);
  }

  @override
  Future<Mod> updateModBackup(Mod mod) async {
    if (failsAfterBackup) throw StateError('No dice');
    return super.updateModBackup(mod);
  }

  @override
  Future<void> refreshModsWithSharedAssets(Set<String> affectedFilenames,
      {String? excludeEntryKey}) async {
    if (failsToRefresh) throw StateError('No table');
  }
}

class _AssetIndex extends ExistingAssetsNotifier {
  _AssetIndex(super.ref);

  var failsToList = false;

  @override
  Future<void> setExistingAssetsListByType(AssetTypeEnum type) async {
    if (failsToList) throw StateError('No drive');
    await super.setExistingAssetsListByType(type);
  }
}

void main() {
  late ProviderContainer container;
  late Directory root;
  late Directory backups;
  late List<Mod> mods;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('vault-bulk-failure-');
    container = ProviderContainer(overrides: [
      modsProvider.overrideWith(_Library.new),
      existingAssetListsProvider.overrideWith(_AssetIndex.new),
    ]);
    addTearDown(() async {
      container.dispose();
      await Hive.close();
      await root.delete(recursive: true);
    });
    for (final folder in ['Mods/Workshop', 'Mods/Images', 'Saves']) {
      await Directory(p.join(root.path, folder)).create(recursive: true);
    }
    backups = await Directory(p.join(root.path, 'Backups')).create();
    // The one in the middle fails.
    for (final (stem, name) in [('1', 'First'), ('2', 'Bad'), ('3', 'Last')]) {
      await File(p.join(root.path, 'Mods', 'Workshop', '$stem.json'))
          .writeAsString('{"SaveName":"$name","EpochTime":1700000000,'
              '"FaceURL":"https://example.org/$stem.png"}');
      await File(p.join(
              root.path, 'Mods', 'Images', 'httpsexampleorg${stem}png.png'))
          .writeAsString(name);
    }
    Hive.init(p.join(root.path, 'Hive'));
    await container.read(storageProvider).initializeStorage();
    await container.read(backupCacheProvider).initialize();
    final dirs = container.read(directoriesProvider.notifier);
    await dirs.isModsDirectoryValid(p.join(root.path, 'Mods'));
    await dirs.isSavesDirectoryValid(p.join(root.path, 'Saves'));
    dirs.updateBackupsDirectory(backups.path);
    await container.read(modsProvider.future);
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    mods = library.getAllMods()
      ..sort((a, b) => a.jsonFilePath.compareTo(b.jsonFilePath));
    container.read(logProvider.notifier).clear();
  });

  List<String> lines() => [
        for (final entry in container.read(logProvider).entries)
          '${entry.level.name}: ${entry.message}',
      ];

  Future<int> images() =>
      Directory(p.join(root.path, 'Mods', 'Images')).list().length;

  void expectReady() {
    expect(container.read(bulkActionsProvider).status,
        BulkActionsStatusEnum.idle);
    expect(container.read(actionInProgressProvider), isFalse);
  }

  test('a download goes on after a mod that fails', () async {
    final results =
        await container.read(bulkActionsProvider.notifier).downloadAllMods(mods);
    expect(results.map((result) => result.modName), ['First', 'Last']);
    expect(lines(), [
      'info: Bulk download started: 3 mods',
      'error: Bulk download failed for Bad: Out of cards',
      'warning: Bulk download finished: 2 of 3 mods done, '
          '0 files downloaded, 1 mod failed',
    ]);
    expectReady();
  });

  for (final download in [false, true]) {
    test('a ${download ? 'download and ' : ''}backup keeps the files of a mod '
        'that fails', () async {
      final bulk = container.read(bulkActionsProvider.notifier);
      await (download ? bulk.downloadAndBackupAllMods : bulk.backupAllMods)(
          mods,
          BulkBackupBehaviorEnum.replace,
          backups.path,
          PostBackupDeletionEnum.deleteAllAssets,
          false);
      expect(await backups.list().length, 2);
      expect(await images(), 1);
      expect(
          lines()[1],
          'error: Bulk ${download ? 'download and ' : ''}backup failed for Bad: '
          'Out of cards');
      expect(lines().last, contains('2 of 3 mods backed up'));
      expect(lines().last, startsWith('warning: '));
      expectReady();
    });
  }

  test('an error right after a backup keeps the files', () async {
    (container.read(modsProvider.notifier) as _Library).failsAfterBackup = true;
    await container.read(bulkActionsProvider.notifier).backupAllMods(
        [mods.first],
        BulkBackupBehaviorEnum.replace,
        backups.path,
        PostBackupDeletionEnum.deleteAllAssets,
        false);
    expect(await backups.list().length, 1);
    expect(await images(), 3);
    expect(lines().last,
        'warning: Bulk backup finished: 1 of 1 mod backed up, 1 mod failed');
    expectReady();
  });

  test('deleted files count, also when their folder cannot be listed again',
      () async {
    (container.read(existingAssetListsProvider.notifier) as _AssetIndex)
        .failsToList = true;
    await container.read(bulkActionsProvider.notifier).deleteAssetsAllMods(
        [mods.first], PostBackupDeletionEnum.deleteAllAssets);
    expect(await images(), 2);
    expect(lines().sublist(1), [
      'error: The list of asset files may be out of date. Refresh the library: No drive',
      'warning: Bulk asset deletion finished: 1 file of 1 mod deleted, '
          '1 problem',
    ]);
    expectReady();
  });

  test('a deletion goes on, also when the library cannot be refreshed',
      () async {
    (container.read(modsProvider.notifier) as _Library).failsToRefresh = true;
    await container
        .read(bulkActionsProvider.notifier)
        .deleteAssetsAllMods(mods, PostBackupDeletionEnum.deleteAllAssets);
    expect(await images(), 1);
    expect(lines(), [
      'info: Bulk asset deletion started: 3 mods',
      'error: Bulk asset deletion failed for Bad: Out of cards',
      'error: The file counts of other mods may be out of date. Refresh the library: '
          'No table',
      'warning: Bulk asset deletion finished: 2 files of 3 mods deleted, '
          '1 mod failed',
    ]);
    expectReady();
  });
}
