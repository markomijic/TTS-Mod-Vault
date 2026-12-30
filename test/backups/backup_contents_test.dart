import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_type.dart';
import 'package:tts_mod_vault/src/backups/archive/backup_contents.dart';
import 'package:tts_mod_vault/src/backups/archive/zip_asset_counter.dart';
import 'package:tts_mod_vault/src/shared/formatting.dart' show formatSize;

void main() {
  late File backup;

  setUp(() async {
    final root = await Directory.systemTemp.createTemp('vault-contents-');
    addTearDown(() => root.delete(recursive: true));
    backup = File(p.join(root.path, 'Game.ttsmod'));
  });

  Future<void> write(Map<String, int> files) async {
    final archive = Archive();
    for (final MapEntry(key: name, value: size) in files.entries) {
      archive.addFile(ArchiveFile(name, size, Uint8List(size)));
    }
    await backup.writeAsBytes(ZipEncoder().encode(archive));
  }

  test('lists every file with its type and unpacked size', () async {
    await write({
      'Mods/Workshop/12.json': 5,
      'Mods/Workshop/12.png': 6,
      r'Mods\Models\b.obj': 7000,
      'Mods/Models/a.obj': 8,
      'Mods/Assetbundles/c.unity3d': 9,
      'mods/images/d.png': 10,
      'Mods/Images/nested/e.png': 11,
      'Saves/Übung.json': 12,
    });
    final files = await readBackupContents(backup.path);
    expect([for (final file in files) (file.name, file.type, file.size)], [
      ('12.json', null, 5),
      ('12.png', null, 6),
      ('a.obj', AssetTypeEnum.model, 8),
      ('b.obj', AssetTypeEnum.model, 7000),
      ('c.unity3d', AssetTypeEnum.assetBundle, 9),
      ('d.png', AssetTypeEnum.image, 10),
      ('e.png', null, 11),
      ('Übung.json', null, 12),
    ]);
  });

  test('a size of 4 GB or more comes from the ZIP64 field', () async {
    final name = utf8.encode('Mods/PDF/big.pdf');
    final entry = ByteData(46 + name.length + 4 + 4 + 16)
      ..setUint32(0, 0x02014b50, Endian.little)
      ..setUint32(24, 0xFFFFFFFF, Endian.little)
      ..setUint16(28, name.length, Endian.little)
      ..setUint16(30, 24, Endian.little);
    final bytes = entry.buffer.asUint8List()..setAll(46, name);
    final extra = 46 + name.length;
    entry
      // Another field comes first.
      ..setUint16(extra, 0x7075, Endian.little)
      ..setUint16(extra + 2, 0, Endian.little)
      ..setUint16(extra + 4, 0x0001, Endian.little)
      ..setUint16(extra + 6, 16, Endian.little)
      ..setUint64(extra + 8, 5 << 30, Endian.little);
    final end = ByteData(22)
      ..setUint32(0, 0x06054b50, Endian.little)
      ..setUint16(10, 1, Endian.little)
      ..setUint32(12, bytes.length, Endian.little);
    await backup.writeAsBytes([...bytes, ...end.buffer.asUint8List()]);

    final file = (await readBackupContents(backup.path)).single;
    expect(file.size, 5 << 30);
    expect(formatSize(file.size), '5.0 GB');
  });

  test('a damaged backup is an error, and still counts no assets', () async {
    await write({'Mods/Models/a.obj': 8, 'Mods/Models/b.obj': 8});
    final whole = await backup.readAsBytes();
    // The second entry of the list of files.
    final damaged = Uint8List.fromList(whole);
    final second = latin1.decode(whole).lastIndexOf('PK\x01\x02');
    damaged[second] = 0;

    for (final bytes in [<int>[], utf8.encode('x' * 100), whole.sublist(0, 60)]) {
      await backup.writeAsBytes(bytes);
      await expectLater(
          readBackupContents(backup.path), throwsA(isA<FormatException>()));
      expect(await ZipAssetCounter.countAssets(backup.path), 0);
    }
    await backup.writeAsBytes(damaged);
    await expectLater(
        readBackupContents(backup.path), throwsA(isA<FormatException>()));
    await backup.delete();
    await expectLater(
        readBackupContents(backup.path), throwsA(isA<FileSystemException>()));
  });

  test('sizes have a fitting unit', () {
    expect([0, 1023, 1536, 3 << 20, 1 << 30, 3 << 40].map(formatSize),
        ['0 B', '1023 B', '1.5 KB', '3.0 MB', '1.0 GB', '3072.0 GB']);
  });
}
