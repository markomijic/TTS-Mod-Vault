import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/app/startup/splash_page.dart';
import 'package:tts_mod_vault/src/app/help/help_dialog.dart';
import 'package:tts_mod_vault/src/app/updates/startup_update.dart';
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
  _Storage(this.mods, {this.updates = false});
  final String mods;
  final bool updates;

  @override
  Future<void> initializeStorage() async {}
  @override
  Map<String, dynamic> getSettings() => {'checkForUpdatesOnStart': updates};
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

class _BrokenPicker extends FilePickerPlatform {
  @override
  Future<Uri?> pickDirectory({
    String? dialogTitle,
    String? initialDirectory,
    AndroidOptions androidOptions = const AndroidOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async => throw UnsupportedError('No file dialog');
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
  Future<void> launch(
    WidgetTester tester,
    Future<String> Function() lookup, {
    bool enabled = true,
    bool configured = true,
  }) async {
    final library = _Library();
    await IOOverrides.runZoned(() async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            storageProvider.overrideWithValue(
              _Storage('Mods', updates: enabled),
            ),
            backupCacheProvider.overrideWithValue(_Cache()),
            modsProvider.overrideWith(() => library),
            updateChecksProvider.overrideWith((_) => UpdateChecks(lookup)),
          ],
          child: MaterialApp(
            home: const SplashPage(),
            routes: {
              '/vault': (_) => const StartupUpdatePrompt(child: Text('Vault')),
            },
          ),
        ),
      );
      await tester.pumpAndSettle(
        const Duration(milliseconds: 100),
        EnginePhase.sendSemanticsUpdate,
        const Duration(seconds: 2),
      );
    }, createDirectory: (_) => _Directory(configured));
    expect(library.loads, configured ? 1 : 0);
    expect(find.text(configured ? 'Vault' : 'Load'), findsOneWidget);
  }

  final prompt = find.textContaining('Latest version: 99.0.0');
  testWidgets(
    'a slow update check never blocks loading or covers another dialog',
    (tester) async {
      final response = Completer<String>();
      var calls = 0;
      await launch(tester, () {
        calls++;
        return response.future;
      });
      final context = tester.element(find.text('Vault'));
      showDialog<void>(
        context: context,
        builder: (_) => const AlertDialog(title: Text('Busy')),
      );
      await tester.pumpAndSettle();
      response.complete('v99.0.0');
      await tester.pumpAndSettle();
      expect(prompt, findsNothing);
      Navigator.pop(context);
      await tester.pumpAndSettle();
      expect(prompt, findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(prompt, findsNothing);
      expect(calls, 1);
    },
  );

  testWidgets('a fast release result waits for the Vault', (tester) async {
    await launch(tester, () async => 'v99.0.0');
    expect(prompt, findsOneWidget);
  });

  testWidgets('disabled startup checks make no request', (tester) async {
    await launch(tester, () => fail('unexpected lookup'), enabled: false);
    expect(prompt, findsNothing);
  });

  testWidgets('a pending lookup cannot delay folder selection', (tester) async {
    final response = Completer<String>();
    await launch(tester, () => response.future, configured: false);
    response.complete('v99.0.0');
    await tester.pumpAndSettle();
    expect(prompt, findsNothing);
  });

  testWidgets(
    'a failed startup check while Help is open allows a fresh retry',
    (tester) async {
      final response = Completer<String>();
      var calls = 0;
      await launch(tester, () {
        calls++;
        return calls == 1 ? response.future : Future.value('v99.0.0');
      });
      final context = tester.element(find.text('Vault'));
      final checks = ProviderScope.containerOf(
        context,
        listen: false,
      ).read(updateChecksProvider.notifier);
      showHelpDialog(context, checks.manual);
      await tester.pumpAndSettle();
      // The release client maps timeouts and failed responses to an empty tag.
      response.complete('');
      await tester.pumpAndSettle();
      expect(prompt, findsNothing);
      await tester.tap(find.text('Check for updates'));
      await tester.pumpAndSettle();
      expect(calls, 2);
      expect(prompt, findsOneWidget);
    },
  );

  testWidgets('manual check claims the pending startup result', (tester) async {
    final response = Completer<String>();
    var calls = 0;
    await launch(tester, () {
      calls++;
      return response.future;
    });
    final container = ProviderScope.containerOf(
      tester.element(find.text('Vault')),
      listen: false,
    );
    final manual = container.read(updateChecksProvider.notifier).manual();
    expect(
      await container.read(updateChecksProvider.notifier).manual(),
      isNull,
    );
    response.complete('v99.0.0');
    await tester.pumpAndSettle();
    expect(await manual, 'v99.0.0');
    expect(calls, 1);
    expect(prompt, findsNothing);
  });

  testWidgets('a failed check is only reported when somebody asked', (
    tester,
  ) async {
    await launch(tester, () async => throw const SocketException('offline'));
    expect(tester.takeException(), isNull);
    expect(prompt, findsNothing);
    late BuildContext page;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) {
              page = context;
              return const SizedBox();
            },
          ),
        ),
      ),
    );
    showHelpDialog(page, () async => throw const SocketException('offline'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.update));
    await tester.pumpAndSettle();
    expect(find.textContaining("Couldn't check for updates"), findsOneWidget);
    expect(find.text('No new updates found'), findsNothing);
  });

  testWidgets('late completion after disposal does not open a dialog', (
    tester,
  ) async {
    final response = Completer<String>();
    await launch(tester, () => response.future);
    await tester.pumpWidget(const SizedBox());
    response.complete('v99.0.0');
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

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

    await checkVisible('Choose TTS data folder');
    final checkbox = find.byType(Checkbox);
    await tester.ensureVisible(checkbox);
    await tester.pumpAndSettle();
    await tester.tap(checkbox);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await checkVisible('Choose Mods folder');
    await checkVisible('Choose Saves folder');
    await checkVisible('Exit');
    await checkVisible('Load');
  });

  testWidgets('a picker that fails leaves the page usable', (tester) async {
    final previous = FilePickerPlatform.instance;
    addTearDown(() => FilePickerPlatform.instance = previous);
    FilePickerPlatform.instance = _BrokenPicker();
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: SelectDirectoriesWidget(
              initialModsDirExists: false,
              initialSavesDirExists: false,
              onLoad: () async {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    Future<void> press(String label) async {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text(label).hitTestable(), findsOneWidget);
    }

    await press('Choose TTS data folder');
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    await press('Choose Mods folder');
    await press('Choose Saves folder');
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
        final intro = find.textContaining('Choose them yourself');
        final modsLabel = find.text('Mods folder: $mods');
        final wideHeight = tester.getSize(modsLabel).height;
        await tester.tap(find.text('Choose Saves folder'));
        await tester.pumpAndSettle();
        expect(tester.widget<ElevatedButton>(load).enabled, isTrue);
        final paths = [modsLabel, find.text('Saves folder: $saves')];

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
