import 'dart:io';
import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/services.dart' show SystemChannels;
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/app/theme.dart' show vaultTheme;
import 'package:tts_mod_vault/src/app/vault.dart' show Vault;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart';
import 'package:tts_mod_vault/src/library/library_section.dart'
    show showBackupsProvider;
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/library/ui/grid/mods_grid_card.dart'
    show ModsGridCard;
import 'package:tts_mod_vault/src/library/ui/list/mods_list_item.dart'
    show ModsListItem;
import 'package:tts_mod_vault/src/logging/log.dart' show Log;
import 'package:tts_mod_vault/src/logging/log_entry.dart' show LogLevel;
import 'package:tts_mod_vault/src/logging/log_providers.dart';
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/settings/settings_state.dart'
    show SettingsState;
import 'package:tts_mod_vault/src/storage/storage.dart' show Storage;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

/// Its file can't be written with the fake clock of a widget test.
class _Storage extends Storage {
  @override
  Future<void> saveLogPanel(({bool isOpen, double height}) panel) async {}
}

void main() {
  late ProviderContainer container;
  late Directory root;

  Log log() => container.read(logProvider.notifier);
  List<Mod> mods() => container.read(modsProvider.notifier).getAllMods();
  Mod named(String name) => mods().singleWhere((mod) => mod.saveName == name);

  /// The whole window with 60 mods and one save, all made up.
  Future<void> open(WidgetTester tester,
      {Size size = const Size(1280, 800),
      bool listView = false,
      VisualDensity density = VisualDensity.standard}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.runAsync(() async {
      root = await Directory.systemTemp.createTemp('vault-log-panel-');
      container = ProviderContainer(
          overrides: [storageProvider.overrideWithValue(_Storage())]);
      for (final folder in ['Mods/Workshop', 'Saves', 'Backups']) {
        await Directory(p.join(root.path, folder)).create(recursive: true);
      }
      for (var i = 10; i < 70; i++) {
        await File(p.join(root.path, 'Mods', 'Workshop', '$i.json'))
            .writeAsString('{"SaveName":"Game $i","EpochTime":1700000000,'
                '"FaceURL":"https://example.org/$i.png"}');
      }
      await File(p.join(root.path, 'Saves', 'TS_Save_1.json'))
          .writeAsString('{"SaveName":"Evening","EpochTime":1700000000}');
      Hive.init(p.join(root.path, 'Hive'));
      await container.read(storageProvider).initializeStorage();
      await container.read(backupCacheProvider).initialize();
      final dirs = container.read(directoriesProvider.notifier);
      await dirs.isModsDirectoryValid(p.join(root.path, 'Mods'));
      await dirs.isSavesDirectoryValid(p.join(root.path, 'Saves'));
      dirs.updateBackupsDirectory(p.join(root.path, 'Backups'));
      await container.read(settingsProvider.notifier).saveSettings(
          SettingsState.fromJson({'useModsListView': listView}));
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
      child: MaterialApp(
          theme: vaultTheme.copyWith(visualDensity: density),
          home: const Vault()),
    ));
    await tester.pump(const Duration(milliseconds: 500));
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> toggle(WidgetTester tester) async {
    await tester.tap(find.text('Log'));
    await settle(tester);
  }

  testWidgets('closed, it shows the latest entry and counts new problems',
      (tester) async {
    await open(tester);
    log()
      ..error('Game 12: failed')
      ..warning('Game 13: cancelled')
      ..success('Backup finished');
    await tester.pump();
    expect(find.text('Backup finished'), findsOneWidget);
    expect(find.text('Game 12: failed'), findsNothing);
    expect(find.text('2'), findsOneWidget);
    await settle(tester);
    expect(find.text('2'), findsOneWidget);

    await toggle(tester);
    expect(find.text('2'), findsNothing);
    expect(find.text('Game 12: failed'), findsOneWidget);
    expect(find.text('Error 1'), findsOneWidget);
  });

  testWidgets('it stays when the backups are shown', (tester) async {
    await open(tester);
    log().error('Something failed');
    await toggle(tester);
    await tester.tap(find.text('Backups'));
    await settle(tester);
    expect(find.text('Something failed'), findsOneWidget);
    expect(find.text('Error 1'), findsOneWidget);
  });

  testWidgets('a level button and the text field narrow the list',
      (tester) async {
    await open(tester);
    log()
      ..info('Game 12: started')
      ..error('Game 12: failed')
      ..error('Game 13: failed');
    await toggle(tester);
    await tester.tap(find.text('Error 2'));
    await settle(tester);
    expect(find.text('Game 12: started'), findsNothing);
    await tester.enterText(find.widgetWithText(TextField, 'Filter'), 'game 13');
    await settle(tester);
    expect(find.text('Game 12: failed'), findsNothing);
    expect(find.text('Game 13: failed'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'nothing');
    await settle(tester);
    expect(find.text('Nothing matches the filters'), findsOneWidget);
  });

  testWidgets('a wide window has the filters in the top line',
      (tester) async {
    await open(tester, size: const Size(1600, 800));
    for (var i = 0; i < 1200; i++) {
      log()
        ..info('Line $i')
        ..success('Line $i')
        ..warning('Line $i')
        ..error('Line $i');
    }
    await toggle(tester);
    expect(tester.takeException(), isNull);
    final line = tester.getCenter(find.text('Log')).dy;
    final filters = [
      find.widgetWithText(TextField, 'Filter'),
      for (final level in LogLevel.values) find.text('${level.label} 1200'),
    ];
    for (final filter in filters) {
      expect(tester.getCenter(filter).dy, closeTo(line, 1));
    }
    // Between two filters
    await tester.tapAt(tester.getTopRight(filters.first) + const Offset(3, 9));
    await settle(tester);
    expect(filters.first, findsOneWidget);
    await toggle(tester);
    expect(filters.first, findsNothing);
  });

  testWidgets('the search field and the level buttons have the same height',
      (tester) async {
    // What desktop platforms use, unlike the platform of the tests.
    await open(tester, density: VisualDensity.compact);
    await toggle(tester);
    final field = tester.getSize(find.widgetWithText(TextField, 'Filter'));
    for (final level in LogLevel.values) {
      final button = tester.getSize(find.ancestor(
          of: find.text('${level.label} 0'),
          matching: find.bySubtype<OutlinedButton>()));
      expect(button.height, field.height);
    }
  });

  testWidgets('it follows new entries until the user scrolls up',
      (tester) async {
    await open(tester);
    for (var i = 0; i < 200; i++) {
      log().info('entry $i');
    }
    await toggle(tester);
    expect(find.text('entry 199'), findsOneWidget);
    log().info('entry 200');
    await settle(tester);
    expect(find.text('entry 200'), findsOneWidget);
    expect(find.text('Jump to latest'), findsNothing);

    await tester.drag(find.text('entry 199'), const Offset(0, 100));
    await settle(tester);
    final reading = tester.getTopLeft(find.text('entry 195'));
    for (var i = 201; i < 240; i++) {
      log().info('entry $i');
    }
    await settle(tester);
    expect(tester.getTopLeft(find.text('entry 195')), reading);
    expect(find.text('entry 239'), findsNothing);
    await tester.tap(find.text('Jump to latest'));
    await settle(tester);
    expect(find.text('entry 239'), findsOneWidget);
    expect(find.text('Jump to latest'), findsNothing);
  });

  for (final listView in [false, true]) {
    testWidgets(
        'an opened failure leads to its mod in the ${listView ? 'list' : 'grid'}',
        (tester) async {
      await open(tester, listView: listView);
      final copied = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          copied.add((call.arguments as Map)['text'] as String);
        }
        return null;
      });
      log().error('Game 64: Image not downloaded',
          details: {'URL': 'https://example.org/64.png'}, mod: named('Game 64'));
      container.read(modsSearchQueryProvider.notifier).state = 'Game 1';
      container
          .read(sortAndFilterProvider.notifier)
          .addFilteredModFolder('Elsewhere');
      await toggle(tester);
      final card = listView ? ModsListItem : ModsGridCard;
      final shown = find.ancestor(
          of: find.textContaining('Game 64'), matching: find.byType(card));
      expect(shown, findsNothing);

      expect(find.textContaining('64.png'), findsNothing);
      await tester.tap(find.text('Game 64: Image not downloaded'));
      await settle(tester);
      expect(find.textContaining('https://example.org/64.png'), findsOneWidget);
      await tester.tap(find.text('Copy details'));
      expect(copied.single, contains('URL: https://example.org/64.png'));

      // The line stays open. The message about the copy goes away.
      await tester.tap(find.text('Backups'));
      await settle(tester);
      await tester.pump(const Duration(seconds: 5));
      await settle(tester);
      await tester.ensureVisible(find.text('Go to mod'));
      await settle(tester);
      await tester.tap(find.text('Go to mod'));
      await settle(tester);
      expect(container.read(showBackupsProvider), isFalse);
      expect(container.read(selectedModProvider)?.saveName, 'Game 64');
      expect(container.read(modsSearchQueryProvider), isEmpty);
      expect(shown, findsOneWidget);
      expect(shown.hitTestable(), findsOneWidget);
    });
  }

  testWidgets('an opened line stays where it is while others arrive',
      (tester) async {
    await open(tester);
    for (var i = 0; i < 30; i++) {
      log().error('entry $i', details: {'URL': 'https://example.org/$i'});
    }
    await toggle(tester);
    final before = tester.getTopLeft(find.text('entry 27'));
    await tester.tap(find.text('entry 27'));
    await settle(tester);
    log().info('entry 30');
    await settle(tester);
    expect(tester.getTopLeft(find.text('entry 27')), before);
    expect(find.text('Jump to latest'), findsOneWidget);
  });

  testWidgets('an error that nothing catches is logged', (tester) async {
    await open(tester);
    PlatformDispatcher.instance.onError!(
        StateError('Out of cards'), StackTrace.current);
    await settle(tester);
    expect(find.text('Unexpected error: Out of cards'), findsOneWidget);
  });

  testWidgets('going to a save switches to the saves', (tester) async {
    await open(tester);
    log().error('Evening: failed', mod: named('Evening'));
    await toggle(tester);
    await tester.tap(find.text('Evening: failed'));
    await settle(tester);
    await tester.tap(find.text('Go to save'));
    await settle(tester);
    expect(container.read(selectedModTypeProvider), ModTypeEnum.save);
    expect(container.read(selectedModProvider)?.saveName, 'Evening');
  });

  testWidgets('dragging changes the height, and the list keeps its half',
      (tester) async {
    await open(tester);
    await toggle(tester);
    final handle = find.byWidgetPredicate((widget) =>
        widget is MouseRegion && widget.cursor == SystemMouseCursors.resizeRow);
    final before = container.read(logPanelProvider).height;
    await tester.drag(handle, const Offset(0, -60));
    await settle(tester);
    expect(container.read(logPanelProvider).height, greaterThan(before));
    await tester.drag(handle, const Offset(0, -2000));
    await settle(tester);
    expect(tester.getTopLeft(handle).dy, greaterThan(300));
  });

  for (final size in const [Size(854, 480), Size(500, 300)]) {
    testWidgets('fits in a window of $size', (tester) async {
      await open(tester, size: size);
      log().error('Game 12: ${'failed ' * 50}', mod: named('Game 12'));
      await settle(tester);
      expect(tester.takeException(), isNull);
      await toggle(tester);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('clearing empties the panel', (tester) async {
    await open(tester);
    log().error('Game 12: failed');
    await toggle(tester);
    await tester.tap(find.byTooltip('Clear the panel. The log file stays.'));
    await settle(tester);
    expect(find.text('Nothing yet'), findsOneWidget);
    expect(container.read(logProvider).counts[LogLevel.error] ?? 0, 0);
  });
}
