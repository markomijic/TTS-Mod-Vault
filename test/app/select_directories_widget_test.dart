import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/app/startup/splash_page.dart';
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider;
import 'package:tts_mod_vault/src/backups/catalog/backup_cache.dart';
import 'package:tts_mod_vault/src/library/library.dart' show ModsStateNotifier;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/library/library_state.dart' show ModsState;
import 'package:tts_mod_vault/src/storage/storage.dart';
import 'package:tts_mod_vault/src/storage/storage_providers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/startup/select_directories_widget.dart';

class _Storage extends Fake implements Storage {
  _Storage(this.mods);
  final String mods;

  @override
  Future<void> initializeStorage() async {}
  @override
  Map<String, dynamic> getSettings() => {'checkForUpdatesOnStart': false};
  @override
  String getModsDir() => mods;
  @override
  String getSavesDir() => 'missing';
  @override
  String getBackupsDir() => '';
}

class _Cache extends Fake implements BackupCache {
  @override
  Future<void> initialize() async {}
}

class _Directory extends Fake implements Directory {
  _Directory(this.present);
  final bool present;
  @override
  Future<bool> exists() async => present;
}

class _Picker extends FilePickerPlatform {
  _Picker(this.saves);
  final String saves;

  @override
  Future<Uri?> pickDirectory({
    String? dialogTitle,
    String? initialDirectory,
    AndroidOptions androidOptions = const AndroidOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async => Uri.file(saves);
}

class _Library extends ModsStateNotifier {
  int loads = 0;

  @override
  Future<AsyncValue<ModsState>> loadModsData({
    bool clearCache = false,
    bool persistDirectories = false,
  }) async {
    loads++;
    return state;
  }
}

void main() {
  testWidgets('folder choices stay reachable in a small window', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(280, 180));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: Center(
              child: SelectDirectoriesWidget(
                initialModsDirExists: false,
                initialSavesDirExists: false,
                onLoad: () async {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    Future<void> checkVisible(String label) async {
      final button = find.widgetWithText(ElevatedButton, label);
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      final bounds = tester.getRect(button);
      expect(bounds.left, greaterThanOrEqualTo(0));
      expect(bounds.top, greaterThanOrEqualTo(0));
      expect(bounds.right, lessThanOrEqualTo(280));
      expect(bounds.bottom, lessThanOrEqualTo(180));
      if (label != 'Load') {
        expect(tester.widget<ElevatedButton>(button).enabled, isTrue);
        expect(button.hitTestable(), findsOneWidget);
      }
    }

    await checkVisible('Select TTS data folder');
    final checkbox = find.byType(Checkbox);
    await tester.ensureVisible(checkbox);
    await tester.pumpAndSettle();
    await tester.tap(checkbox);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await checkVisible('Select Mods folder');
    await checkVisible('Select Saves folder');
    await checkVisible('Exit');
    await checkVisible('Load');
  });

  testWidgets(
    'splash picker enables Load after selecting the missing folder and recenters after resizing',
    (tester) async {
      const desktop = Size(1280, 900);
      final root = p.absolute('Tabletop Simulator', 'collection' * 12);
      final mods = p.join(root, 'Mods');
      final saves = p.join(root, 'Saves');
      final library = _Library();
      final previous = FilePickerPlatform.instance;
      addTearDown(() => FilePickerPlatform.instance = previous);
      FilePickerPlatform.instance = _Picker(saves);
      await tester.binding.setSurfaceSize(desktop);
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await IOOverrides.runZoned(() async {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              storageProvider.overrideWithValue(_Storage(mods)),
              backupCacheProvider.overrideWithValue(_Cache()),
              modsProvider.overrideWith(() => library),
            ],
            child: MaterialApp(
              home: const SplashPage(),
              routes: {'/vault': (_) => const Text('Vault opened')},
            ),
          ),
        );
        await tester.pumpAndSettle();
        final load = find.widgetWithText(ElevatedButton, 'Load');
        expect(tester.widget<ElevatedButton>(load).enabled, isFalse);
        final intro = find.textContaining('Mods and/or Saves');
        final modsLabel = find.text('Mods folder path: $mods');
        final wideHeight = tester.getSize(modsLabel).height;
        await tester.tap(find.text('Select Saves folder'));
        await tester.pumpAndSettle();
        expect(tester.widget<ElevatedButton>(load).enabled, isTrue);
        final paths = [modsLabel, find.text('Saves folder path: $saves')];

        await tester.binding.setSurfaceSize(const Size(280, 180));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(load.hitTestable(), findsNothing);
        for (final path in paths) {
          expect(tester.getSize(path).height, greaterThan(wideHeight));
          final text = tester.widget<Text>(path).data!;
          final paragraph = tester.renderObject<RenderParagraph>(path);
          final lastGlyph = paragraph
              .getBoxesForSelection(
                TextSelection(
                  baseOffset: text.length - 1,
                  extentOffset: text.length,
                ),
              )
              .single
              .toRect();
          expect(paragraph.paintBounds.contains(lastGlyph.center), isTrue);
          expect(tester.getRect(path).right, lessThanOrEqualTo(280));
        }

        Future<void> dragToLoad() async {
          for (final target in [...paths, load]) {
            for (
              var i = 0;
              i < 30 && target.hitTestable().evaluate().isEmpty;
              i++
            ) {
              await tester.timedDragFrom(
                const Offset(140, 150),
                const Offset(0, -110),
                const Duration(milliseconds: 600),
              );
              await tester.pumpAndSettle();
            }
            expect(target.hitTestable(), findsOneWidget);
          }
        }

        await dragToLoad();
        await tester.binding.setSurfaceSize(desktop);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        final top = tester.getTopLeft(intro).dy;
        final bottom = desktop.height - tester.getBottomRight(load).dy;
        expect(top, greaterThan(0));
        expect(top, closeTo(bottom, 1));
        expect(tester.getCenter(load).dx, closeTo(desktop.width / 2, 1));
        expect(tester.getCenter(intro).dx, closeTo(desktop.width / 2, 1));

        await tester.binding.setSurfaceSize(const Size(280, 180));
        await tester.pumpAndSettle();
        await dragToLoad();
        await tester.tap(load);
        await tester.pumpAndSettle();
        expect(library.loads, 1);
        expect(find.text('Vault opened'), findsOneWidget);
      }, createDirectory: (path) => _Directory(path == mods || path == saves));
    },
  );
}
