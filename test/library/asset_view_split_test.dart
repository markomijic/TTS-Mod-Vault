import 'dart:io';

import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/app/theme.dart' show vaultTheme;
import 'package:tts_mod_vault/src/app/vault.dart' show Vault;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show
        backupCacheProvider,
        filteredBackupsProvider,
        selectedBackupPathsProvider;
import 'package:tts_mod_vault/src/backups/ui/grid/backups_grid_card.dart'
    show BackupsGridCard;
import 'package:tts_mod_vault/src/backups/ui/list/backups_list_item.dart'
    show BackupsListItem;
import 'package:tts_mod_vault/src/backups/ui/selected_backup_view.dart'
    show SelectedBackupView;
import 'package:tts_mod_vault/src/library/asset_view_share.dart'
    show AssetViewShare, assetViewShareProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart';
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;
import 'package:tts_mod_vault/src/library/ui/asset_view_split.dart'
    show AssetViewSplit;
import 'package:tts_mod_vault/src/library/ui/details/selected_mod_view.dart'
    show SelectedModView;
import 'package:tts_mod_vault/src/library/ui/grid/mods_grid_card.dart'
    show ModsGridCard;
import 'package:tts_mod_vault/src/library/ui/library_column.dart'
    show LibraryColumn;
import 'package:tts_mod_vault/src/library/ui/list/mods_list_item.dart'
    show ModsListItem;
import 'package:tts_mod_vault/src/library/view_size.dart'
    show ViewSize, viewSizesProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/settings/settings_state.dart'
    show SettingsState;
import 'package:tts_mod_vault/src/shared/widgets/resize_handle.dart'
    show ResizeHandle;
import 'package:tts_mod_vault/src/shared/widgets/scrollbar_strip.dart'
    show ScrollbarStrip;
import 'package:tts_mod_vault/src/storage/storage.dart' show Storage;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

/// Its file can't be written with the fake clock of a widget test.
class _Storage extends Storage {
  _Storage(this.share);

  double? share;
  int saves = 0;

  @override
  double? getAssetViewShare() => share;

  @override
  ({String grid, String list})? getViewSizes() =>
      (grid: 'large', list: 'large');

  @override
  Future<void> saveAssetViewShare(double share) async {
    this.share = share;
    saves++;
  }
}

/// The width of the sidebar with its margins.
const sidebar = 64;

