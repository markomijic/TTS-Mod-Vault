import 'package:flutter/gestures.dart' show PointerScrollEvent;
import 'package:flutter/rendering.dart' show RenderBackdropFilter;
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/assets/asset_lists.dart';
import 'package:tts_mod_vault/src/backups/backup_status.dart';
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/library/reveal_mod.dart';
import 'package:tts_mod_vault/src/library/ui/grid/mods_grid.dart';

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

void main() {
  testWidgets('wheel scrolling pauses only badge blur until the grid settles', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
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
