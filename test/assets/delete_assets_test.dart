import 'package:tts_mod_vault/src/backups/backup_state.dart'
    show BackupOutcome;
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_lists.dart';
import 'package:tts_mod_vault/src/assets/asset_urls.dart' show CachedUrls;
import 'package:tts_mod_vault/src/assets/asset_name.dart';
import 'package:tts_mod_vault/src/assets/asset.dart';
import 'package:tts_mod_vault/src/backups/backup_status.dart';
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart';
import 'package:tts_mod_vault/src/assets/deletion/delete_assets_state.dart';
import 'package:tts_mod_vault/src/assets/asset_type.dart';
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/library/library.dart';
import 'package:tts_mod_vault/src/library/library_state.dart';
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show existingAssetListsProvider, deleteAssetsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;
import 'package:tts_mod_vault/src/storage/storage.dart';

const _url = 'https://example.org/shared.png';

Mod _mod(String name, String path) => Mod(
      modType: ModTypeEnum.mod,
      jsonFilePath: 'Workshop/$name.json',
      jsonFileName: name,
      parentFolderName: 'Workshop',
      saveName: name,
      backupStatus: ExistingBackupStatusEnum.noBackup,
      createdAtTimestamp: 0,
      lastModifiedTimestamp: 0,
      backup: null,
      dateTimeStamp: null,
      imageFilePath: null,
      assetLists: AssetLists(images: [
        Asset(
            url: _url,
            fileExists: true,
            type: AssetTypeEnum.image,
            filePath: path),
      ]),
      assetCount: 1,
      existingAssetCount: 1,
      audioVisibility: AudioAssetVisibility.useGlobalSetting,
      hasAudioAssets: false,
    );

class _Library extends ModsStateNotifier {
  _Library(this.path);
  final String path;
  bool duplicate = false;

  @override
  Future<ModsState> build() async => ModsState(mods: [
        _mod('A', path),
        _mod(duplicate ? 'A' : 'B', path),
      ]);
}

String _key(String stem) =>
    libraryEntryKey(ModTypeEnum.mod, 'Workshop/$stem.json');

class _Storage extends Storage {
  bool unavailable = false;
  bool incomplete = false;
  String otherUrl = _url;

  @override
  Map<String, CachedUrls> getAllCachedUrls() =>
      getCachedUrlsBulk([_key('A'), _key('B')]).cast<String, CachedUrls>();

  @override
  Map<String, CachedUrls?> getCachedUrlsBulk(Iterable<String> entryKeys) {
    if (unavailable) throw StateError('Storage unavailable');
    return {
      for (final name in entryKeys)
        name: name == _key('B') && incomplete
            ? null
            : CachedUrls.of('', {
                (name == _key('A') ? _url : otherUrl): 'FaceURL',
              }),
    };
  }
}

