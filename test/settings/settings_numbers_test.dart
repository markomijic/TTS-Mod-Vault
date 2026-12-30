import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/settings/directories/directories_state.dart'
    show DirectoriesState;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show settingsProvider;
import 'package:tts_mod_vault/src/settings/settings_state.dart'
    show SettingsState;
import 'package:tts_mod_vault/src/settings/ui/asset_url_font_size.dart'
    show AssetUrlFontSize;
import 'package:tts_mod_vault/src/settings/ui/settings_dialog.dart'
    show SettingsDialog;
import 'package:tts_mod_vault/src/storage/storage.dart' show Storage;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

class _Storage extends Storage {
  _Storage(this.size);

  final double size;
  final saved = <double>[];
  int? downloads;

  @override
  Map<String, dynamic>? getSettings() => {
    ...SettingsState.defaultState().toJson(),
    'assetUrlFontSize': size,
  };

  @override
  Future<void> saveSettings(
    SettingsState state, {
    DirectoriesState? directories,
  }) async {
    // As slow as a busy disk, so clicks come before the last one is saved.
    await Future<void>.delayed(const Duration(milliseconds: 50));
    saved.add(state.assetUrlFontSize);
    downloads = state.concurrentDownloads;
  }
}

void main() {
  late _Storage storage;
  late ProviderContainer container;
  double size() => container.read(settingsProvider).assetUrlFontSize;
  final smaller = find.text('\u22121');
  final larger = find.text('+1');

  Future<void> open(WidgetTester tester, double size, Widget child) async {
    await tester.binding.setSurfaceSize(const Size(1600, 1000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    storage = _Storage(size);
    container = ProviderContainer.test(
      overrides: [storageProvider.overrideWithValue(storage)],
    );
    await container.read(settingsProvider.notifier).initializeSettings();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          // The test font is wider than a real one.
          builder: (context, child) => MediaQuery.withClampedTextScaling(
            maxScaleFactor: 0.5,
            child: child!,
          ),
          home: Scaffold(body: child),
        ),
      ),
    );
  }

  testWidgets('each click counts and is saved without Save', (tester) async {
    await open(tester, 12, const SettingsDialog());
    await tester.tap(find.text('Interface'));
    await tester.pump();
    for (final expected in [13.0, 14.0, 15.0]) {
      await tester.tap(larger);
      expect(size(), expected);
      await tester.pump();
      expect(find.text('$expected'), findsOneWidget);
      final sample = tester.widget<Text>(find.textContaining('https://'));
      expect(sample.style!.fontSize, expected);
    }
    await tester.tap(smaller);
    await tester.pump(const Duration(milliseconds: 60));
    expect(storage.saved, [13, 14, 15, 14]);
  });

  testWidgets('Save keeps the size that was chosen', (tester) async {
    await open(tester, 12, const SettingsDialog());
    await tester.tap(find.text('Interface'));
    await tester.pump();
    await tester.tap(larger);
    await tester.pump(const Duration(milliseconds: 60));
    await tester.tap(find.text('Save'));
    await tester.pump(const Duration(milliseconds: 60));
    expect(size(), 13);
    expect(storage.saved, [13, 13]);
  });

  testWidgets('the size waits while the others are saved', (tester) async {
    await open(tester, 12, const SettingsDialog());
    await tester.tap(find.text('Interface'));
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pump();
    await tester.tap(larger);
    await tester.pump(const Duration(milliseconds: 60));
    expect(size(), 12);
    expect(storage.saved, [12]);
  });

  testWidgets('small steps stay exact and the ends stop', (tester) async {
    bool isOn(Finder label) => tester
        .widget<ElevatedButton>(
          find.ancestor(of: label, matching: find.byType(ElevatedButton)),
        )
        .enabled;
    Future<void> tap(Finder button, double expected) async {
      await tester.tap(button);
      await tester.pump(const Duration(milliseconds: 60));
      expect(size(), expected);
      expect(find.text('$expected'), findsOneWidget);
    }

    final slightlySmaller = find.text('\u22120.1');
    final slightlyLarger = find.text('+0.1');
    await open(tester, 12, const AssetUrlFontSize());
    for (var tenths = 121; tenths <= 135; tenths++) {
      await tap(slightlyLarger, tenths / 10);
    }
    await tap(slightlySmaller, 13.4);
    await tap(smaller, 12.4);

    await tester.pumpWidget(const SizedBox());
    await open(tester, 31.5, const AssetUrlFontSize());
    await tap(larger, 32);
    for (final (button, on) in [
      (smaller, true),
      (slightlySmaller, true),
      (slightlyLarger, false),
      (larger, false),
    ]) {
      expect(isOn(button), on);
    }
    await tester.pumpWidget(const SizedBox());
    await open(tester, 8.1, const AssetUrlFontSize());
    await tap(smaller, 8);
    expect((isOn(slightlySmaller), isOn(slightlyLarger)), (false, true));
  });

  testWidgets('the downloads have the buttons too', (tester) async {
    await open(tester, 12, const SettingsDialog());
    await tester.tap(find.text('Network'));
    await tester.pump();
    for (final icon in [Icons.add, Icons.add, Icons.remove]) {
      await tester.tap(find.byIcon(icon).first);
      await tester.pump();
    }
    expect(storage.downloads, isNull);
    await tester.tap(find.text('Save'));
    await tester.pump(const Duration(milliseconds: 60));
    expect(storage.downloads, 6);
  });

  test('saved numbers outside of the limits move to the nearest one', () {
    for (final (saved, size) in [(1.0, 8.0), (12.3, 12.3), (99.0, 32.0)]) {
      final settings = SettingsState.fromJson({'assetUrlFontSize': saved});
      expect(settings.assetUrlFontSize, size);
    }
    for (final (saved, count) in [(0, 1), (7, 7), (500, 99)]) {
      final settings = SettingsState.fromJson({'concurrentDownloads': saved});
      expect(settings.concurrentDownloads, count);
    }
  });
}
