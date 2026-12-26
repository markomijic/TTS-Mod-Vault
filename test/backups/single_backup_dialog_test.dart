import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_lists.dart';
import 'package:tts_mod_vault/src/backups/backup_status.dart';
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart';
import 'package:tts_mod_vault/src/backups/ui/dialogs/single_mod_backup_dialog.dart';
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

  Mod mod({String? backup}) => Mod(
        modType: ModTypeEnum.mod,
        jsonFilePath: 'Workshop/1.json',
        jsonFileName: '1',
        parentFolderName: 'Workshop',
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

  Future<List<(String, bool)>> confirm(WidgetTester tester, Mod mod) async {
    final confirmed = <(String, bool)>[];
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container
        .read(directoriesProvider.notifier)
        .updateBackupsDirectory(root.path);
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
    await tester.tap(find.text('Back up'));
    await tester.pumpAndSettle();
    return confirmed;
  }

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
}
