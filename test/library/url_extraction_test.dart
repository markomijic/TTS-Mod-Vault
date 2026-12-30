import 'dart:io';
import 'dart:math' show min;
import 'dart:typed_data';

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

  test('splitting keeps every entry and balances the sizes', () {
    const mib = 1024 * 1024;
    final sizes = [9, 1, 1, 1, 5, 1, 1, 1, 1, 1, 4];
    final entries = [for (final size in sizes) header(size * mib)];
    final parts = splitBySize(entries, 3);
    expect(parts.expand((p) => p), unorderedEquals(entries));
    final totals = parts.map((p) => p.fold(0, (sum, m) => sum + m.sizeBytes));
    expect(totals, everyElement(inInclusiveRange(8 * mib, 9 * mib)));
    expect(splitBySize([header(1)], 3), hasLength(1));
    expect(splitBySize([], 3), isEmpty);
  });

  test(
    'entries that change before they are read are skipped or read as they are',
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

      final result = extractUrlsInIsolate(headers);
      expect(
        result.skippedPaths.keys,
        unorderedEquals([files[0].path, files[1].path]),
      );
      expect(result.urls.values.map((urls) => urls.toMap().length), [1, 0]);
    },
  );

  test('a definition that arrives in parts is read to its end', () {
    final buffer = Uint8List(20);
    readFully(_SlowFile(7), buffer, 7);
    expect(buffer.take(8), [1, 1, 1, 1, 1, 1, 1, 0]);
    expect(() => readFully(_SlowFile(6), buffer, 7),
        throwsA(isA<FileSystemException>()));
  });
}

/// Returns at most three bytes at once.
class _SlowFile extends Fake implements RandomAccessFile {
  _SlowFile(this.left);
  int left;

  @override
  String get path => 'slow.json';

  @override
  int readIntoSync(List<int> buffer, [int start = 0, int? end]) {
    final count = min(min(3, left), end! - start);
    buffer.fillRange(start, start + count, 1);
    left -= count;
    return count;
  }
}
