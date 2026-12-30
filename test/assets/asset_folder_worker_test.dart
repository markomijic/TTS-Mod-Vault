import 'dart:io';
import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset.dart';
import 'package:tts_mod_vault/src/assets/asset_file_map.dart';
import 'package:tts_mod_vault/src/assets/asset_folder_worker.dart';
import 'package:tts_mod_vault/src/assets/asset_index.dart';
import 'package:tts_mod_vault/src/assets/asset_index_state.dart';
import 'package:tts_mod_vault/src/assets/asset_lists.dart';
import 'package:tts_mod_vault/src/assets/asset_type.dart';
import 'package:tts_mod_vault/src/assets/asset_urls.dart';
import 'package:tts_mod_vault/src/backups/backup_state.dart';
import 'package:tts_mod_vault/src/backups/backup_status.dart';
import 'package:tts_mod_vault/src/backups/creation/backup_lookup.dart';
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart';
import 'package:tts_mod_vault/src/library/mod.dart';

const _urls = {
  'https://example.org/one.png': 'FaceURL',
  'https://example.org/two.png': 'DiffuseURL',
  'https://example.org/one.obj': 'MeshURL',
  'https://example.org/one.mp3': 'Item1',
  'https://example.org/two.mp3': 'Item1',
  'https://example.org/one.pdf': 'PDFUrl',
  'https://example.org/other': 'Unknown',
};

class _CannotBeSent extends ExistingAssetsListsState {
  _CannotBeSent(ExistingAssetsListsState files, this.port)
      : super(
          assetBundles: files.assetBundles,
          audio: files.audio,
          images: files.images,
          models: files.models,
          pdf: files.pdf,
        );
  final ReceivePort port;
}

