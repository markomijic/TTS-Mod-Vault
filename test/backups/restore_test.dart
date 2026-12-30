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
import 'package:material_ui/material_ui.dart' show Builder, MaterialApp, Text, TextButton;
import 'package:tts_mod_vault/src/backups/ui/backup_actions.dart'
    show choiceFor, importJsonFile;
import 'package:tts_mod_vault/src/backups/ui/dialogs/import_backups_dialog.dart'
    show NewerFiles;
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart'
    show gameNameIn;
import 'package:tts_mod_vault/src/backups/ui/dialogs/json_conflict_dialog.dart'
    show showJsonConflictDialog;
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

  group('a backup of another game with the same file name', () {
    // Newer than the local file, which alone would not ask.
    const other = '{"SaveName":"The \\"Other\\" Game","EpochTime":1900000000}';

    test('asks, and the answer counts', () async {
      final json =
          await File(p.join(saves.path, 'TS_Save_1.json')).writeAsString(newer);
      await pack({'Saves/TS_Save_1.json': other});
      for (final (choice, expected) in [
        (JsonConflictChoice.cancel, newer),
        (JsonConflictChoice.keepCurrent, newer),
        (JsonConflictChoice.useBackup, other),
      ]) {
        JsonImportConflict? asked;
        await importer.importBackupFromPath(archive.path,
            onJsonConflict: (conflict) async {
          asked = conflict;
          return choice;
        });
        expect(asked!.hasOtherName, isTrue);
        expect(asked!.localName, 'Later');
        expect(asked!.backupName, 'The "Other" Game');
        expect(await json.readAsString(), expected);
      }
    });

    test('leaves my image with my file', () async {
      final json =
          await File(p.join(saves.path, 'TS_Save_1.json')).writeAsString(newer);
      final cover = File(p.join(saves.path, 'TS_Save_1.png'));
      await pack({'Saves/TS_Save_1.json': other, 'Saves/TS_Save_1.png': 'theirs'});
      Future<void> restore(JsonConflictChoice choice) =>
          importer.importBackupFromPath(archive.path,
              onJsonConflict: (_) async => choice);
      await restore(JsonConflictChoice.keepCurrent);
      expect(await cover.exists(), isFalse);
      await cover.writeAsString('mine');
      await restore(JsonConflictChoice.keepCurrent);
      expect(await cover.readAsString(), 'mine');
      // The same game, but older in the backup.
      await json.writeAsString(newer);
      await pack({
        'Saves/TS_Save_1.json': newer.replaceFirst('18', '17'),
        'Saves/TS_Save_1.png': 'theirs',
      });
      await restore(JsonConflictChoice.keepCurrent);
      expect(await cover.readAsString(), 'mine');
      await cover.delete();
      await restore(JsonConflictChoice.keepCurrent);
      expect(await cover.readAsString(), 'theirs');
      await cover.writeAsString('mine');
      await restore(JsonConflictChoice.useBackup);
      expect(await cover.readAsString(), 'theirs');
    });

    test('is told apart by the objects if it has no name', () async {
      const red = '{"SaveName":"","ObjectStates":[{"Nickname":"Red"}]}';
      const blue = '{"SaveName":"","ObjectStates":[{"Nickname":"Blue"}]}';
      expect(gameNameIn('{"SaveName":"","ObjectStates":[{"Nickname":""}]}'),
          isNull);
      final folder = p.join(saves.path, 'Saved Objects');
      await Directory(folder).create();
      final json = await File(p.join(folder, 'Dice.json')).writeAsString(red);
      await pack({'Saves/Saved Objects/Dice.json': blue});
      await importer.importBackupFromPath(archive.path,
          onJsonConflict: (_) async => JsonConflictChoice.keepCurrent);
      expect(await json.readAsString(), red);
    });

    test('is asked about whatever the choice for newer files was', () {
      for (final chose in NewerFiles.values) {
        for (final isOther in [true, false]) {
          final conflict = JsonImportConflict(
            jsonFileName: 'TS_Save_1.json',
            localDateTimeStamp: null,
            backupDateTimeStamp: null,
            existingAssetCount: 0,
            backupAssetCount: 0,
            hasOtherName: isOther,
          );
          expect(choiceFor(conflict, chose), isOther ? NewerFiles.ask : chose);
        }
      }
    });

    test('is the same mod if the file name is a Workshop ID', () async {
      final folder = await Directory(p.join(mods.path, 'Workshop')).create();
      final json = await File(p.join(folder.path, '123.json')).writeAsString(newer);
      await pack({'Mods/Workshop/123.json': other});
      await importer.importBackupFromPath(archive.path,
          onJsonConflict: (_) async => throw StateError('asked'));
      expect(await json.readAsString(), other);
    });

    testWidgets('has its own question', (tester) async {
      await tester.pumpWidget(MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showJsonConflictDialog(
              context,
              const JsonImportConflict(
                jsonFileName: 'TS_Save_1.json',
                localDateTimeStamp: '1',
                backupDateTimeStamp: '2',
                existingAssetCount: 0,
                backupAssetCount: 0,
                localName: 'Mine',
                backupName: 'Theirs',
                hasOtherName: true,
              ),
            ),
            child: const Text('Show'),
          ),
        ),
      ));
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('Your file has another name'), findsOneWidget);
      expect(find.textContaining('Yours: Mine'), findsOneWidget);
      expect(find.textContaining('In the backup: Theirs'), findsOneWidget);
    });
  });

  group('"Import JSON"', () {
    late File source;
    late File image;
    setUp(() async {
      final folder = await Directory(p.join(root.path, 'Downloads')).create();
      source = await File(p.join(folder.path, 'TS_Save_1.json'))
          .writeAsString(older);
      image = await File(p.join(folder.path, 'cover.png')).writeAsString('new');
    });

    test('only replaces files when told to', () async {
      final json =
          await File(p.join(saves.path, 'TS_Save_1.json')).writeAsString(newer);
      final cover =
          await File(p.join(saves.path, 'TS_Save_1.png')).writeAsString('mine');
      expect(importer.filesToReplace(source.path, saves.path, image.path),
          ['TS_Save_1.json', 'TS_Save_1.png']);
      expect(importer.filesToReplace(source.path, saves.path, null),
          ['TS_Save_1.json']);
      await importer.importJson(
          source.path, saves.path, ModTypeEnum.save, image.path);
      expect(await json.readAsString(), newer);
      expect(await cover.readAsString(), 'mine');
      await importer.importJson(
          source.path, saves.path, ModTypeEnum.save, image.path,
          replace: true);
      expect(await json.readAsString(), older);
      expect(await cover.readAsString(), 'new');
      expect(await saves.list().length, 2);
    });

    test('a file that is gone since it was chosen is a normal failure',
        () async {
      final json =
          await File(p.join(saves.path, 'TS_Save_1.json')).writeAsString(newer);
      await source.delete();
      expect(importer.filesToReplace(source.path, saves.path, null),
          ['TS_Save_1.json']);
      await importer.importJson(source.path, saves.path, ModTypeEnum.save, null,
          replace: true);
      expect(await json.readAsString(), newer);

      await source.writeAsString(older);
      await File(p.join(saves.path, 'TS_Save_1.png')).writeAsString('mine');
      await image.delete();
      await importer.importJson(
          source.path, saves.path, ModTypeEnum.save, image.path,
          replace: true);
      expect(await json.readAsString(), older);
    });

    test('takes a file that is in the folder already', () async {
      final json =
          await File(p.join(saves.path, 'TS_Save_1.json')).writeAsString(newer);
      expect(importer.filesToReplace(json.path, saves.path, null), isEmpty);
      await importer.importJson(json.path, saves.path, ModTypeEnum.save, null);
      expect(await json.readAsString(), newer);
    });

    testWidgets('asks before it replaces a file', (tester) async {
      final json = File(p.join(saves.path, 'TS_Save_1.json'));
      json.writeAsStringSync(newer);
      await tester.pumpWidget(UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => importJsonFile(
                  context, source.path, saves.path, ModTypeEnum.save, null),
              child: const Text('Import'),
            ),
          ),
        ),
      ));
      await tester.tap(find.text('Import'));
      await tester.pumpAndSettle();
      expect(find.textContaining('TS_Save_1.json'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(json.readAsStringSync(), newer);

      await tester.tap(find.text('Import'));
      await tester.pumpAndSettle();
      await tester.runAsync(() async {
        await tester.tap(find.text('Replace'));
        for (var i = 0; i < 100 && json.readAsStringSync() == newer; i++) {
          await tester.pump();
          await Future<void>.delayed(const Duration(milliseconds: 20));
        }
      });
      expect(json.readAsStringSync(), older);
    });
  });
}
