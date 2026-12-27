import 'package:tts_mod_vault/src/backups/backup_state.dart'
    show BackupOutcome;
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_lists.dart';
import 'package:tts_mod_vault/src/assets/asset_urls.dart' show EntryUrls;
import 'package:tts_mod_vault/src/assets/asset_name.dart';
import 'package:tts_mod_vault/src/assets/deletion/asset_deletion.dart'
    show deletePlannedAssets;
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
    show libraryUrlsProvider, modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/library/library_urls.dart';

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

class _Urls extends LibraryUrls {
  bool unavailable = false;
  bool incomplete = false;
  String otherUrl = _url;

  @override
  Map<String, EntryUrls> get all {
    if (unavailable) throw StateError('URLs unavailable');
    return {
      _key('A'): EntryUrls.of('', {_url: 'FaceURL'}),
      if (!incomplete) _key('B'): EntryUrls.of('', {otherUrl: 'FaceURL'}),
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
  late _Urls urls;
  late Mod selected;
  late File image;
  late File bundle;

  setUp(() async {
    urls = _Urls();
    final root = await Directory.systemTemp.createTemp('vault-deletion-');
    addTearDown(() => root.delete(recursive: true));
    final mods = Directory('${root.path}/Mods');
    await Directory('${mods.path}/Workshop').create(recursive: true);
    image = await File('${mods.path}/Images/httpsexampleorgsharedpng.png')
        .create(recursive: true);
    bundle =
        await File('${mods.path}/Assetbundles/httpsexampleorgsharedpng.unity3d')
            .create(recursive: true);
    container = ProviderContainer(overrides: [
      modsProvider.overrideWith(() => _Library(image.path)),
      libraryUrlsProvider.overrideWithValue(urls),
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
    urls.otherUrl = 'https://example.org/unrelated.png';
    expect(await deleteUnshared(), ['httpsexampleorgsharedpng']);
    expect(await bundle.exists(), isTrue);
    expect(await image.exists(), isFalse);
  });

  test('case variants of an indexed file need shared deletion consent',
      () async {
    urls.otherUrl = 'https://example.org/shared.PNG';
    await container.read(deleteAssetsProvider.notifier).scanModAssets(selected);
    final scan = container.read(deleteAssetsProvider);
    expect(scan.status, DeleteAssetsStatusEnum.awaitingConfirmation);
    expect(scan.filesToDelete, isEmpty);
    expect(scan.sharedFilesToDelete, hasLength(1));
    expect(scan.sharedAssetInfo!.sharedAssetDetails[_url], [_key('B')]);
  });

  test('explicit shared deletion only removes the confirmed image', () async {
    urls.otherUrl = 'https://example.org/shared.PNG';
    final notifier = container.read(deleteAssetsProvider.notifier);
    await notifier.scanModAssets(selected);
    final deleted = await notifier.executeDelete(selected, includeShared: true);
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
    urls.otherUrl = 'https://example.org/unrelated.png';
    final notifier = container.read(deleteAssetsProvider.notifier);
    await notifier.scanModAssets(selected);
    final duplicate = await File(p.setExtension(image.path, '.jpg')).create();
    expect(await notifier.executeDelete(selected), isEmpty);
    expect(await image.exists(), isTrue);
    expect(await duplicate.exists(), isTrue);
  });

  test('files under both Steam names go together', () async {
    const steam = 'https://steamusercontent-a.akamaihd.net/ugc/1/A/';
    final folder = image.parent;
    Future<List<File>> files(List<String> contents) async => [
          for (final (index, prefix) in [
            'httpssteamusercontentaakamaihdnet',
            'httpcloud3steamusercontentcom',
          ].indexed)
            await File(p.join(folder.path, '${prefix}ugc1A.png'))
                .writeAsString(contents[index]),
        ];
    Future<List<String>> delete(File known,
            {Set<String>? archived, Map<String, String>? failures}) =>
        deletePlannedAssets([
          Asset(
              url: steam,
              fileExists: true,
              type: AssetTypeEnum.image,
              filePath: known.path),
        ], {
          AssetTypeEnum.image: folder.path
        }, archivedPaths: archived, failures: failures);

    var both = await files(['same', 'same']);
    expect(await delete(both[0]), hasLength(1));
    expect(both.where((file) => file.existsSync()), isEmpty);

    // Only what a backup has may go after it.
    both = await files(['same', 'same']);
    await delete(both[1], archived: {p.normalize(both[1].path)});
    expect(both.where((file) => file.existsSync()), isEmpty);
    both = await files(['this', 'that']);
    await delete(both[1], archived: {p.normalize(both[1].path)});
    expect([for (final file in both) file.existsSync()], [true, false]);

    // Two files with one name stay a reason to stop.
    both = await files(['same', 'same']);
    await File(p.setExtension(both[0].path, '.jpg')).create();
    final failures = <String, String>{};
    expect(await delete(both[0], failures: failures), isEmpty);
    expect(failures, hasLength(1));
    expect(both.every((file) => file.existsSync()), isTrue);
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

  test('only a new backup permits cleanup',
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
    expect(await clean(BackupOutcome.created({p.normalize(image.path)})),
        hasLength(1));
    expect(await image.exists(), isFalse);
  });

  test('missing ownership data cannot authorize deletion', () async {
    urls.incomplete = true;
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
    urls.unavailable = true;
    await expectLater(deleteUnshared(), throwsStateError);
    expect(container.read(actionInProgressProvider), isFalse);
    urls.unavailable = false;
    expect(await deleteUnshared(), isEmpty);
    expect(container.read(actionInProgressProvider), isFalse);
  });
}
