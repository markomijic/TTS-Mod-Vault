import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tts_mod_vault/src/backups/backup_status.dart';
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart';
import 'package:tts_mod_vault/src/library/mod.dart';

void main() {
  InitialMod header(int size) => InitialMod(
    sizeBytes: size,
    revision: 'revision',
    modType: ModTypeEnum.save,
    jsonFilePath: 'unused.json',
    jsonFileName: 'unused',
    parentFolderName: 'Saves',
    saveName: 'Test',
    createdAtTimestamp: 0,
    lastModifiedTimestamp: 0,
    dateTimeStamp: null,
    imageFilePath: null,
    backupStatus: ExistingBackupStatusEnum.noBackup,
  );

  test(
    'batching preserves the count cap, input order and zero-size fallback',
    () {
      final entries = List.generate(101, (_) => header(1));
      final empty = header(0);
      final batches = createAdaptiveBatchesInIsolate([empty, ...entries]);
      expect(batches.map((b) => b.length), [100, 1]);
      expect(batches.expand((b) => b), orderedEquals(entries));
      expect(createAdaptiveBatchesInIsolate([empty]).single, [empty]);
      expect(createAdaptiveBatchesInIsolate([]), isEmpty);
    },
  );

  test(
    'byte target is inclusive and oversized batches keep at least five entries',
    () {
      const mib = 1024 * 1024;
      final exact = [
        ...List.generate(5, (_) => header(9 * mib)),
        header(5 * mib),
        header(1),
      ];
      expect(createAdaptiveBatchesInIsolate(exact).map((b) => b.length), [
        6,
        1,
      ]);
      final huge = [header(51 * mib), ...List.generate(5, (_) => header(1))];
      expect(createAdaptiveBatchesInIsolate(huge).map((b) => b.length), [5, 1]);
    },
  );

  test(
    'batching uses header sizes when files change before processing',
    () async {
      final root = await Directory.systemTemp.createTemp('vault-batches-');
      addTearDown(() => root.delete(recursive: true));
      final files = [
        for (final name in ['deleted', 'truncated', 'replaced', 'stable'])
          File('${root.path}/$name.json'),
      ];
      for (final file in files) {
        await file.writeAsString('{"SaveName":"Žeton","EpochTime":1700000000}');
      }
      final headers = await processInitialModsInIsolate(
        InitialModsIsolateData(
          jsonsPaths: files.map((file) => file.path).toList(),
          modType: ModTypeEnum.save,
        ),
      );
      expect(headers, hasLength(4));
      expect(headers.first.sizeBytes, await files.first.length());
      await files[0].delete();
      await files[1].writeAsString('');
      await files[2].writeAsString(
        '{"FaceURL":"https://example.invalid/new.png"}',
      );
      final batches = createAdaptiveBatchesInIsolate(headers);
      expect(batches.single, orderedEquals(headers));

      final result = await processMultipleBatchesInIsolate(
        IsolateWorkData(
          batches: batches,
          cachedAssetLists: {},
          ignoreAudioAssets: false,
          modAudioPreferences: {},
          existingAssetBundles: {},
          existingAudio: {},
          existingImages: {},
          existingModels: {},
          existingPdf: {},
        ),
      );
      expect(
        result.skippedPaths.keys,
        unorderedEquals([files[0].path, files[1].path]),
      );
      expect(result.processedMods.map((m) => m.assetCount), [1, 0]);
      expect(result.storageUpdates, hasLength(2));
    },
  );
}
