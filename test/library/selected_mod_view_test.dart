import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart' show StateProvider;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/assets/asset.dart';
import 'package:tts_mod_vault/src/assets/asset_lists.dart';
import 'package:tts_mod_vault/src/assets/asset_type.dart';
import 'package:tts_mod_vault/src/assets/ui/assets_url.dart' show AssetsUrl;
import 'package:tts_mod_vault/src/backups/backup_status.dart';
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show selectedModProvider, sortAndFilterProvider;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/library/ui/filter_button.dart'
    show FilterButton;
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/library/ui/details/selected_mod_view.dart';

Asset _asset(String url, AssetTypeEnum type) =>
    Asset(url: url, fileExists: false, type: type);

Mod _mod({bool hasAudio = true, List<String>? invalidUrls}) => Mod(
      modType: ModTypeEnum.mod,
      jsonFilePath: 'Workshop/1.json',
      jsonFileName: '1',
      parentFolderName: 'Workshop',
      saveName: 'Game',
      backupStatus: ExistingBackupStatusEnum.noBackup,
      createdAtTimestamp: 0,
      lastModifiedTimestamp: 0,
      backup: null,
      dateTimeStamp: null,
      imageFilePath: null,
      assetLists: AssetLists(
        audio: [
          if (hasAudio) _asset('https://example.org/a.mp3', AssetTypeEnum.audio)
        ],
        images: [_asset('https://example.org/b.png', AssetTypeEnum.image)],
      ),
      assetCount: 2,
      existingAssetCount: 0,
      audioVisibility: AudioAssetVisibility.useGlobalSetting,
      hasAudioAssets: true,
      invalidUrls: invalidUrls,
    );

void main() {
  testWidgets('a filter that lost its button hides nothing', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1600, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final shown = StateProvider<Mod>(
        (ref) => _mod(invalidUrls: ['https://example.org/b.png']));
    final container = ProviderContainer.test(overrides: [
      selectedModProvider.overrideWith((ref) => ref.watch(shown)),
    ]);
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: const MaterialApp(home: Scaffold(body: SelectedModView())),
    ));
    await tester.pumpAndSettle();
    expect(find.byType(AssetsUrl), findsNWidgets(2));

    Future<void> press(String label) async {
      await tester.tap(find.widgetWithText(FilterChip, label));
      await tester.pumpAndSettle();
      expect(find.byType(AssetsUrl), findsOneWidget);
    }

    await press('Invalid');
    container.read(shown.notifier).state = _mod();
    await tester.pumpAndSettle();
    expect(find.byType(AssetsUrl), findsNWidgets(2));

    await press('Audio');
    container.read(shown.notifier).state = _mod(hasAudio: false);
    await tester.pumpAndSettle();
    expect(find.byType(AssetsUrl), findsOneWidget);
  });

  testWidgets('the folder filter has a folder as soon as it is added',
      (tester) async {
    final container = ProviderContainer.test(
        overrides: [actionInProgressProvider.overrideWithValue(false)]);
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: const MaterialApp(home: Scaffold(body: FilterButton())),
    ));
    final folders = container.read(sortAndFilterProvider.notifier);
    folders.addModFolder('First');
    await tester.pump();
    folders.addModFolder('Second');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Filters'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Folders'));
    await tester.pumpAndSettle();
    expect(find.text('First'), findsOneWidget);
    expect(find.text('Second'), findsOneWidget);
  });
}
