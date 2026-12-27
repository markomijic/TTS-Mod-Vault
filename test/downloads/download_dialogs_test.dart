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
import 'package:tts_mod_vault/src/shared/dio_provider.dart' show dioProvider;
import 'package:tts_mod_vault/src/workshop/ui/download_mod_by_id_dialog.dart';

class _Downloads extends DownloadNotifier {
  _Downloads(super.ref, super.dio);

  var cancels = 0;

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
}
