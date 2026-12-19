import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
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
}