void main() {
  test('Steam aliases match without changing original filename casing', () {
    const old = 'http://cloud-3.steamusercontent.com/ugc/123/Card.PNG';
    const current = 'https://steamusercontent-a.akamaihd.net/ugc/123/card.png';
    expect(assetUrlKey(old), assetUrlKey(current));
    expect(
        getFileNameFromURL(old), 'httpcloud3steamusercontentcomugc123CardPNG');
  });

  late ProviderContainer container;
  late _Storage storage;
  late Mod selected;
  late File image;
  late File bundle;

  setUp(() async {
    storage = _Storage();
    final root = await Directory.systemTemp.createTemp('vault-deletion-');
    addTearDown(() => root.delete(recursive: true));
    final mods = Directory('${root.path}/Mods');
    image = await File('${mods.path}/Images/httpsexampleorgsharedpng.png')
        .create(recursive: true);
    bundle =
        await File('${mods.path}/Assetbundles/httpsexampleorgsharedpng.unity3d')
            .create(recursive: true);
    container = ProviderContainer(overrides: [
      modsProvider.overrideWith(() => _Library(image.path)),
      storageProvider.overrideWithValue(storage),
    ]);
    addTearDown(container.dispose);
    await container
        .read(directoriesProvider.notifier)
        .isModsDirectoryValid(mods.path);
    await container
        .read(existingAssetListsProvider.notifier)
        .loadExistingAssetsLists();
    selected = (await container.read(modsProvider.future)).mods.first;
    expect(container.read(actionInProgressProvider), isFalse);
  });

  Future<List<String>> deleteUnshared() =>
      container.read(deleteAssetsProvider.notifier).deleteModAssets(
            selected,
            PostBackupDeletionEnum.deleteNonSharedAssets,
          );

  test('an all-shared backup leaves other actions available', () async {
    expect(await deleteUnshared(), isEmpty);
    expect(await image.exists(), isTrue);
    expect(container.read(actionInProgressProvider), isFalse);
  });

  test('deleting an image never picks a same-stem bundle', () async {
    storage.otherUrl = 'https://example.org/unrelated.png';
    expect(await deleteUnshared(), ['httpsexampleorgsharedpng']);
    expect(await bundle.exists(), isTrue);
    expect(await image.exists(), isFalse);
  });

  test('case variants of an indexed file need shared deletion consent',
      () async {
    storage.otherUrl = 'https://example.org/shared.PNG';
    await container.read(deleteAssetsProvider.notifier).scanModAssets(selected);
    final scan = container.read(deleteAssetsProvider);
    expect(scan.status, DeleteAssetsStatusEnum.awaitingConfirmation);
    expect(scan.filesToDelete, isEmpty);
    expect(scan.sharedFilesToDelete, hasLength(1));
    expect(scan.sharedAssetInfo!.sharedAssetDetails[_url], [_key('B')]);
  });

  test('explicit shared deletion only removes the confirmed image', () async {
    storage.otherUrl = 'https://example.org/shared.PNG';
    final notifier = container.read(deleteAssetsProvider.notifier);
    await notifier.scanModAssets(selected);
    final deleted = await notifier.executeDelete(includeShared: true);
    expect(deleted, hasLength(1));
    expect(await image.exists(), isFalse);
    expect(await bundle.exists(), isTrue);
    await container.read(modsProvider.notifier).refreshModsWithSharedAssets(
          deleted.toSet(),
          excludeEntryKey: selected.entryKey,
        );
    expect(
        container.read(modsProvider).requireValue.mods.last.existingAssetCount,
        0);
  });

  test('a second matching extension after confirmation prevents deletion',
      () async {
    storage.otherUrl = 'https://example.org/unrelated.png';
    final notifier = container.read(deleteAssetsProvider.notifier);
    await notifier.scanModAssets(selected);
    final duplicate = await File(p.setExtension(image.path, '.jpg')).create();
    expect(await notifier.executeDelete(), isEmpty);
    expect(await image.exists(), isTrue);
    expect(await duplicate.exists(), isTrue);
  });

  test('cleanup respects archive coverage even with a partial file', () async {
    final partial = await File(p.setExtension(image.path, '.part')).create();
    final notifier = container.read(deleteAssetsProvider.notifier);
    Future<List<String>> clean(File archived) =>
        notifier.deleteModAssetsAfterBackup(
          selected,
          PostBackupDeletionEnum.deleteAllAssets,
          backup: BackupOutcome.created({p.normalize(archived.path)}),
        );
    expect(await clean(bundle), isEmpty);
    expect(await image.exists(), isTrue);
    expect(await clean(image), hasLength(1));
    expect(await partial.exists(), isTrue);
    expect(await bundle.exists(), isTrue);
  });

  test('only an explicit bulk skip permits cleanup without fresh coverage',
      () async {
    final notifier = container.read(deleteAssetsProvider.notifier);
    Future<List<String>> clean(BackupOutcome outcome) =>
        notifier.deleteModAssetsAfterBackup(
            selected, PostBackupDeletionEnum.deleteAllAssets,
            backup: outcome);
    for (final outcome in [
      const BackupOutcome.failed(),
      const BackupOutcome.cancelled(),
      const BackupOutcome.created({}),
    ]) {
      expect(await clean(outcome), isEmpty);
      expect(await image.exists(), isTrue);
    }
    expect(await clean(const BackupOutcome.skipped()), hasLength(1));
    expect(await image.exists(), isFalse);
  });

  test('missing ownership data cannot authorize deletion', () async {
    storage.incomplete = true;
    expect(await deleteUnshared(), isEmpty);
    expect(await image.exists(), isTrue);
    expect(container.read(actionInProgressProvider), isFalse);
  });

  test('colliding library names cannot authorize deletion', () async {
    final library = container.read(modsProvider.notifier) as _Library;
    library.duplicate = true;
    await container.refresh(modsProvider.future);
    expect(await deleteUnshared(), isEmpty);
    expect(await image.exists(), isTrue);
  });

  test('a failed ownership scan releases the action gate and allows retry',
      () async {
    storage.unavailable = true;
    await expectLater(deleteUnshared(), throwsStateError);
    expect(container.read(actionInProgressProvider), isFalse);
    storage.unavailable = false;
    expect(await deleteUnshared(), isEmpty);
    expect(container.read(actionInProgressProvider), isFalse);
  });
}
