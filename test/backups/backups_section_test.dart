import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter/gestures.dart' show PointerDeviceKind, kSecondaryButton;
import 'package:flutter/services.dart'
    show LogicalKeyboardKey, SystemChannels;
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/app/theme.dart' show vaultTheme;
import 'package:tts_mod_vault/src/app/vault.dart' show Vault;
import 'package:tts_mod_vault/src/backups/backup_providers.dart';
import 'package:tts_mod_vault/src/backups/catalog/backup_sort_and_filter_state.dart'
    show BackupMatchStatusEnum;
import 'package:tts_mod_vault/src/backups/ui/backup_actions.dart'
    show importBackupFiles, notImported;
import 'package:tts_mod_vault/src/backups/ui/grid/backups_grid_card.dart'
    show BackupsGridCard;
import 'package:tts_mod_vault/src/backups/ui/list/backups_list_item.dart'
    show BackupsListItem;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart';
import 'package:tts_mod_vault/src/library/library_section.dart';
import 'package:tts_mod_vault/src/library/mod.dart' show ModTypeEnum;
import 'package:tts_mod_vault/src/library/ui/grid/mods_grid_card.dart'
    show ModsGridCard;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/settings/settings_state.dart'
    show SettingsState;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

String json(String name, int date) =>
    '{"SaveName":"$name","EpochTime":$date,"Date":"","FaceURL":""}';

