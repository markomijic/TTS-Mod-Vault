import 'dart:io' show FileSystemException;

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/startup/splash_page.dart';
import 'package:tts_mod_vault/src/storage/data_folder.dart';
import 'package:tts_mod_vault/src/storage/storage.dart';
import 'package:tts_mod_vault/src/storage/storage_providers.dart';

class _Folder extends Fake implements DataFolder {
  Object error = const DataInUse();
  int tries = 0;

  @override
  String get path => '/nowhere';
  @override
  Future<String?> Function() get earlier => () async => null;
  @override
  Future<void> prepare() async {
    tries++;
    throw error;
  }

  @override
  Future<void> startEmpty() async {}
}

class _Storage extends Fake implements Storage {
  int opened = 0;

  @override
  Future<void> initializeStorage() async {
    opened++;
    throw StateError('Stop here');
  }
}

void main() {
  testWidgets('no box opens after a failed copy, unless the user says so',
      (tester) async {
    final folder = _Folder();
    final storage = _Storage();
    await tester.pumpWidget(ProviderScope(
      overrides: [
        dataFolderProvider.overrideWithValue(folder),
        storageProvider.overrideWithValue(storage),
      ],
      child: const MaterialApp(home: SplashPage()),
    ));
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('Another copy of TTS Mod Vault'), findsOneWidget);
    expect(find.text('Start with new settings'), findsNothing);
    folder.error = const FileSystemException('Offline');
    await tester.tap(find.text('Retry'));
    await tester.pump();
    await tester.pump();
    expect((folder.tries, storage.opened), (2, 0));

    await tester.tap(find.text('Start with new settings'));
    await tester.pump();
    await tester.pump();
    expect((folder.tries, storage.opened), (2, 1));
    // Starting without can't help with this one.
    expect(find.textContaining('Stop here'), findsOneWidget);
    expect(find.text('Start with new settings'), findsNothing);
  });
}