void main() {
  late ProviderContainer container;
  late _Storage storage;

  void resize(WidgetTester tester, Size size) =>
      tester.view.physicalSize = size;

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// The whole window with 60 mods and 60 backups, all made up. The first mod
  /// has 80 images.
  Future<void> open(WidgetTester tester,
      {Size size = const Size(1280, 800),
      bool listView = false,
      double? share}) async {
    resize(tester, size);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    storage = _Storage(share);
    late Directory root;
    await tester.runAsync(() async {
      root = await Directory.systemTemp.createTemp('vault-asset-view-');
      container = ProviderContainer(
          overrides: [storageProvider.overrideWithValue(storage)]);
      for (final folder in ['Mods/Workshop', 'Saves', 'Backups']) {
        await Directory(p.join(root.path, folder)).create(recursive: true);
      }
      for (var i = 10; i < 70; i++) {
        final images = [
          for (var n = 0; n < (i == 10 ? 80 : 1); n++)
            '{"FaceURL":"https://example.org/$i-$n.png"}'
        ];
        await File(p.join(root.path, 'Mods', 'Workshop', '$i.json'))
            .writeAsString('{"SaveName":"Game $i","EpochTime":1700000000,'
                '"ObjectStates":[${images.join(',')}]}');
        await File(p.join(root.path, 'Backups', 'Other $i.ttsmod'))
            .writeAsString('not an archive');
      }
      Hive.init(p.join(root.path, 'Hive'));
      await storage.initializeStorage();
      await container.read(backupCacheProvider).initialize();
      final dirs = container.read(directoriesProvider.notifier);
      await dirs.isModsDirectoryValid(p.join(root.path, 'Mods'));
      await dirs.isSavesDirectoryValid(p.join(root.path, 'Saves'));
      dirs.updateBackupsDirectory(p.join(root.path, 'Backups'));
      await container.read(settingsProvider.notifier).saveSettings(
          SettingsState.fromJson(
              {'useModsListView': listView, 'useBackupsListView': listView}));
      await container.read(modsProvider.future);
      await container.read(modsProvider.notifier).loadModsData();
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
    await settle(tester);
  }

  Finder inCards(Finder finder) =>
      find.descendant(of: find.byType(LibraryColumn), matching: finder);
  final handle = find.byType(ResizeHandle);
  // With the panel around it.
  double assetViewWidth(WidgetTester tester, [Type view = SelectedModView]) =>
      tester.getSize(find.byType(view)).width + AssetViewSplit.inset;
  double cardsWidth(WidgetTester tester) =>
      tester.getSize(find.byType(LibraryColumn)).width;
  ScrollPosition position(WidgetTester tester) => tester
      .widget<Scrollbar>(inCards(find.byType(Scrollbar)))
      .controller!
      .position;

  Future<void> drag(WidgetTester tester, Offset from, List<Offset> by) async {
    final mouse =
        await tester.startGesture(from, kind: PointerDeviceKind.mouse);
    for (final step in by) {
      await mouse.moveBy(step);
      await tester.pump();
    }
    await mouse.up();
    await settle(tester);
  }

  Future<void> dragLine(WidgetTester tester, double by) =>
      drag(tester, tester.getCenter(handle), [Offset(by, 0)]);

  /// The scrollbar of [strip] is outside of [items], the only one there and can
  /// be dragged before anything has scrolled.
  Future<void> checkScrollbar(
      WidgetTester tester, Finder strip, Finder items) async {
    expect(items, findsWidgets);
    final right = tester.getTopRight(strip);
    for (final item in items.evaluate()) {
      final box = item.renderObject! as RenderBox;
      expect(box.localToGlobal(box.size.topRight(Offset.zero)).dx,
          lessThanOrEqualTo(right.dx - ScrollbarStrip.width + 0.01));
    }
    expect(
        find.descendant(
            of: strip,
            matching:
                find.byWidgetPredicate((widget) => widget is RawScrollbar)),
        findsOneWidget);
    final scroll = tester
        .widget<Scrollbar>(
            find.descendant(of: strip, matching: find.byType(Scrollbar)))
        .controller!;
    final before = scroll.offset;
    await drag(tester, right + const Offset(-6, 10), const [Offset(0, 40)]);
    expect(scroll.offset, greaterThan(before));
  }

  final desktop = TargetPlatformVariant.desktop();

  for (final listView in [false, true]) {
    final view = listView ? 'list' : 'grid';
    final modItem = listView ? ModsListItem : ModsGridCard;
    final backupItem = listView ? BackupsListItem : BackupsGridCard;

    testWidgets('the scrollbars of the $view cover no mods and backups',
        (tester) async {
      await open(tester, listView: listView);
      final strip = inCards(find.byType(ScrollbarStrip));
      await checkScrollbar(tester, strip, find.byType(modItem));
      await tester.tap(find.text('Backups'));
      await settle(tester);
      await checkScrollbar(tester, strip, find.byType(backupItem));
    }, variant: desktop);

    testWidgets('the $view keeps its top item when the size changes',
        (tester) async {
      await open(tester, listView: listView);
      final sizes = container.read(viewSizesProvider.notifier);
      Future<void> change(ViewSize size) async {
        await tester.runAsync(() => sizes.set(grid: size, list: size));
        await settle(tester);
      }

      String top() {
        final strip = tester.getRect(inCards(find.byType(ScrollbarStrip)));
        final item = find.byType(modItem).evaluate().firstWhere((element) {
          final box = element.renderObject! as RenderBox;
          return box.localToGlobal(Offset(0, box.size.height / 2)).dy >
              strip.top;
        });
        final widget = item.widget;
        return (widget is ModsListItem
                ? widget.mod
                : (widget as ModsGridCard).mod)
            .saveName;
      }

      // The first of a row in each size.
      position(tester).jumpTo(tester.getSize(find.byType(modItem).first).height *
          (listView ? 20 : 4));
      await settle(tester);
      final before = top();
      await change(ViewSize.medium);
      if (listView) expect(top(), before);
      await change(ViewSize.large);
      expect(top(), before);

      // The end stays the end.
      position(tester).jumpTo(position(tester).maxScrollExtent);
      await settle(tester);
      await tester.runAsync(
          () => sizes.set(grid: ViewSize.small, list: ViewSize.small));
      await tester.pump();
      expect(position(tester).pixels,
          lessThanOrEqualTo(position(tester).maxScrollExtent + 1));
    }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

    testWidgets('the $view stays where it is when nothing scrolls',
        (tester) async {
      await open(tester, listView: listView);
      final before = tester.getRect(find.byType(modItem).first);
      container.read(modsSearchQueryProvider.notifier).state = 'Game 10';
      await settle(tester);
      expect(find.byType(modItem), findsOneWidget);
      expect(tester.getRect(find.byType(modItem)), before);
      expect(position(tester).maxScrollExtent, 0);
      final strip = tester.getRect(inCards(find.byType(ScrollbarStrip)));
      expect(tester.getRect(find.byType(modItem)).right,
          lessThanOrEqualTo(strip.right - ScrollbarStrip.width));
    }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
  }

  testWidgets('the lists of the asset view have a strip too', (tester) async {
    await open(tester);
    final mods = container.read(modsProvider.notifier).getAllMods();
    Mod named(String name) => mods.singleWhere((mod) => mod.saveName == name);
    container.read(modsProvider.notifier).setSelectedMod(named('Game 10'));
    await settle(tester);
    final strip = find.descendant(
        of: find.byType(AssetViewSplit),
        matching: find.byType(ScrollbarStrip));
    await checkScrollbar(tester, strip.last,
        find.textContaining('https://example.org/10-'));

    // Another entry starts at the top.
    container.read(modsProvider.notifier).setSelectedMod(named('Game 11'));
    await settle(tester);
    container.read(modsProvider.notifier).setSelectedMod(named('Game 10'));
    await settle(tester);
    expect(tester.widget<ScrollbarStrip>(strip.last).controller.offset, 0);

    container.read(multiModsProvider.notifier).state = {
      for (final mod in mods) mod.jsonFilePath
    };
    await settle(tester);
    // It shows the last ones first, so back to the top.
    tester.widget<ScrollbarStrip>(strip.last).controller.jumpTo(0);
    await settle(tester);
    final names = find.descendant(
        of: find.byType(SelectedModView),
        matching: find.textContaining('Game '));
    await checkScrollbar(tester, strip.last, names);

    await tester.tap(find.text('Backups'));
    await settle(tester);
    container.read(selectedBackupPathsProvider.notifier).state = {
      for (final backup in container.read(filteredBackupsProvider))
        backup.filepath
    };
    await settle(tester);
    await checkScrollbar(
        tester,
        strip.last,
        find.descendant(
            of: find.byType(SelectedBackupView),
            matching: find.textContaining('Other ')));
  }, variant: desktop);

  testWidgets('the line changes the width, which is saved once',
      (tester) async {
    await open(tester);
    const room = 1280 - sidebar - ResizeHandle.thickness;
    expect(assetViewWidth(tester), closeTo(room / 3, 0.01));
    final cursor = tester.widget<MouseRegion>(
        find.descendant(of: handle, matching: find.byType(MouseRegion)));
    expect(cursor.cursor, SystemMouseCursors.resizeColumn);

    final mouse = await tester.startGesture(tester.getCenter(handle),
        kind: PointerDeviceKind.mouse);
    for (var i = 1; i <= 5; i++) {
      await mouse.moveBy(const Offset(-20, 0));
      await tester.pump();
      expect(assetViewWidth(tester), closeTo(room / 3 + 20 * i, 0.01));
      expect(cardsWidth(tester), closeTo(room * 2 / 3 - 20 * i, 0.01));
    }
    expect(storage.saves, 0);
    await mouse.up();
    await settle(tester);
    expect(assetViewWidth(tester), closeTo(room / 3 + 100, 0.01));
    expect(storage.saves, 1);
    expect(storage.share, closeTo((room / 3 + 100) / room, 0.0001));

    // Only a click.
    await tester.tap(handle);
    await settle(tester);
    expect(storage.saves, 1);
  });

  testWidgets('a drag changes the size of the cards without building them',
      (tester) async {
    await open(tester);
    final card = find.byType(ModsGridCard).first;
    final before = tester.widget(card);
    final size = tester.getSize(card);
    await dragLine(tester, -20);
    expect(tester.widget(card), same(before));
    expect(tester.getSize(card).width, lessThan(size.width));
  });

  testWidgets('both sides keep enough room', (tester) async {
    await open(tester);
    await dragLine(tester, 2000);
    expect(assetViewWidth(tester), AssetViewSplit.minAssetViewWidth + AssetViewSplit.inset);
    await dragLine(tester, -2000);
    expect(cardsWidth(tester), AssetViewSplit.minCardsWidth);
    // Still two columns.
    final cards = find.byType(ModsGridCard);
    expect(tester.getTopLeft(cards.at(1)).dy, tester.getTopLeft(cards.at(0)).dy);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the share stays when the window changes, also a small one',
      (tester) async {
    await open(tester, size: const Size(1600, 800), share: 0.45);
    double room(double window) =>
        window - sidebar - ResizeHandle.thickness;
    expect(assetViewWidth(tester), closeTo(room(1600) * 0.45, 0.01));
    resize(tester, const Size(2000, 800));
    await settle(tester);
    expect(assetViewWidth(tester), closeTo(room(2000) * 0.45, 0.01));

    // The cards need their minimum first.
    resize(tester, const Size(972, 800));
    await settle(tester);
    expect(cardsWidth(tester), AssetViewSplit.minCardsWidth);

    // No room for both, so there is nothing to drag either.
    resize(tester, const Size(854, 480));
    await settle(tester);
    expect(assetViewWidth(tester), closeTo(room(854) / 3, 0.01));
    await dragLine(tester, -50);
    expect(assetViewWidth(tester), closeTo(room(854) / 3, 0.01));
    expect(tester.takeException(), isNull);

    resize(tester, const Size(1600, 800));
    await settle(tester);
    expect(assetViewWidth(tester), closeTo(room(1600) * 0.45, 0.01));
    expect(storage.saves, 0);
  });

  testWidgets('a window that gets too small ends a drag without saving',
      (tester) async {
    await open(tester, size: const Size(1600, 800), share: 0.4);
    double room(double window) =>
        window - sidebar - ResizeHandle.thickness;
    final mouse = await tester.startGesture(tester.getCenter(handle),
        kind: PointerDeviceKind.mouse);
    await mouse.moveBy(const Offset(-50, 0));
    await tester.pump();
    resize(tester, const Size(854, 480));
    await tester.pump();
    await mouse.moveBy(const Offset(-10, 0));
    await tester.pump();
    expect(assetViewWidth(tester), closeTo(room(854) / 3, 0.01));
    await mouse.up();
    await settle(tester);
    for (final window in [1600.0, 2000.0]) {
      resize(tester, Size(window, 800));
      await settle(tester);
      expect(assetViewWidth(tester), closeTo(room(window) * 0.4, 0.01));
    }
    expect(storage.saves, 0);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the backups share the width', (tester) async {
    await open(tester);
    await dragLine(tester, -90);
    final width = assetViewWidth(tester);
    await tester.tap(find.text('Backups'));
    await settle(tester);
    expect(assetViewWidth(tester, SelectedBackupView), width);
    await dragLine(tester, 60);
    await tester.tap(find.text('Mods'));
    await settle(tester);
    expect(assetViewWidth(tester), closeTo(width - 60, 0.01));
  });

  testWidgets('the top row stays in view when the columns change',
      (tester) async {
    await open(tester, size: const Size(1600, 800));
    int columns() => (tester.widget<GridView>(find.byType(GridView)).gridDelegate
            as SliverGridDelegateWithFixedCrossAxisCount)
        .crossAxisCount;
    final grid = tester.getRect(find.byType(GridView));
    final cards = find.byType(ModsGridCard);
    expect(columns(), 4);
    final rowHeight =
        tester.getTopLeft(cards.at(4)).dy - tester.getTopLeft(cards.at(0)).dy;
    position(tester).jumpTo(rowHeight * 6.2);
    await settle(tester);
    // The first one of the top row, by its place in the library.
    final top = container.read(filteredModsProvider)[24];
    final shown = find.byWidgetPredicate(
        (widget) => widget is ModsGridCard && widget.mod == top);
    final start = tester.getTopLeft(shown);
    final offset = position(tester).pixels;
    expect(start.dy, lessThan(grid.top));

    final mouse = await tester.startGesture(tester.getCenter(handle),
        kind: PointerDeviceKind.mouse);
    final seen = <int>{};
    // One frame each, so it may not jump and come back.
    for (final step in [...List.filled(20, -20.0), ...List.filled(20, 20.0)]) {
      await mouse.moveBy(Offset(step, 0));
      await tester.pump();
      seen.add(columns());
      // The toolbar can take more lines, which moves the grid down.
      final top = tester.getTopLeft(find.byType(GridView)).dy;
      final rect = tester.getRect(shown);
      expect(rect.top, closeTo(top - rect.height * 0.2, 6));
    }
    await mouse.up();
    await settle(tester);
    expect(seen, containsAll([2, 3, 4]));
    expect(position(tester).pixels, closeTo(offset, 0.01));

    // After scrolling, the new top row counts.
    position(tester).jumpTo(0);
    await settle(tester);
    await dragLine(tester, -300);
    expect(position(tester).pixels, 0);

    // The end has no empty space below it.
    position(tester).jumpTo(position(tester).maxScrollExtent);
    await settle(tester);
    await dragLine(tester, 300);
    expect(position(tester).pixels,
        lessThanOrEqualTo(position(tester).maxScrollExtent));
    expect(find.text('Game 69'), findsOneWidget);
  });

  testWidgets('the top row of the list stays too', (tester) async {
    await open(tester, listView: true);
    position(tester).jumpTo(700);
    await settle(tester);
    final top = tester.getTopLeft(find.byType(ModsListItem).first);
    final mod = tester.widget<ModsListItem>(find.byType(ModsListItem).first);
    await dragLine(tester, -150);
    expect(tester.getTopLeft(find.byType(ModsListItem).first), top);
    expect(tester.widget<ModsListItem>(find.byType(ModsListItem).first).mod,
        mod.mod);
  });

  test('the share is there after a restart, unless it makes no sense',
      () async {
    final root = await Directory.systemTemp.createTemp('vault-share-');
    addTearDown(() async {
      await Hive.close();
      await root.delete(recursive: true);
    });
    Future<ProviderContainer> start() async {
      await Hive.close();
      Hive.init(root.path);
      final container = ProviderContainer.test();
      await container.read(storageProvider).initializeStorage();
      return container;
    }

    expect((await start()).read(assetViewShareProvider),
        AssetViewShare.standard);
    await (await start()).read(assetViewShareProvider.notifier).set(0.45);
    expect((await start()).read(assetViewShareProvider), 0.45);
    for (final wrong in ['', 'wide', 'NaN', 'Infinity', '-0.2', '0', '1', '7']) {
      await start();
      await Hive.box<String>(Storage.appDataBox)
          .put(Storage.assetViewShareKey, wrong);
      expect((await start()).read(assetViewShareProvider),
          AssetViewShare.standard,
          reason: wrong);
    }
  });
}
