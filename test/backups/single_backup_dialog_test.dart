import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_lists.dart';
import 'package:tts_mod_vault/src/backups/backup_status.dart';
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart';
import 'package:tts_mod_vault/src/backups/ui/dialogs/single_mod_backup_dialog.dart';
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/library/library_state.dart' show ModsState;
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;

void main() {
  late Directory root;
  late File target;

  setUp(() {
    root = Directory.systemTemp.createTempSync('vault-single-backup-');
    addTearDown(() => root.deleteSync(recursive: true));
    target = File(p.join(root.path, 'Game (1).ttsmod'));
  });

  Mod mod({
    String? backup,
    String stem = '1',
    ModTypeEnum type = ModTypeEnum.mod,
    String folder = 'Workshop',
  }) =>
      Mod(
        modType: type,
        jsonFilePath: p.join(root.path,
            type == ModTypeEnum.mod ? 'Mods' : 'Saves', folder, '$stem.json'),
        jsonFileName: stem,
        parentFolderName: folder,
        saveName: 'Game',
        backupStatus: backup == null
            ? ExistingBackupStatusEnum.noBackup
            : ExistingBackupStatusEnum.upToDate,
        createdAtTimestamp: 0,
        lastModifiedTimestamp: 0,
        backup: backup == null
            ? null
            : ExistingBackup(
                filename: p.basename(backup),
                filepath: backup,
                parentFolderName: p.basename(p.dirname(backup)),
                lastModifiedTimestamp: 0,
                totalAssetCount: 0,
                fileSize: 0,
              ),
        dateTimeStamp: null,
        imageFilePath: null,
        assetLists: AssetLists(),
        assetCount: 0,
        existingAssetCount: 0,
        audioVisibility: AudioAssetVisibility.useGlobalSetting,
        hasAudioAssets: false,
      );

  /// Reading the backup takes real time, so waits for the dialog or a question.
  Future<void> backUp(WidgetTester tester) async {
    await tester.tap(find.text('Back up'));
    // Pressing it again meanwhile does nothing.
    await tester.tap(find.text('Back up'), warnIfMissed: false);
    for (var i = 0; i < 100; i++) {
      await tester.pumpAndSettle();
      if (find.byType(SingleModBackupDialog).evaluate().isEmpty ||
          find.text('Keep it').evaluate().isNotEmpty) {
        return;
      }
      await tester
          .runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
    }
    fail('Neither a backup nor a question');
  }

  Future<List<(String, bool)>> confirm(WidgetTester tester, Mod mod,
      {List<Mod> others = const [], bool cancel = false}) async {
    final confirmed = <(String, bool)>[];
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container
        .read(directoriesProvider.notifier)
        .updateBackupsDirectory(root.path);
    await tester.runAsync(() async {
      for (final folder in ['Mods/Workshop', 'Saves']) {
        await Directory(p.join(root.path, folder)).create(recursive: true);
      }
      final dirs = container.read(directoriesProvider.notifier);
      expect(await dirs.isModsDirectoryValid(p.join(root.path, 'Mods')), isTrue);
      expect(
          await dirs.isSavesDirectoryValid(p.join(root.path, 'Saves')), isTrue);
      await container.read(modsProvider.future);
    });
    container.read(modsProvider.notifier).state =
        AsyncData(ModsState(mods: [mod, ...others]));
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showDialog<void>(
              context: context,
              builder: (_) => SingleModBackupDialog(
                mod: mod,
                onConfirm: (folder, replace, _, _, _) =>
                    confirmed.add((folder, replace)),
              ),
            ),
            child: const Text('Open'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    if (cancel) {
      await tester.tap(find.text('Back up'));
      await tester.tap(find.text('Cancel'));
      // The check ends while the dialog still fades out.
      for (var i = 0; i < 20; i++) {
        await tester.pump();
        await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 10)));
      }
      await tester.pumpAndSettle();
    } else {
      await backUp(tester);
    }
    return confirmed;
  }

  void addArchive(File file, String json) => file.writeAsBytesSync(ZipEncoder()
      .encode(Archive()..addFile(ArchiveFile.string(json, '{}'))));

  testWidgets('a free place needs no question', (tester) async {
    expect(await confirm(tester, mod()), [(root.path, false)]);
    expect(find.byType(SingleModBackupDialog), findsNothing);
  });

  testWidgets('a file the library does not know is only replaced on request',
      (tester) async {
    target.createSync();
    final confirmed = await confirm(tester, mod());
    expect(find.text('There is already a backup'), findsOneWidget);
    await tester.tap(find.text('Keep it'));
    await tester.pumpAndSettle();
    expect(confirmed, isEmpty);
    expect(find.byType(SingleModBackupDialog), findsOneWidget);

    await tester.tap(find.text('Back up'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Replace'));
    await tester.pumpAndSettle();
    expect(confirmed, [(root.path, true)]);
    expect(find.byType(SingleModBackupDialog), findsNothing);
  });

  testWidgets('Replace existing needs no question for the known backup',
      (tester) async {
    target.createSync();
    expect(await confirm(tester, mod(backup: target.path)), [
      (root.path, true),
    ]);
  });

  testWidgets('Replace existing asks before replacing another file',
      (tester) async {
    target.createSync();
    final confirmed =
        await confirm(tester, mod(backup: p.join(root.path, 'Game.ttsmod')));
    expect(confirmed, isEmpty);
    expect(find.text('There is already a backup'), findsOneWidget);
  });

  const question = 'This backup could belong to another entry';

  testWidgets('the backup of another entry is only replaced on request',
      (tester) async {
    target = File(p.join(root.path, 'Game.ttsmod'));
    addArchive(target, 'Mods/Workshop/first.json');
    final confirmed = await confirm(
        tester, mod(stem: 'second', backup: target.path),
        others: [mod(stem: 'first', backup: target.path)]);
    expect(confirmed, isEmpty);
    expect(find.text(question), findsOneWidget);
    expect(find.textContaining('Game (Workshop/first.json)'), findsOneWidget);
    expect(find.textContaining(target.path), findsOneWidget);
    await tester.tap(find.text('Keep it'));
    await tester.pumpAndSettle();
    expect(confirmed, isEmpty);
    expect(find.byType(SingleModBackupDialog), findsOneWidget);

    await backUp(tester);
    await tester.tap(find.text('Replace'));
    await tester.pumpAndSettle();
    expect(confirmed, [(root.path, true)]);
    expect(find.byType(SingleModBackupDialog), findsNothing);
  });

  testWidgets('a backup with a shared name needs no question for its owner',
      (tester) async {
    target = File(p.join(root.path, 'Game.ttsmod'));
    addArchive(target, 'Mods/Workshop/first.json');
    expect(
        await confirm(tester, mod(stem: 'first', backup: target.path),
            others: [mod(stem: 'second', backup: target.path)]),
        [(root.path, true)]);
  });

  testWidgets('a damaged backup with a shared name could be of either',
      (tester) async {
    target = File(p.join(root.path, 'Game.ttsmod'))
      ..writeAsStringSync('damaged');
    expect(
        await confirm(tester, mod(stem: 'first', backup: target.path),
            others: [mod(stem: 'second', backup: target.path)]),
        isEmpty);
    expect(find.text(question), findsOneWidget);
  });

  testWidgets('saved objects are told to rename the file', (tester) async {
    target = File(p.join(root.path, 'Game (saved object).ttsmod'));
    addArchive(target, 'Saves/Saved Objects/Blue/Game.json');
    Mod dice(String color) => mod(
        stem: 'Game',
        type: ModTypeEnum.savedObject,
        folder: 'Saved Objects/$color',
        backup: target.path);
    expect(await confirm(tester, dice('Red'), others: [dice('Blue')]), isEmpty);
    expect(find.textContaining('Game (Blue/Game.json)'), findsOneWidget);
    expect(find.textContaining('rename the JSON file'), findsOneWidget);
  });

  for (final (stem, other) in [('first', 'second'), ('second', 'first')]) {
    testWidgets('Cancel also counts while the backup is read, for the $stem',
        (tester) async {
      target = File(p.join(root.path, 'Game.ttsmod'));
      addArchive(target, 'Mods/Workshop/first.json');
      expect(
          await confirm(tester, mod(stem: stem, backup: target.path),
              others: [mod(stem: other, backup: target.path)], cancel: true),
          isEmpty);
      expect(find.text(question), findsNothing);
      expect(find.byType(SingleModBackupDialog), findsNothing);
      expect(find.text('Open'), findsOneWidget);
    });
  }
}
