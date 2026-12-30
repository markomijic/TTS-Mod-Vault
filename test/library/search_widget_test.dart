import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart' show StateProvider;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/app_providers.dart';
import 'package:tts_mod_vault/src/backups/backup_providers.dart';
import 'package:tts_mod_vault/src/library/library_providers.dart';
import 'package:tts_mod_vault/src/library/ui/search.dart';

void main() {
  for (final (name, query) in [
    ('mods', modsSearchQueryProvider),
    ('backups', backupsSearchQueryProvider),
  ]) {
    testWidgets('$name search waits 150 ms from the last edit', (tester) async {
      final container = ProviderContainer.test(
        overrides: [actionInProgressProvider.overrideWithValue(false)],
      );
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            home: Scaffold(body: Search(searchQueryProvider: query)),
          ),
        ),
      );
      await tester.tap(find.byIcon(Icons.search));
      await tester.pump();
      final field = find.byType(TextField);
      await tester.enterText(field, 'C');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.enterText(field, 'Catan');
      await tester.pump(const Duration(milliseconds: 149));
      expect(container.read(query), isEmpty);
      await tester.pump(const Duration(milliseconds: 1));
      expect(container.read(query), 'Catan');

      await tester.enterText(field, 'Cat');
      await tester.tap(find.byIcon(Icons.clear));
      expect(container.read(query), isEmpty);
      await tester.pump(const Duration(milliseconds: 500));
      expect(container.read(query), isEmpty);
    });
  }

  testWidgets('text typed while the app is busy counts afterwards',
      (tester) async {
    final busy = StateProvider<bool>((ref) => true);
    final container = ProviderContainer.test(
      overrides: [
        actionInProgressProvider.overrideWith((ref) => ref.watch(busy)),
      ],
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          home: Scaffold(
            body: Search(searchQueryProvider: modsSearchQueryProvider),
          ),
        ),
      ),
    );
    await tester.tap(find.byIcon(Icons.search));
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'Catan');
    await tester.pump(const Duration(seconds: 1));
    expect(container.read(modsSearchQueryProvider), isEmpty);
    container.read(busy.notifier).state = false;
    await tester.pump();
    expect(container.read(modsSearchQueryProvider), 'Catan');
  });
}
