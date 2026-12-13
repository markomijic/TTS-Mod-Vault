import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_results.dart';
import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_url_check_results_dialog.dart';
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart';
import 'package:tts_mod_vault/src/bulk_actions/results/mod_url_check_result.dart';
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;

void main() {
  test('empty bulk requests need no Flutter context and leave actions idle',
      () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final bulk = container.read(bulkActionsProvider.notifier);
    final urls = await bulk.checkUrlsAllMods([]);
    expect(urls.results, isEmpty);
    expect(urls.wasCancelled, isFalse);
    final updates = await bulk.updateModsAll([], false);
    expect(updates.results, isEmpty);
    expect(
        container.read(bulkActionsProvider).status, BulkActionsStatusEnum.idle);
  });

  for (final mode in ['completed', 'cancelled', 'disposed']) {
    testWidgets('bulk result after selection changes: $mode', (tester) async {
      final pending = Completer<BulkResult<ModUrlCheckResult>>();
      final selected = ValueNotifier(true);
      addTearDown(selected.dispose);
      await tester.pumpWidget(ProviderScope(
          child: MaterialApp(
              home: Scaffold(
        body: ValueListenableBuilder<bool>(
            valueListenable: selected,
            builder: (_, active, child) => active
                ? Builder(
                    builder: (context) => TextButton(
                        onPressed: () {
                          presentUrlChecks(context, pending.future);
                          selected.value = false;
                        },
                        child: const Text('Check')))
                : const Text('Changed')),
      ))));
      await tester.tap(find.text('Check'));
      await tester.pump();
      expect(find.text('Changed'), findsOneWidget);
      if (mode == 'disposed') await tester.pumpWidget(const SizedBox());
      pending.complete((
        results: const [ModUrlCheckResult(modName: 'Game', invalidUrls: [])],
        wasCancelled: mode == 'cancelled'
      ));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      if (mode == 'disposed') {
        expect(find.byType(BulkUrlCheckResultsDialog), findsNothing);
      } else {
        expect(find.byType(BulkUrlCheckResultsDialog), findsOneWidget);
        expect(
            find.text(mode == 'cancelled'
                ? 'URL Check Cancelled'
                : 'URL Check Complete'),
            findsOneWidget);
      }
    });
  }
}
