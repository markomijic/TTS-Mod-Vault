import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/backups/backup_state.dart';
import 'package:tts_mod_vault/src/backups/creation/backup_target.dart';
import 'package:tts_mod_vault/src/backups/creation/backup_writer.dart';

// Intercept the phase boundary synchronously to damage only the closed staging
// file. A real ReceivePort could deliver the message after publication.
class _ProgressPort implements SendPort {
  _ProgressPort(this.onProgress);
  final void Function(BackupProgressMessage) onProgress;

  @override
  void send(Object? message) => onProgress(message as BackupProgressMessage);
}

void main() {
  late Directory root;
  late File target;
  late File source;

  setUp(() {
    root = Directory.systemTemp.createTempSync('vault-writer-');
    addTearDown(() => root.deleteSync(recursive: true));
    target = File(p.join(root.path, 'Game.ttsmod'));
    source = File(p.join(root.path, 'Mods', 'card.bin'))
      ..createSync(recursive: true)
      ..writeAsStringSync('original');
  });

  Future<void> write({
    List<String>? paths,
    void Function(BackupProgressMessage)? progress,
    bool replaceExisting = true,
    FileVersion? replaceOnly,
  }) => writeBackup(
    BackupIsolateData(
      filePaths: paths ?? [source.path],
      targetBackupFilePath: target.path,
      replaceExisting: replaceExisting,
      replaceOnly: replaceOnly,
      modsParentPath: root.path,
      savesParentPath: root.path,
      savesPath: p.join(root.path, 'Saves'),
      sendPort: _ProgressPort(progress ?? (_) {}),
    ),
  );

  test(
    'streams STORE entries and verifies them in order before publishing',
    () async {
      final empty = File(p.join(root.path, 'Mods', 'empty'))..createSync();
      final bytes = Uint8List(1024 * 1024 + 17)..last = 123;
      source.writeAsBytesSync(bytes);
      final events = <(BackupStatusEnum, int)>[];
      await write(
        paths: [source.path, empty.path],
        progress: (message) {
          expect(target.existsSync(), isFalse);
          expect(message.total, 2);
          events.add((message.status, message.current));
        },
      );
      expect(events, [
        (BackupStatusEnum.backingUp, 1),
        (BackupStatusEnum.backingUp, 2),
        (BackupStatusEnum.verifying, 0),
        (BackupStatusEnum.verifying, 1),
        (BackupStatusEnum.verifying, 2),
      ]);
      final zip = target.readAsBytesSync();
      // General purpose flag 3 selects the trailing data descriptor.
      expect(zip[6] & 8, 8);
      final entries = ZipDecoder().decodeBytes(zip, verify: true);
      expect(entries.map((e) => e.name), ['Mods/card.bin', 'Mods/empty']);
      expect(entries.first.compression, CompressionType.none);
      expect(entries.first.content, bytes);
      expect(entries.last.content, isEmpty);
    },
  );

  for (final when in ['before', 'during']) {
    test('keeps a file that appears $when writing unless told to replace it',
        () async {
      if (when == 'before') target.writeAsStringSync('other');
      await expectLater(
        write(
          replaceExisting: false,
          progress: (_) {
            expect(when, 'during');
            target.writeAsStringSync('other');
          },
        ),
        throwsA(isA<FileSystemException>()),
      );
      expect(target.readAsStringSync(), 'other');
      expect(root.listSync(), hasLength(2));
      await write();
      expect(
        ZipDecoder().decodeBytes(target.readAsBytesSync()).single.name,
        'Mods/card.bin',
      );
    });
  }

  test('replaces only the version of the file that was judged', () async {
    target.writeAsStringSync('old');
    final judged = target.statSync();
    final version = (modified: judged.modified, size: judged.size);
    await expectLater(
      write(
        replaceOnly: version,
        progress: (_) => target.writeAsStringSync('current'),
      ),
      throwsA(isA<FileSystemException>()),
    );
    expect(target.readAsStringSync(), 'current');
    target
      ..writeAsStringSync('old')
      ..setLastModifiedSync(version.modified);
    await write(replaceOnly: (
      modified: target.statSync().modified,
      size: version.size,
    ));
    expect(
      ZipDecoder().decodeBytes(target.readAsBytesSync()).single.name,
      'Mods/card.bin',
    );
  });

  for (final fault in ['payload', 'truncated directory', 'wrong name']) {
    test('rejects $fault damage and retains the previous backup', () async {
      await write();
      final previous = target.readAsBytesSync();
      source.writeAsStringSync('modified');
      var injected = false;
      await expectLater(
        write(
          progress: (message) {
            if (message.status != BackupStatusEnum.verifying ||
                message.current != 0) {
              return;
            }
            final staged = root
                .listSync(recursive: true)
                .whereType<File>()
                .singleWhere(
                  (file) => p.basename(file.path) == 'backup.partial',
                );
            final bytes = staged.readAsBytesSync();
            switch (fault) {
              case 'payload':
                final header = ByteData.sublistView(bytes);
                final start =
                    30 +
                    header.getUint16(26, Endian.little) +
                    header.getUint16(28, Endian.little);
                bytes[start] ^= 1;
                staged.writeAsBytesSync(bytes);
              case 'truncated directory':
                staged.writeAsBytesSync(bytes.sublist(0, bytes.length - 12));
              case 'wrong name':
                // Change both copies so local and central names still agree.
                for (var i = 0; i + 13 <= bytes.length; i++) {
                  if (String.fromCharCodes(bytes, i, i + 13) == 'Mods/card.bin') {
                    bytes[i + 5] = 120;
                  }
                }
                staged.writeAsBytesSync(bytes);
            }
            injected = true;
          },
        ),
        throwsFormatException,
      );
      expect(injected, isTrue);
      expect(target.readAsBytesSync(), previous);
      expect(
        root.listSync().where((e) => p.basename(e.path).startsWith('.ttsmod-')),
        isEmpty,
      );
      await write();
      expect(
        ZipDecoder().decodeBytes(target.readAsBytesSync()).first.content,
        'modified'.codeUnits,
      );
    });
  }
}