void main() {
  late Directory root;
  String folder(AssetTypeEnum type) => p.join(root.path, type.name);

  setUp(() async {
    root = await Directory.systemTemp.createTemp('vault-worker-');
    addTearDown(() => root.delete(recursive: true));
    for (final type in AssetTypeEnum.values) {
      await Directory(folder(type)).create();
    }
    await File(p.join(folder(AssetTypeEnum.image), 'httpsexampleorgonepng.png'))
        .create();
    await File(p.join(folder(AssetTypeEnum.audio), 'httpsexampleorgtwomp3.mp3'))
        .create();
  });

  Future<AssetSummary> summarize(List<EntryUrls> entries) async {
    final results = await Future.wait([
      for (final type in AssetTypeEnum.values)
        AssetFolderWorker(type, folder(type)).find(entries),
    ]);
    AssetFileMap of(AssetTypeEnum type) => results[type.index].files;
    return AssetSummary(
        ExistingAssetsListsState(
          assetBundles: of(AssetTypeEnum.assetBundle),
          audio: of(AssetTypeEnum.audio),
          images: of(AssetTypeEnum.image),
          models: of(AssetTypeEnum.model),
          pdf: of(AssetTypeEnum.pdf),
        ),
        results);
  }

  List<Object?> show(Asset a) => [a.url, a.fileExists, a.type, a.filePath];

  test('counts and lists agree with those of a single entry', () async {
    final entries = [EntryUrls.of('1', _urls), EntryUrls.of('2', {})];
    final summary = await summarize(entries);
    final files = summary.files;

    for (final global in [false, true]) {
      for (final choice in AudioAssetVisibility.values) {
        final ignoreAudio = switch (choice) {
          AudioAssetVisibility.alwaysShow => false,
          AudioAssetVisibility.alwaysHide => true,
          AudioAssetVisibility.useGlobalSetting => global,
        };
        for (final (index, entry) in entries.indexed) {
          final (expected, count, existing, hasAudio) = buildAssetListsFromUrls(
            entry.toMap(),
            files.assetBundles,
            files.audio,
            files.images,
            files.models,
            files.pdf,
            global,
            'entry',
            {'entry': choice},
          );
          final counted = summary.of(index, ignoreAudio: ignoreAudio);
          expect((counted.count, counted.existing, counted.hasAudio),
              (count, existing, hasAudio));
          final lists = AssetLists.onDemand(entry, files,
              ignoreAudio: ignoreAudio, filledTypes: counted.filledTypes);
          for (final type in AssetTypeEnum.values) {
            expect(lists.hasType(type), expected.hasType(type));
            expect(lists.ofType(type).map(show), expected.ofType(type).map(show));
          }
        }
      }
    }
    expect(summary.of(0, ignoreAudio: false).count, 6);
    expect(summary.of(0, ignoreAudio: false).existing, 2);
  });

  test('a folder that cannot be listed is a failure, not an empty folder',
      () async {
    final unreadable = folder(AssetTypeEnum.image);
    await Process.run('chmod', ['000', unreadable]);
    addTearDown(() => Process.run('chmod', ['700', unreadable]));
    // An administrator can read it regardless.
    var readable = true;
    try {
      Directory(unreadable).listSync();
    } on FileSystemException {
      readable = false;
    }
    if (readable) return markTestSkipped('This user can read every folder');
    final result =
        await AssetFolderWorker(AssetTypeEnum.image, unreadable).find([]);
    expect(result.files, isEmpty);
    expect(result.failure, contains(unreadable));
  }, skip: Platform.isWindows);

  test('a file in place of a folder has no files', () async {
    final file = await File(p.join(root.path, 'file')).create();
    final result =
        await AssetFolderWorker(AssetTypeEnum.image, file.path).find([]);
    expect(result.files, isEmpty);
    expect(result.failure, isNull);
  });

  test('a cancelled worker fails instead of waiting', () async {
    final early = AssetFolderWorker(
        AssetTypeEnum.image, folder(AssetTypeEnum.image))
      ..cancel();
    await expectLater(early.find([]), throwsStateError);

    final late =
        AssetFolderWorker(AssetTypeEnum.image, folder(AssetTypeEnum.image));
    await Future<void>.delayed(const Duration(milliseconds: 200));
    late.cancel();
    await expectLater(late.find([]).timeout(const Duration(seconds: 10)),
        throwsStateError);
  });

  test('a cancelled worker closes the folder it was listing', () async {
    final large = folder(AssetTypeEnum.model);
    for (var i = 0; i < 20000; i++) {
      File(p.join(large, 'file $i')).createSync();
    }
    int open() => Directory('/proc/self/fd').listSync().where((entry) {
          try {
            return Link(entry.path).targetSync() == large;
          } on FileSystemException {
            return false; // The one used for this listing
          }
        }).length;

    var seen = 0;
    for (var i = 0; i < 20; i++) {
      final worker = AssetFolderWorker(AssetTypeEnum.model, large);
      for (var wait = 0; wait < 500 && open() == 0; wait++) {
        await Future<void>.delayed(const Duration(milliseconds: 1));
      }
      seen += open();
      worker.cancel();
      await expectLater(worker.find([]), throwsStateError);
    }
    expect(seen, greaterThan(0), reason: 'Never cancelled during a listing');
    expect(open(), 0);
  }, skip: !Platform.isLinux);

  test('a backup finds the files without a copy of the whole index', () async {
    final entry = EntryUrls.of('1', _urls);
    final summary = await summarize([entry]);
    final port = ReceivePort();
    addTearDown(port.close);
    final counted = summary.of(0, ignoreAudio: false);
    final json = await File(p.join(root.path, 'mod.json')).create();
    final mod = Mod(
      modType: ModTypeEnum.mod,
      jsonFilePath: json.path,
      jsonFileName: 'mod',
      parentFolderName: '',
      saveName: 'Mod',
      backupStatus: ExistingBackupStatusEnum.noBackup,
      createdAtTimestamp: 0,
      lastModifiedTimestamp: 0,
      backup: null,
      dateTimeStamp: null,
      imageFilePath: null,
      assetLists: AssetLists.onDemand(entry, _CannotBeSent(summary.files, port),
          ignoreAudio: false, filledTypes: counted.filledTypes),
      assetCount: counted.count,
      existingAssetCount: counted.existing,
      audioVisibility: AudioAssetVisibility.useGlobalSetting,
      hasAudioAssets: true,
    );
    final request = FilepathsIsolateData(
        mod, {for (final type in AssetTypeEnum.values) type: folder(type)});
    // Sending the index would throw.
    final sources = await _resolve(request);
    expect(sources.assets, hasLength(2));
    expect(sources.files, contains(json.path));
    expect(sources.missing, 4);
  });
}

Future<BackupSources> _resolve(FilepathsIsolateData request) =>
    Isolate.run(() => resolveBackupSources(request));

extension on AssetFolderWorker {
  Future<AssetFolderResult> find(List<EntryUrls> entries) {
    add(entries);
    return finish();
  }
}
