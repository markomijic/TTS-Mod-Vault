import 'dart:io' show Directory, FileSystemException;

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart' show Hive;
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/startup/splash_page.dart';
import 'package:tts_mod_vault/src/storage/storage.dart';
import 'package:tts_mod_vault/src/storage/storage_providers.dart';

class _Storage extends Fake implements Storage {
  Object error = StateError('Stop here');
  int opened = 0;

  @override
  Future<void> initializeStorage() async {
    opened++;
    throw error;
  }
}

void main() {
  testWidgets('says why the data could not be opened, and tries again',
      (tester) async {
    final root = Directory.systemTemp.createTempSync('vault-error-');
    addTearDown(() => root.deleteSync(recursive: true));
    final storage = _Storage();
    Object? folderError = const FileSystemException('Not there', 'X:/Mine');
    await tester.pumpWidget(ProviderScope(
      overrides: [
        findDataFolderProvider.overrideWithValue(() async {
          if (folderError case final error?) throw error;
          return root.path;
        }),
        storageProvider.overrideWithValue(storage),
      ],
      child: const MaterialApp(home: SplashPage()),
    ));
    Future<void> settle() async {
      await tester.pump();
      await tester.pump();
    }

    Future<void> retry() async {
      await tester.tap(find.text('Retry'));
      await settle();
    }

    final container =
        ProviderScope.containerOf(tester.element(find.byType(SplashPage)));
    await settle();
    expect(find.text('Could not open your settings.'), findsOneWidget);
    expect(find.textContaining('X:/Mine'), findsOneWidget);
    // Nothing opens in another place.
    expect((storage.opened, container.read(dataFolderProvider)), (0, null));

    folderError = null;
    storage.error = const FileSystemException('Locked', 'x/appdata.lock');
    await retry();
    expect((storage.opened, container.read(dataFolderProvider)), (1, root.path));
    expect(find.textContaining('Another copy of TTS Mod Vault'), findsOneWidget);

    storage.error = StateError('Stop here');
    await retry();
    expect(storage.opened, 2);
    expect(find.textContaining('Stop here'), findsOneWidget);
    expect(find.textContaining('Another copy'), findsNothing);
    await tester.runAsync(Hive.close);
  });
}
