import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/bulk_actions/results/mod_url_check_result.dart';
import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_url_check_results_dialog.dart';
import 'package:tts_mod_vault/src/downloads/download.dart' show DownloadNotifier;
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/downloads/download_state.dart';
import 'package:tts_mod_vault/src/downloads/ui/download_validation_dialog.dart';
import 'package:tts_mod_vault/src/downloads/validation/download_validation_result.dart';
import 'package:tts_mod_vault/src/settings/ui/settings_dialog.dart'
    show SettingsDialog, SettingsNetworkColumn;
import 'package:tts_mod_vault/src/shared/dio_provider.dart' show dioProvider;
import 'package:tts_mod_vault/src/workshop/ui/download_mod_by_id_dialog.dart';

class _Downloads extends DownloadNotifier {
  _Downloads(super.ref, super.dio);

  var cancels = 0;
  final check = Completer<List<DomainReachabilityResult>>();

  @override
  Future<List<DomainReachabilityResult>> checkAllModAndSaveDomains() =>
      check.future;

  void show(DownloadState shown) => state = shown;

  @override
  Future<void> cancelAllDownloads() async => cancels++;
}

void main() {
  const url = 'https://example.org/a.png';

  testWidgets('a bulk check says which URLs could not be checked',
      (tester) async {
    await tester.pumpWidget(const ProviderScope(
      child: MaterialApp(
        home: BulkUrlCheckResultsDialog(results: [
          ModUrlCheckResult(
              modName: 'Game', invalidUrls: [], uncheckedUrls: [url]),
        ]),
      ),
    ));
    expect(find.text("URL check finished, some URLs couldn't be checked"),
        findsOneWidget);
    expect(find.text('All URLs are valid'), findsNothing);
    await tester.tap(find.textContaining('Game'));
    await tester.pump();
    expect(find.text(url), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a domain counts once, however many mods use it', (tester) async {
    await tester.pumpWidget(ProviderScope(
      child: MaterialApp(
        home: BulkUrlCheckResultsDialog(results: [
          for (final name in ['A', 'B', 'C'])
            ModUrlCheckResult(
                modName: name,
                invalidUrls: [],
                unreachableDomains: ['example.org']),
        ]),
      ),
    ));
    final label = find.text("Domains that can't be reached");
    final column = find.ancestor(of: label, matching: find.byType(Column)).first;
    expect(find.descendant(of: column, matching: find.text('1')), findsOneWidget);
  });

  testWidgets('an invalid font size is reported, not dropped', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1600, 1000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(ProviderScope(
      child: MaterialApp(
        // The test font is wider than a real one.
        builder: (context, child) => MediaQuery.withClampedTextScaling(
          maxScaleFactor: 0.5,
          child: child!,
        ),
        home: const Scaffold(body: SettingsDialog()),
      ),
    ));
    await tester.pump();
    final field = find.byWidgetPredicate(
        (widget) => widget is TextField && widget.controller?.text == '12.0',
        skipOffstage: false);
    tester.widget<TextField>(field).controller!.text = '0.5';
    await tester.tap(find.text('Save'));
    await tester.pump();
    expect(find.text('Enter a font size between 1 and 99'), findsOneWidget);
    expect(find.byType(SettingsDialog), findsOneWidget);
  });

  testWidgets('a download says which URLs could not be checked',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () => showDownloadValidationResultsDialog(context, const [
            DownloadValidationResult(modName: 'Game', uncheckedUrls: [url]),
          ]),
          child: const Text('Show'),
        ),
      ),
    ));
    await tester.tap(find.text('Show'));
    await tester.pumpAndSettle();
    expect(find.text("URLs that couldn't be checked"), findsOneWidget);
    expect(find.text(url), findsOneWidget);
  });

  testWidgets('a Workshop download stays open until it ends or is cancelled',
      (tester) async {
    late _Downloads downloads;
    await tester.pumpWidget(ProviderScope(
      overrides: [
        downloadProvider.overrideWith(
            (ref) => downloads = _Downloads(ref, ref.watch(dioProvider))),
      ],
      child: MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showDialog<void>(
                context: context, builder: (_) => const DownloadModsDialog()),
            child: const Text('Show'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('Show'));
    await tester.pumpAndSettle();
    downloads.show(const DownloadState(isDownloadingMods: true, progress: 0.5));
    await tester.pump();
    await tester.tapAt(const Offset(2, 2));
    await tester.pumpAndSettle();
    expect(find.byType(DownloadModsDialog), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    expect(downloads.cancels, 1);
    downloads.show(const DownloadState());
    await tester.pump();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.byType(DownloadModsDialog), findsNothing);
  });

  testWidgets('leaving the settings page ends the domain check',
      (tester) async {
    late _Downloads downloads;
    final page = ValueNotifier(true);
    final text = TextEditingController(), focus = FocusNode();
    final number = ValueNotifier(5), domains = ValueNotifier(<String>[]);
    for (final item in [page, text, focus, number, domains]) {
      addTearDown(item.dispose);
    }
    await tester.pumpWidget(ProviderScope(
      overrides: [
        downloadProvider.overrideWith(
            (ref) => downloads = _Downloads(ref, ref.watch(dioProvider))),
      ],
      child: MaterialApp(
        home: Scaffold(
          body: ValueListenableBuilder(
            valueListenable: page,
            builder: (_, isShown, _) => isShown
                ? SettingsNetworkColumn(
                    textFieldController: text,
                    textFieldFocusNode: focus,
                    numberValue: number,
                    ignoredDomains: domains,
                  )
                : const SizedBox(),
          ),
        ),
      ),
    ));
    final button = find.byIcon(Icons.travel_explore);
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    page.value = false;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 10));
    expect(downloads.cancels, 1);
    expect(tester.takeException(), isNull);
    downloads.check.complete([]);
    await tester.pump();
  });
}