/// The Backups section in the whole window. Everything is made up.
void main() {
  late ProviderContainer container;
  late Directory root;

  File backupFile(String name) =>
      File(p.join(root.path, 'Backups', '$name.ttsmod'));
  File modFile(int id) =>
      File(p.join(root.path, 'Mods', 'Workshop', '$id.json'));
  List<String> logged() =>
      [for (final entry in container.read(logProvider).entries) entry.message];

  Future<void> writeBackup(String path, int id,
      {int date = 1700000000, DateTime? modified}) async {
    final archive = Archive();
    void add(String name, List<int> bytes) =>
        archive.addFile(ArchiveFile(name, bytes.length, bytes));
    add('Mods/Workshop/$id.json', json('Game $id', date).codeUnits);
    add('Mods/Images/cover$id.png', Uint8List(2048));
    add('Mods/Models/piece$id.obj', Uint8List(100));
    add('Mods/Models/board$id.obj', Uint8List(100));
    final file = await File(path).create(recursive: true);
    await file.writeAsBytes(ZipEncoder().encode(archive));
    if (modified != null) await file.setLastModified(modified);
  }

  /// Mods 10 to 49. Backups of 10 to 49 and, without a mod, of 90 and 91.
  Future<void> open(WidgetTester tester,
      {bool listView = false,
      bool hasFolder = true,
      Size size = const Size(1280, 800),
      Future<void> Function()? prepare}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.runAsync(() async {
      root = await Directory.systemTemp.createTemp('vault-backups-section-');
      container = ProviderContainer();
      for (final folder in ['Mods/Workshop', 'Saves', 'Backups']) {
        await Directory(p.join(root.path, folder)).create(recursive: true);
      }
      for (var id = 10; id < 50; id++) {
        await modFile(id).writeAsString(json('Game $id', 1700000000));
        await writeBackup(backupFile('Game $id ($id)').path, id);
      }
      for (final id in [90, 91]) {
        await writeBackup(backupFile('Game $id ($id)').path, id);
      }
      await prepare?.call();
      Hive.init(p.join(root.path, 'Hive'));
      await container.read(storageProvider).initializeStorage();
      await container.read(backupCacheProvider).initialize();
      final dirs = container.read(directoriesProvider.notifier);
      await dirs.isModsDirectoryValid(p.join(root.path, 'Mods'));
      await dirs.isSavesDirectoryValid(p.join(root.path, 'Saves'));
      if (hasFolder) {
        dirs.updateBackupsDirectory(p.join(root.path, 'Backups'));
      }
      await container.read(settingsProvider.notifier).saveSettings(
          SettingsState.fromJson({'useBackupsListView': listView}));
      await container.read(modsProvider.future);
      await container.read(modsProvider.notifier).loadModsData();
      container.read(logProvider.notifier).clear();
    });
    addTearDown(() async {
      container.dispose();
      await tester.runAsync(() async {
        await Hive.close();
        await root.delete(recursive: true);
      });
    });
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: MaterialApp(theme: vaultTheme, home: const Vault()),
    ));
    await tester.pump(const Duration(milliseconds: 500));
  }

  /// Lets files be read and written too.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 5)));
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> tap(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await settle(tester);
  }

  Future<void> finishAction(WidgetTester tester) async {
    for (var i = 0; i < 400; i++) {
      await settle(tester);
      if (!container.read(actionInProgressProvider)) return;
    }
    fail('The action did not finish');
  }

  Finder card(int id) => find.ancestor(
      of: find.text('Game $id ($id)'), matching: find.byType(BackupsGridCard));

  void search(String text) =>
      container.read(backupsSearchQueryProvider.notifier).state = text;

  testWidgets('without a backup folder there are no backups to choose',
      (tester) async {
    await open(tester, hasFolder: false);
    expect(find.text('Saves'), findsOneWidget);
    expect(find.text('Backups'), findsNothing);
  });

  testWidgets('changing the section clears the search and the selection',
      (tester) async {
    await open(tester);
    container.read(modsSearchQueryProvider.notifier).state = 'Game 1';
    container.read(multiModsProvider.notifier).state = {modFile(10).path};
    await tap(tester, 'Backups');
    expect(container.read(modsSearchQueryProvider), isEmpty);
    expect(container.read(multiModsProvider), isEmpty);
    expect(find.byType(ModsGridCard), findsNothing);
    expect(find.text('Select a backup'), findsOneWidget);

    await tester.tap(card(10));
    search('Game 1');
    await settle(tester);
    await tap(tester, 'Saves');
    expect(container.read(selectedBackupPathsProvider), isEmpty);
    expect(container.read(backupsSearchQueryProvider), isEmpty);
    expect(container.read(selectedModTypeProvider), ModTypeEnum.save);
    expect(find.byType(BackupsGridCard), findsNothing);
  });

  testWidgets('removing the backup folder leads to the mods', (tester) async {
    await open(tester);
    await tap(tester, 'Saves');
    await tap(tester, 'Backups');
    container.read(directoriesProvider.notifier).updateBackupsDirectory('');
    await settle(tester);
    expect(find.text('Backups'), findsNothing);
    expect(find.byType(ModsGridCard), findsWidgets);
    expect(container.read(selectedModTypeProvider), ModTypeEnum.mod);
  });

  testWidgets('a selected backup shows its files', (tester) async {
    await open(tester);
    final copied = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        copied.add((call.arguments as Map)['text'] as String);
      }
      return null;
    });
    await tap(tester, 'Backups');
    await tester.tap(card(10));
    await settle(tester);

    expect(find.text('Imported'), findsOneWidget);
    expect(find.text('3 asset files'), findsOneWidget);
    expect(find.text('Folder: Backups'), findsOneWidget);
    expect(find.text('Models (2)'), findsOneWidget);
    expect(find.text('Images (1)'), findsOneWidget);
    expect(find.text('Other (1)'), findsOneWidget);
    expect(find.text('10.json'), findsOneWidget);
    // The group and its only file.
    expect(find.text('2.0 KB'), findsNWidgets(2));

    await tap(tester, 'Models');
    expect(find.text('Images (1)'), findsNothing);
    expect(find.text('piece10.obj'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.search).last);
    await settle(tester);
    await tester.enterText(find.byType(TextField), 'BOARD');
    await settle(tester);
    expect(find.text('piece10.obj'), findsNothing);
    await tester.tap(find.text('board10.obj'), buttons: kSecondaryButton);
    expect(copied, ['board10.obj']);
    await tester.enterText(find.byType(TextField), 'nothing');
    await settle(tester);
    expect(find.text('No files match the search'), findsOneWidget);

    // The next one starts without them.
    await tester.tap(card(11));
    await settle(tester);
    expect(find.text('Images (1)'), findsOneWidget);
    expect(find.text('piece11.obj'), findsOneWidget);
  });

  testWidgets('a backup that cannot be read says so', (tester) async {
    await open(tester, prepare: () async {
      await backupFile('Broken').writeAsString('not a ZIP file at all, really');
    });
    await tap(tester, 'Backups');
    search('Broken');
    await settle(tester);
    await tester.tap(find.byType(BackupsGridCard));
    await settle(tester);
    expect(find.textContaining("can't be read"), findsOneWidget);
    expect(find.text('Not imported'), findsOneWidget);
    expect(find.textContaining('Go to'), findsNothing);
  });

  for (final listView in [false, true]) {
    testWidgets(
        'a mod and its backup lead to each other in the '
        '${listView ? 'list' : 'grid'}', (tester) async {
      // The menu is too narrow for the wide letters of the test font.
      tester.platformDispatcher.textScaleFactorTestValue = 0.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await open(tester, listView: listView);
      container
          .read(backupSortAndFilterProvider.notifier)
          .addFilteredMatchStatus(BackupMatchStatusEnum.noMatchingMod);
      container.read(modsSearchQueryProvider.notifier).state = 'Game 48';
      await settle(tester);
      await tester.tap(find.byType(ModsGridCard), buttons: kSecondaryButton);
      await settle(tester);
      await tap(tester, 'Go to backup');

      final shown = find.ancestor(
          of: find.text('Game 48 (48)'),
          matching: find.byType(listView ? BackupsListItem : BackupsGridCard));
      expect(shown.hitTestable(), findsOneWidget);
      expect(container.read(selectedBackupsProvider).single.filepath,
          backupFile('Game 48 (48)').path);

      await tap(tester, 'Go to mod');
      expect(container.read(showBackupsProvider), isFalse);
      expect(container.read(selectedModProvider)?.saveName, 'Game 48');
    });
  }

  testWidgets('several are deleted after one question', (tester) async {
    await open(tester);
    await tap(tester, 'Backups');
    await tester.tap(card(10));
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.tap(card(11), kind: PointerDeviceKind.mouse);
    await tester.tap(card(12), kind: PointerDeviceKind.mouse);
    await tester.tap(card(12), kind: PointerDeviceKind.mouse);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await settle(tester);
    expect(find.textContaining('2 backups ('), findsOneWidget);

    await tap(tester, 'Delete');
    expect(find.textContaining("can't be recovered"), findsOneWidget);
    await tap(tester, 'Cancel');
    expect(backupFile('Game 10 (10)').existsSync(), isTrue);

    await tap(tester, 'Delete');
    await tester.tap(find.text('Delete').last);
    await finishAction(tester);
    expect(backupFile('Game 10 (10)').existsSync(), isFalse);
    expect(backupFile('Game 11 (11)').existsSync(), isFalse);
    expect(backupFile('Game 12 (12)').existsSync(), isTrue);
    expect(find.text('Select a backup'), findsOneWidget);
    expect(logged(), [
      'Deletion of 2 backups started',
      'Deletion of 2 backups finished: 2 deleted',
    ]);
    final mods = container.read(modsProvider).requireValue.mods;
    expect(mods.where((mod) => mod.backup == null).map((mod) => mod.saveName),
        unorderedEquals(['Game 10', 'Game 11']));
  });

  testWidgets('Delete all asks twice and only takes what is shown',
      (tester) async {
    await open(tester);
    await tap(tester, 'Backups');
    search('Game 9');
    await settle(tester);

    await tap(tester, 'Bulk actions (2/42)');
    await tap(tester, 'Delete all');
    await tap(tester, 'Continue');
    await tap(tester, 'Cancel');
    expect(backupFile('Game 90 (90)').existsSync(), isTrue);

    await tap(tester, 'Bulk actions (2/42)');
    await tap(tester, 'Delete all');
    await tap(tester, 'Continue');
    await tap(tester, 'Delete for good');
    await finishAction(tester);
    expect(backupFile('Game 90 (90)').existsSync(), isFalse);
    expect(backupFile('Game 91 (91)').existsSync(), isFalse);
    expect(container.read(existingBackupsProvider).backups, hasLength(40));
  });

  testWidgets('Import all asks twice and can skip what is imported',
      (tester) async {
    await open(tester);
    await tap(tester, 'Backups');
    await tap(tester, 'Bulk actions');
    await tap(tester, 'Import all');
    expect(find.text('Skip backups that are already imported (40)'),
        findsOneWidget);
    await tap(tester, 'Import');
    expect(find.textContaining('2 backups ('), findsOneWidget);
    await tester.tap(find.text('Import').last);
    await finishAction(tester);

    expect(modFile(90).existsSync(), isTrue);
    expect(modFile(91).existsSync(), isTrue);
    expect(logged().last, contains('Import of 2 backups finished: 2 complete'));

    // Nothing is left to do then.
    await tap(tester, 'Bulk actions');
    await tap(tester, 'Import all');
    expect(find.text('All of them are already imported.'), findsOneWidget);
    await tester.tap(find.text('Import').last);
    await settle(tester);
    expect(find.text('All of them are already imported.'), findsOneWidget);
  });

  for (final (choice, name) in [
    (null, 'Newer 10'),
    ("Use the backup's file", 'Game 10'),
  ]) {
    testWidgets('a newer file follows the choice: ${choice ?? 'none made'}',
        (tester) async {
      await open(tester, prepare: () async {
        // One in a folder of its own stays there.
        await modFile(10).delete();
        await File(p.join(root.path, 'Mods', 'Workshop', 'Mine', '10.json'))
            .create(recursive: true);
        await File(p.join(root.path, 'Mods', 'Workshop', 'Mine', '10.json'))
            .writeAsString(json('Newer 10', 1800000000));
        await backupFile('Game 10 (10)')
            .rename(backupFile('Newer 10 (10)').path);
      });
      await tap(tester, 'Backups');
      container.read(selectedBackupPathsProvider.notifier).state = {
        backupFile('Newer 10 (10)').path,
        backupFile('Game 90 (90)').path,
      };
      await settle(tester);
      await tap(tester, 'Import');
      if (choice != null) {
        await tap(tester, 'Keep my newer file');
        await tester.tap(find.text(choice).last);
        await settle(tester);
      }
      await tester.tap(find.text('Import').last);
      await finishAction(tester);
      expect(
          File(p.join(root.path, 'Mods', 'Workshop', 'Mine', '10.json'))
              .readAsStringSync(),
          contains(name));
      expect(modFile(10).existsSync(), isFalse);
      expect(
          File(p.join(root.path, 'Mods', 'Models', 'piece10.obj')).existsSync(),
          isTrue);
    });
  }

  testWidgets('older backups of the same mod do not win', (tester) async {
    await open(tester, prepare: () async {
      final old = p.join(root.path, 'Backups', 'Old');
      await writeBackup(p.join(old, 'Game 10 (10).ttsmod'), 10,
          date: 1600000000, modified: DateTime(2020));
      await writeBackup(p.join(old, 'Game 90 (90).ttsmod'), 90,
          date: 1600000000, modified: DateTime(2020));
    });
    await tap(tester, 'Backups');
    await tap(tester, 'Bulk actions');
    await tap(tester, 'Import all');
    // Including the older one of a mod that is in the library.
    expect(find.text('Skip backups that are already imported (41)'),
        findsOneWidget);
    await tap(tester, 'Keep my newer file');
    await tester.tap(find.text("Use the backup's file").last);
    await settle(tester);
    await tap(tester, 'Import');
    await tester.tap(find.text('Import').last);
    await finishAction(tester);
    expect(modFile(90).readAsStringSync(), contains('1700000000'));
  });

  testWidgets('an older backup of a mod says so and leads to it',
      (tester) async {
    final old = <String>[];
    await open(tester, prepare: () async {
      old.add(p.join(root.path, 'Backups', 'Old', 'Game 10 (10).ttsmod'));
      await writeBackup(old.single, 10, modified: DateTime(2020));
    });
    await tap(tester, 'Backups');
    container.read(selectedBackupPathsProvider.notifier).state = {...old};
    await settle(tester);
    expect(find.text('Older backup of an imported mod'), findsOneWidget);
    await tap(tester, 'Go to mod');
    expect(container.read(selectedModProvider)?.saveName, 'Game 10');
  });

  testWidgets('skipping goes by the entry, not only by the name',
      (tester) async {
    Future<void> save(String name, String title) async =>
        File(p.join(root.path, 'Mods', 'Workshop', '$name.json'))
            .create(recursive: true)
            .then((file) => file.writeAsString(json(title, 1700000000)));
    await open(tester, prepare: () async {
      // Two different mods with the same name. The library has one.
      await save('chess', 'Chess');
      for (final (folder, modified) in [('A', 2021), ('B', 2020)]) {
        await writeBackup(
            p.join(root.path, 'Backups', folder, 'Chess.ttsmod'), 95,
            modified: DateTime(modified));
      }
      // Two mods that fit one backup.
      await save('First/70', 'Twin');
      await save('Second/70', 'Twin');
      await writeBackup(backupFile('Twin (70)').path, 70);
    });
    final backups = container.read(existingBackupsProvider).backups;
    final missing =
        notImported(backups, container.read(modsProvider.notifier).getAllMods());
    expect(missing.map((backup) => p.relative(backup.filepath,
        from: p.join(root.path, 'Backups'))), unorderedEquals([
      p.join('B', 'Chess.ttsmod'),
      'Game 90 (90).ttsmod',
      'Game 91 (91).ttsmod',
    ]));

    await tap(tester, 'Backups');
    container.read(selectedBackupPathsProvider.notifier).state = {
      backupFile('Twin (70)').path,
    };
    await settle(tester);
    expect(find.text('Imported, but fits several entries'), findsOneWidget);
    expect(find.text('Go to mod'), findsNothing);
  });

  testWidgets('a deletion goes on after one that fails', (tester) async {
    late Directory locked;
    await open(tester, prepare: () async {
      locked = Directory(p.join(root.path, 'Backups', 'Locked'));
      await writeBackup(p.join(locked.path, 'Kept (92).ttsmod'), 92);
      await Process.run('chmod', ['555', locked.path]);
    });
    await tap(tester, 'Backups');
    container.read(selectedBackupPathsProvider.notifier).state = {
      p.join(locked.path, 'Kept (92).ttsmod'),
      backupFile('Game 90 (90)').path,
    };
    await settle(tester);
    await tap(tester, 'Delete');
    await tester.tap(find.text('Delete').last);
    await finishAction(tester);
    await tester.runAsync(() => Process.run('chmod', ['755', locked.path]));
    expect(backupFile('Game 90 (90)').existsSync(), isFalse);
    expect(container.read(selectedBackupsProvider).single.filename,
        'Kept (92).ttsmod');
    expect(logged(), [
      'Deletion of 2 backups started',
      startsWith('Backup not deleted: Kept (92).ttsmod, '),
      'Deletion of 2 backups finished: 1 deleted, 1 failed',
    ]);
  }, skip: Platform.isWindows);

  testWidgets('cancelling a deletion keeps the rest', (tester) async {
    await open(tester);
    final actions = container.read(bulkActionsProvider.notifier);
    await tester.runAsync(() async {
      final done =
          actions.deleteBackups(container.read(existingBackupsProvider).backups);
      while (container.read(existingBackupsProvider).backups.length > 40) {
        await Future<void>.delayed(Duration.zero);
      }
      await actions.cancelBulkAction();
      await done;
    });
    expect(container.read(existingBackupsProvider).backups, isNotEmpty);
    expect(container.read(actionInProgressProvider), isFalse);
    expect(logged().last, contains('cancelled'));
  });

  testWidgets('chosen files can ask about each newer file', (tester) async {
    await open(tester, prepare: () async {
      for (final id in [10, 11]) {
        await modFile(id).writeAsString(json('Newer $id', 1800000000));
      }
    });
    final done = importBackupFiles(tester.element(find.byType(ModsGridCard).first),
        [for (final id in [10, 11]) backupFile('Game $id ($id)').path]);
    await settle(tester);
    expect(find.text('Import 2 backups?'), findsOneWidget);
    await tap(tester, 'Keep my newer file');
    await tester.tap(find.text('Ask each time').last);
    await settle(tester);
    await tap(tester, 'Import');
    for (final answer in ["Use the backup's file", 'Keep my file']) {
      for (var i = 0; i < 50 && find.text(answer).evaluate().isEmpty; i++) {
        await settle(tester);
      }
      await tap(tester, answer);
    }
    await finishAction(tester);
    await tester.runAsync(() => done);
    final contents = [
      for (final id in [10, 11]) modFile(id).readAsStringSync(),
    ];
    // Both files have about the same time, so either can come first.
    expect(contents.where((text) => text.contains('Newer')), hasLength(1));
  });

  testWidgets('everything fits in the smallest window', (tester) async {
    await open(tester, size: const Size(854, 480));
    await tap(tester, 'Backups');
    await tester.tap(find.byType(BackupsGridCard).first);
    await settle(tester);
    expect(find.text('Imported'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
