import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/backups/backup_state.dart';
import 'package:tts_mod_vault/src/backups/creation/backup_writer.dart';
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show importBackupProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;
import 'package:image/image.dart' as img;
import 'package:pdfrx_engine/pdfrx_engine.dart' show PdfDocument, pdfrxInitialize;
import 'package:tts_mod_vault/src/assets/previews/pdf_thumbnail_renderer.dart';

// One blank 144 x 72 point page. The xref offsets require LF line endings.
const _page =
    '%PDF-1.4\n'
    '1 0 obj\n'
    '<< /Type /Catalog /Pages 2 0 R >>\n'
    'endobj\n'
    '2 0 obj\n'
    '<< /Type /Pages /Kids [3 0 R] /Count 1 >>\n'
    'endobj\n'
    '3 0 obj\n'
    '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 144 72] /Resources << >> >>\n'
    'endobj\n'
    'xref\n'
    '0 4\n'
    '0000000000 65535 f \n'
    '0000000009 00000 n \n'
    '0000000058 00000 n \n'
    '0000000115 00000 n \n'
    'trailer\n'
    '<< /Size 4 /Root 1 0 R >>\n'
    'startxref\n'
    '202\n'
    '%%EOF\n';
void main() {
  for (int trial = 0; trial < 5; trial++) {
    test('payload $trial', () async {
      final root = Directory.systemTemp.createTempSync('vault-media-');
      final container = ProviderContainer();
      final port = ReceivePort()..listen((_) {});
      addTearDown(() async {
        port.close();
        container.dispose();
        await Hive.close();
        root.deleteSync(recursive: true);
      });
      Hive.init(root.path);
      await container.read(storageProvider).initializeStorage();
      await container.read(modsProvider.future);
      final mods = Directory(p.join(root.path, 'Mods'))..createSync();
      final saves = Directory(p.join(root.path, 'Saves'))..createSync();
      final dirs = container.read(directoriesProvider.notifier);
      await dirs.isModsDirectoryValid(mods.path);
      await dirs.isSavesDirectoryValid(saves.path);
      File make(String name, List<int> bytes) => File(p.join(mods.path, name))
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes);
      final pdf = make('PDF/rules.pdf', _page.codeUnits);
      final data = Uint8List(16 << 20)..last = 123;
      final blob = make('Assetbundles/world.unity3d', data);
      final png = img.encodePng(img.Image(width: 512, height: 512));
      final files = [
        blob,
        pdf,
        make(
          'Workshop/42.json',
          '{"SaveName":"Example","EpochTime":1700000000}'.codeUnits,
        ),
        for (int i = 0; i < 100; i++) make('Images/card$i.png', png),
      ];
      final archive = File(p.join(root.path, 'trial.ttsmod'));
      await pdfrxInitialize();
      final renderer = PdfThumbnailRenderer(PdfDocument.openFile);
      final times = <String, int>{};
      Future<void> measure(String name, Future<void> Function() task) async {
        final w = Stopwatch()..start();
        await task();
        times[name] = w.elapsedMicroseconds;
      }

      await measure('pdf10', () async {
        for (int i = 0; i < 10; i++) {
          if (await renderer.render(pdf.path) == null) {
            throw StateError('PDF');
          }
        }
      });
      for (final full in trial.isEven ? [true, false] : [false, true]) {
        await measure(full ? 'full' : 'prefix', () async {
          if (full) {
            expect((await blob.readAsBytes()).take(100).length, 100);
          } else {
            final f = await blob.open();
            try {
              expect((await f.read(100)).length, 100);
            } finally {
              await f.close();
            }
          }
        });
      }
      await measure('write', () async {
        await writeBackup(
          BackupIsolateData(
            filePaths: files.map((f) => f.path).toList(),
            targetBackupFilePath: archive.path,
            replaceExisting: true,
            modsParentPath: root.path,
            savesParentPath: root.path,
            savesPath: saves.path,
            sendPort: port.sendPort,
          ),
        );
      });
      for (final f in files) {
        f.deleteSync();
      }
      final importer = container.read(importBackupProvider.notifier);
      await measure('restore', () async {
        await importer.importBackupFromPath(
          archive.path,
          onJsonConflict: (_) async => throw StateError('conflict'),
        );
      });
      for (final f in files) {
        expect(f.lengthSync(), greaterThan(0));
      }
      expect(blob.lengthSync(), data.length);
      expect(blob.readAsBytesSync().last, 123);
      // ignore: avoid_print
      print('MEDIA $trial $times');
    });
  }
}
