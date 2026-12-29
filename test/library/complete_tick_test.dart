import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/assets/asset_lists.dart';
import 'package:tts_mod_vault/src/backups/backup_status.dart';
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/library/ui/grid/mods_grid.dart';
import 'package:tts_mod_vault/src/library/ui/list/mods_list_item.dart';
import 'package:tts_mod_vault/src/settings/directories/directories_state.dart';
import 'package:tts_mod_vault/src/settings/settings.dart';
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show settingsProvider;
import 'package:tts_mod_vault/src/settings/settings_state.dart';
import 'package:tts_mod_vault/src/settings/ui/settings_dialog.dart';

class _Settings extends SettingsNotifier {
  _Settings(super.ref, SettingsState settings) {
    state = settings;
  }

  @override
  Future<void> saveSettings(
    SettingsState newState, {
    DirectoriesState? directories,
  }) async => state = newState;
}

Mod _entry(ModTypeEnum type, {required int missing, int count = 2}) => Mod(
  modType: type,
  jsonFilePath: '$type/$missing.json',
  jsonFileName: '$missing',
  parentFolderName: 'folder',
  saveName: 'Game',
  backupStatus: ExistingBackupStatusEnum.noBackup,
  createdAtTimestamp: 1,
  lastModifiedTimestamp: 1,
  backup: null,
  dateTimeStamp: null,
  imageFilePath: null,
  assetLists: AssetLists(),
  assetCount: count,
  existingAssetCount: count - missing,
  audioVisibility: AudioAssetVisibility.useGlobalSetting,
  hasAudioAssets: false,
  invalidUrls: const ['https://example.org/a.png'],
);

void main() {
  testWidgets('the settings turn the tick on', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1600, 1000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    late _Settings settings;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsProvider.overrideWith(
            (ref) => settings = _Settings(ref, SettingsState.defaultState()),
          ),
        ],
        child: MaterialApp(
          // The test font is wider than a real one.
          builder: (context, child) => MediaQuery.withClampedTextScaling(
            maxScaleFactor: 0.5,
            child: child!,
          ),
          home: const Scaffold(body: SettingsDialog()),
        ),
      ),
    );
    await tester.tap(find.text('Interface'));
    await tester.pump();
    await tester.tap(find.text('Show a green tick on complete mods and saves'));
    await tester.pump();
    final before = SettingsState.defaultState().toJson();
    await tester.tap(find.text('Save'));
    await tester.pump();
    expect(settings.state.toJson(), {...before, 'showCompleteTick': true});
  });

  for (final isList in [false, true]) {
    testWidgets('the ${isList ? 'list' : 'grid'} only shows the tick when it is '
        'on and no file is missing', (tester) async {
      Future<int> ticks(Mod mod, {bool? isOn}) async {
        await tester.pumpWidget(
          ProviderScope(
            key: UniqueKey(),
            overrides: [
              settingsProvider.overrideWith(
                (ref) => _Settings(
                  ref,
                  SettingsState.fromJson({'showCompleteTick': isOn}),
                ),
              ),
            ],
            child: MaterialApp(
              home: Scaffold(
                body: isList ? ModsListItem(mod: mod) : ModsGrid(mods: [mod]),
              ),
            ),
          ),
        );
        return find.byIcon(Icons.check_circle).evaluate().length;
      }

      for (final type in [ModTypeEnum.mod, ModTypeEnum.save]) {
        final complete = _entry(type, missing: 0);
        expect(await ticks(complete), 0);
        expect(await ticks(complete, isOn: false), 0);
        expect(await ticks(complete, isOn: true), 1);
        expect(await ticks(_entry(type, missing: 1), isOn: true), 0);
        final empty = _entry(type, missing: 0, count: 0);
        expect(await ticks(empty, isOn: true), 1);
      }
      final object = _entry(ModTypeEnum.savedObject, missing: 0);
      expect(await ticks(object, isOn: true), 0);
    });
  }
}
