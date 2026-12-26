import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/backups/backup_state.dart';
import 'package:tts_mod_vault/src/backups/creation/backup_writer.dart';
import 'package:tts_mod_vault/src/backups/restore/import_backup.dart';
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show existingAssetListsProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show importBackupProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/storage/storage.dart' show Storage;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

const older = '{"SaveName":"Earlier","EpochTime":1700000000}';
const newer = '{"SaveName":"Later","EpochTime":1800000000}';

void main() {
  late ProviderContainer container;
  late Directory root;
  late Directory mods;
  late Directory saves;
  late File archive;
  late File image;
  late ImportBackupNotifier importer;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('vault-restore-');
    container = ProviderContainer();
    addTearDown(() async {
      container.dispose();
      await Hive.close();
      await root.delete(recursive: true);
    });
    Hive.init(root.path);
    await container.read(storageProvider).initializeStorage();
    await container.read(modsProvider.future);
    mods = await Directory(p.join(root.path, 'Mods')).create();
    saves = await Directory(p.join(root.path, 'Saves')).create();
    final dirs = container.read(directoriesProvider.notifier);
    await dirs.isModsDirectoryValid(mods.path);
    await dirs.isSavesDirectoryValid(saves.path);
    archive = File(p.join(root.path, 'Game.ttsmod'));
    image = File(p.join(mods.path, 'Images', 'card.png'));
    importer = container.read(importBackupProvider.notifier);
  });

  Future<void> pack(Map<String, String> entries) async {
    final zip = Archive();
    entries
        .forEach((name, data) => zip.addFile(ArchiveFile.string(name, data)));
    await archive.writeAsBytes(ZipEncoder().encode(zip));
  }

  for (final (kind, folder) in [
    (ModTypeEnum.mod, 'Mods/Workshop/Nested'),
    (ModTypeEnum.save, 'Saves/Nested'),
    (ModTypeEnum.savedObject, 'Saves/Saved Objects/Nested'),
  ]) {
    test('writer round trip respects newer ${kind.label} JSON', () async {
      final json = await File(p.join(root.path, folder, 'Game.json'))
          .create(recursive: true);
      await json.writeAsString(older);
      await image.create(recursive: true);
      await image.writeAsString('asset');
      final port = ReceivePort();
      addTearDown(port.close);
      await writeBackup(BackupIsolateData(
        filePaths: [image.path, json.path],
        targetBackupFilePath: archive.path,
        replaceExisting: false,
        modsParentPath: root.path,
        savesParentPath: root.path,
        savesPath: saves.path,
        sendPort: port.sendPort,
      ));
      await image.delete();
      await json.writeAsString(newer);
      var prompts = 0;
      final written = await importer.importBackupFromPath(
        archive.path,
        onJsonConflict: (conflict) async {
          prompts++;
          expect(conflict.backupAssetCount, 1);
          return JsonConflictChoice.keepCurrent;
        },
      );
      expect(prompts, 1);
      expect(await json.readAsString(), newer);
      expect(written, {'card'});
      expect(await image.readAsString(), 'asset');
      final entry = container.read(modsProvider.notifier).getAllMods().single;
      expect(entry.modType, kind);
      expect(p.equals(entry.jsonFilePath, json.path), isTrue);
    });
  }

  test('a failed asset write is absent from both result and index', () async {
    await pack(
        {'Mods/Workshop/Game.json': older, 'Mods/Images/card.png': 'asset'});
    await Directory(image.path).create(recursive: true);
    final written = await importer.importBackupFromPath(archive.path);
    expect(written, isEmpty);
    expect(container.read(existingAssetListsProvider).images, isEmpty);
    expect(container.read(importBackupProvider).failedPaths, [image.path]);
    expect(container.read(modsProvider.notifier).getAllMods(), hasLength(1));
  });

  test(
    'streams legacy Deflate, stored and empty assets in one import',
    () async {
      final payload = Uint8List(2 * 1024 * 1024 + 17)..last = 123;
      final zip = Archive()
        ..addFile(ArchiveFile.string('Saves/Game.json', older))
        ..addFile(
          ArchiveFile.bytes('Mods/Images/card.png', payload)
            ..compression = CompressionType.deflate,
        )
        ..addFile(
          ArchiveFile.bytes('Mods/Images/other.png', payload)
            ..compression = CompressionType.none,
        )
        ..addFile(ArchiveFile.bytes('Mods/Images/empty.png', []));
      await archive.writeAsBytes(ZipEncoder().encode(zip));
      final written = await importer.importBackupFromPath(archive.path);
      expect(written, {'card', 'other', 'empty'});
      expect(await image.readAsBytes(), payload);
      expect(
        await File(p.join(image.parent.path, 'other.png')).readAsBytes(),
        payload,
      );
      expect(await File(p.join(image.parent.path, 'empty.png')).length(), 0);
      expect(container.read(importBackupProvider).failedPaths, isEmpty);
    },
  );

  for (final primary in [true, false]) {
    test(
      'late CRC failure preserves the previous ${primary ? "JSON" : "asset"}',
      () async {
        final json = await File(p.join(saves.path, 'Game.json'))
            .writeAsString(older);
        await image.create(recursive: true);
        await image.writeAsString('previous');
        final data = Uint8List(256 * 1024 + 1);
        final damaged = primary ? 'Saves/Game.json' : 'Mods/Images/card.png';
        final zip = Archive()
          ..addFile(
            ArchiveFile.bytes(damaged, data)
              ..compression = CompressionType.none,
          )
          ..addFile(
            ArchiveFile.string(
              primary ? 'Mods/Images/card.png' : 'Saves/Game.json',
              primary ? 'replacement' : newer,
            ),
          )
          ..addFile(ArchiveFile.string('Mods/Images/next.png', 'next'));
        final bytes = Uint8List.fromList(ZipEncoder().encode(zip));
        final header = ByteData.sublistView(bytes);
        final start =
            30 +
            header.getUint16(26, Endian.little) +
            header.getUint16(28, Endian.little);
        bytes[start + data.length - 1] ^= 1;
        await archive.writeAsBytes(bytes);
        final written = await importer.importBackupFromPath(archive.path);
        expect(await image.readAsString(), 'previous');
        expect(await json.readAsString(), primary ? older : newer);
        expect(written, primary ? <String>{} : {'next'});
        expect(container.read(importBackupProvider).failedPaths, [
          primary ? archive.path : image.path,
        ]);
        expect(
          container.read(existingAssetListsProvider).images.containsKey('card'),
          isFalse,
        );
        expect(
          root
              .listSync(recursive: true)
              .where((e) => p.basename(e.path).startsWith('.vault-restore-')),
          isEmpty,
        );
        await archive.delete();
      },
    );
  }

  test(
    'a failed conflict prompt releases the worker without writing',
    () async {
      final json = await File(p.join(saves.path, 'Game.json'))
          .writeAsString(newer);
      await pack({'Saves/Game.json': older, 'Mods/Images/card.png': 'asset'});
      await importer.importBackupFromPath(
        archive.path,
        onJsonConflict: (_) async => throw StateError('dialog failed'),
      );
      expect(container.read(importBackupProvider).failedPaths, [archive.path]);
      expect(await json.readAsString(), newer);
      expect(await image.exists(), isFalse);
      await archive.delete();
    },
  );

  test('cancel stops every write, then use backup replaces the local save',
      () async {
    final json =
        await File(p.join(saves.path, 'Game.json')).writeAsString(newer);
    await pack({'Mods/Images/card.png': 'asset', 'Saves/Game.json': older});
    await importer.importBackupFromPath(archive.path,
        onJsonConflict: (_) async => JsonConflictChoice.cancel);
    expect(container.read(importBackupProvider).cancelled, isTrue);
    expect(await json.readAsString(), newer);
    expect(await image.exists(), isFalse);
    await importer.importBackupFromPath(archive.path,
        onJsonConflict: (_) async => JsonConflictChoice.useBackup);
    expect(container.read(importBackupProvider).cancelled, isFalse);
    expect(await json.readAsString(), older);
    expect(await image.exists(), isTrue);
  });

  test('a custom saves folder accepts standard and custom archive roots',
      () async {
    final custom = await Directory(p.join(root.path, 'My saves')).create();
    await container
        .read(directoriesProvider.notifier)
        .isSavesDirectoryValid(custom.path, true, true);
    for (final (base, name) in [('Saves', 'One'), ('My saves', 'Two')]) {
      await pack({'$base/Nested/$name.json': older});
      await importer.importBackupFromPath(archive.path);
      expect(
          await File(p.join(custom.path, 'Nested', '$name.json'))
              .readAsString(),
          older);
    }
    expect(container.read(modsProvider).requireValue.saves, hasLength(2));
  });

  test('moved workshop JSON and sibling thumbnail restore together', () async {
    final folder = await Directory(p.join(mods.path, 'Workshop', 'New'))
        .create(recursive: true);
    final json =
        await File(p.join(folder.path, 'Game.json')).writeAsString(older);
    await container
        .read(modsProvider.notifier)
        .addSingleMod(json.path, ModTypeEnum.mod);
    await pack({
      r'Mods\Workshop\Old\Game.json': newer,
      r'Mods\Workshop\Old\Game.png': 'thumbnail',
      'Mods/Images/card.png': 'asset',
    });
    await importer.importBackupFromPath(archive.path);
    expect(await json.readAsString(), newer);
    expect(await File(p.join(folder.path, 'Game.png')).readAsString(),
        'thumbnail');
    expect(await image.readAsString(), 'asset');
    expect(container.read(modsProvider).requireValue.mods, hasLength(1));
  });

  test('same-name workshop item cannot redirect a save', () async {
    final json = await File(p.join(mods.path, 'Workshop', 'Game.json'))
        .create(recursive: true);
    await json.writeAsString(newer);
    await container
        .read(modsProvider.notifier)
        .addSingleMod(json.path, ModTypeEnum.mod);
    await pack({'Saves/Game.json': older});
    await importer.importBackupFromPath(archive.path);
    expect(await json.readAsString(), newer);
    expect(await File(p.join(saves.path, 'Game.json')).readAsString(), older);
  });

  test(
      'a storage failure after restore keeps the file and reports a needed refresh',
      () async {
    await pack({'Saves/Game.json': older, 'Mods/Images/card.png': 'asset'});
    await Hive.box<String>(Storage.appDataBox).close();
    final files = await importer.importBackupFromPath(archive.path);
    final target = p.join(saves.path, 'Game.json');
    expect(await File(target).readAsString(), older);
    expect(files, contains('card'));
    expect(container.read(modsProvider).hasError, isFalse);
    expect(container.read(modsProvider).requireValue.scanIncomplete, isTrue);
    expect(container.read(importBackupProvider).unindexedPath, target);
  });

  test('an invalid target or ambiguous archive stops before any writes',
      () async {
    await pack({'Saves/Game.json': older, 'Mods/Images/card.png': 'asset'});
    await importer.importBackupFromPath(archive.path, targetJsonDir: root.path);
    expect(await image.exists(), isFalse);
    expect(container.read(importBackupProvider).failedPaths, [archive.path]);
    await pack({
      'Saves/Game.json': older,
      'Saves/Other.json': newer,
      'Mods/Images/card.png': 'asset'
    });
    await importer.importBackupFromPath(archive.path);
    expect(await image.exists(), isFalse);
    expect(await saves.list().isEmpty, isTrue);
    expect(container.read(importBackupProvider).failedPaths, [archive.path]);
  });
}
