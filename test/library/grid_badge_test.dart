import 'package:flutter/gestures.dart' show PointerScrollEvent;
import 'package:flutter/rendering.dart' show RenderBackdropFilter;
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/library/view_size.dart'
    show ViewSize, viewSizesProvider;
import 'package:tts_mod_vault/src/assets/asset_lists.dart';
import 'package:tts_mod_vault/src/backups/backup_status.dart';
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart';
import 'package:tts_mod_vault/src/backups/ui/grid/backups_grid.dart';
import 'package:tts_mod_vault/src/backups/ui/select_backup.dart';
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/library/reveal_mod.dart';
import 'package:tts_mod_vault/src/library/ui/grid/mods_grid.dart';
import 'package:tts_mod_vault/src/shared/widgets/scrollbar_strip.dart'
    show ScrollbarStrip;

Mod _save(int i) => Mod(
  modType: ModTypeEnum.save,
  jsonFilePath: 'saves/$i.json',
  jsonFileName: '$i.json',
  parentFolderName: 'saves',
  saveName: 'Game $i',
  backupStatus: ExistingBackupStatusEnum.noBackup,
  createdAtTimestamp: i,
  lastModifiedTimestamp: i,
  backup: null,
  dateTimeStamp: null,
  imageFilePath: null,
  assetLists: AssetLists(),
  assetCount: 10,
  existingAssetCount: i % 10,
  audioVisibility: AudioAssetVisibility.useGlobalSetting,
  hasAudioAssets: false,
);

ExistingBackup _backup(int i) => ExistingBackup(
  filename: 'Archive $i.ttsmod',
  filepath: 'backups/Archive $i.ttsmod',
  parentFolderName: 'backups',
  lastModifiedTimestamp: i,
  totalAssetCount: 1,
  fileSize: 1024,
);

void main() {
  for (final backups in [false, true]) {
    testWidgets(
      '${backups ? "Backup" : "Save"} grid resizes and keeps title rules',
      (tester) async {
        final grid = backups
            ? BackupsGrid(backups: List.generate(8, _backup))
            : ModsGrid(mods: List.generate(8, _save));
        for (final (width, columns) in [(500.0, 1), (501.0, 2), (700.0, 3)]) {
          await tester.pumpWidget(
            ProviderScope(
              overrides: [
                viewSizesProvider.overrideWithBuild(
                  (ref, _) => (grid: ViewSize.large, list: ViewSize.large),
                ),
              ],
              child: MaterialApp(
                home: Scaffold(
                  body: SizedBox(
                    width: width + ScrollbarStrip.width,
                    child: grid,
                  ),
                ),
              ),
            ),
          );
          final layout =
              tester.widget<GridView>(find.byType(GridView)).gridDelegate
                  as SliverGridDelegateWithFixedCrossAxisCount;
          expect(layout.crossAxisCount, columns);
          expect(layout.mainAxisSpacing, 20);
          expect(layout.crossAxisSpacing, 20);
          final title = tester.widget<Text>(
            find.text(backups ? 'Archive 0' : '0.json\nGame 0'),
          );
          expect(title.maxLines, backups ? 5 : null);
          expect(title.overflow, backups ? TextOverflow.ellipsis : null);
        }
      },
    );
  }

  testWidgets('revealing a backup scrolls to its archive path', (tester) async {
    final container = ProviderContainer.test();
    final backups = List.generate(48, _backup);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          home: Scaffold(body: BackupsGrid(backups: backups)),
        ),
      ),
    );
    final target = find.text('Archive 47');
    expect(target, findsNothing);
    container.read(backupToRevealProvider.notifier).state =
        backups.last.filepath;
    await tester.pumpAndSettle();
    expect(container.read(backupToRevealProvider), isNull);
    expect(target.hitTestable(), findsOneWidget);
  });

  testWidgets('wheel scrolling pauses only badge blur until the grid settles', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          viewSizesProvider.overrideWithBuild(
            (ref, _) => (grid: ViewSize.large, list: ViewSize.large),
          ),
        ],
        child: MaterialApp(
          home: Scaffold(body: ModsGrid(mods: List.generate(18, _save))),
        ),
      ),
    );

    RenderBackdropFilter blur(String label) => tester.renderObject(
      find.ancestor(
        of: find.text(label),
        matching: find.byType(BackdropFilter),
      ),
    );
    Future<void> wheel() async {
      await tester.sendEventToBinding(
        PointerScrollEvent(
          position: tester.getCenter(find.byType(GridView)),
          scrollDelta: const Offset(0, 10),
        ),
      );
      await tester.pump();
      await tester.pump();
    }

    expect(blur('0/10').enabled, isTrue);
    await wheel();
    expect(blur('0/10').enabled, isFalse);
    expect(blur('0.json\nGame 0').enabled, isTrue);
    await tester.pump(const Duration(milliseconds: 80));
    await wheel();
    await tester.pump(const Duration(milliseconds: 80));
    expect(blur('1/10').enabled, isFalse);
    await tester.pump(const Duration(milliseconds: 40));
    expect(blur('1/10').enabled, isTrue);

    await wheel();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 150));
    expect(tester.takeException(), isNull);
  });

  testWidgets('revealing a save scrolls the grid and restores the badge', (
    tester,
  ) async {
    final container = ProviderContainer.test();
    final saves = List.generate(48, _save);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          home: Scaffold(body: ModsGrid(mods: saves)),
        ),
      ),
    );
    final target = find.text('47.json\nGame 47');
    expect(target, findsNothing);
    container.read(modToRevealProvider.notifier).state =
        saves.last.jsonFilePath;
    await tester.pump();
    await tester.pump();
    expect(container.read(modToRevealProvider), isNull);
    expect(target, findsOneWidget);
    final filters = find.byType(BackdropFilter);
    expect(
      tester
          .renderObjectList<RenderBackdropFilter>(filters)
          .any((filter) => !filter.enabled),
      isTrue,
    );
    await tester.pump(const Duration(milliseconds: 120));
    expect(
      tester
          .renderObjectList<RenderBackdropFilter>(filters)
          .every((filter) => filter.enabled),
      isTrue,
    );
  });
}
