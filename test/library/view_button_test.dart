import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/library/library_section.dart'
    show showBackupsProvider;
import 'package:tts_mod_vault/src/library/ui/view_button.dart' show ViewButton;
import 'package:tts_mod_vault/src/library/view_size.dart'
    show ViewSize, viewSizesProvider;
import 'package:tts_mod_vault/src/settings/directories/directories_state.dart'
    show DirectoriesState;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show settingsProvider;
import 'package:tts_mod_vault/src/settings/settings_state.dart'
    show SettingsState;
import 'package:tts_mod_vault/src/storage/storage.dart' show Storage;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

class _Storage extends Storage {
  SettingsState? saved;

  @override
  Future<void> saveSettings(
    SettingsState state, {
    DirectoriesState? directories,
  }) async => saved = state;
}

void main() {
  test('a larger size never has more columns', () {
    for (var width = 100.0; width < 3000; width += 7) {
      final [small, medium, large] = [
        for (final size in ViewSize.values) size.columns(width),
      ];
      expect(large, greaterThanOrEqualTo(1));
      expect(medium, greaterThanOrEqualTo(large), reason: '$width');
      expect(small, greaterThanOrEqualTo(medium), reason: '$width');
    }
  });

  testWidgets('the grid and the list have their own size', (tester) async {
    final storage = _Storage();
    final container = ProviderContainer.test(
      overrides: [
        storageProvider.overrideWithValue(storage),
        actionInProgressProvider.overrideWithValue(false),
      ],
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: Scaffold(body: ViewButton())),
      ),
    );
    Future<void> tap(String text) async {
      await tester.tap(find.text(text));
      await tester.pumpAndSettle();
    }

    await tap('View');
    await tap('Small');
    expect(container.read(viewSizesProvider), (
      grid: ViewSize.small,
      list: ViewSize.standard,
    ));
    await tap('List');
    expect(storage.saved!.useModsListView, isTrue);
    expect(storage.saved!.useBackupsListView, isFalse);
    await tap('Medium');
    expect(container.read(viewSizesProvider), (
      grid: ViewSize.small,
      list: ViewSize.medium,
    ));

    // The backups are still in a grid.
    container.read(showBackupsProvider.notifier).set(true);
    await tester.pumpAndSettle();
    await tap('Large');
    expect(container.read(viewSizesProvider), (
      grid: ViewSize.large,
      list: ViewSize.medium,
    ));

    // The view isn't part of the settings that get reset.
    await container.read(settingsProvider.notifier).resetToDefaultSettings();
    expect(container.read(settingsProvider).useModsListView, isTrue);
  });

  test('the sizes are there after a restart', () async {
    final root = await Directory.systemTemp.createTemp('vault-sizes-');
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

    const standard = (grid: ViewSize.standard, list: ViewSize.standard);
    expect((await start()).read(viewSizesProvider), standard);
    await (await start())
        .read(viewSizesProvider.notifier)
        .set(grid: ViewSize.medium, list: ViewSize.small);
    expect((await start()).read(viewSizesProvider), (
      grid: ViewSize.medium,
      list: ViewSize.small,
    ));
    for (final wrong in ['', 'large', '{"grid":"huge","list":"wide"}']) {
      await start();
      await Hive.box<String>(Storage.appDataBox)
          .put(Storage.viewSizesKey, wrong);
      expect((await start()).read(viewSizesProvider), standard, reason: wrong);
    }
  });
}
