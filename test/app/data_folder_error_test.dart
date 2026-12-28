import 'dart:io' show Directory, FileSystemException;

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/startup/splash_page.dart';
import 'package:tts_mod_vault/src/storage/data_folder.dart';
import 'package:tts_mod_vault/src/storage/storage.dart';
import 'package:tts_mod_vault/src/storage/storage_providers.dart';

class _Folder extends Fake implements DataFolder {
  Object error = const DataInUse();
  Object? emptyError;
  int tries = 0;

  @override
  String get path => Directory.systemTemp.absolute.path;
  @override
  Future<String?> Function() get earlier => () async => null;
  @override
  Future<void> prepare() async {
    tries++;
    throw error;
  }

  @override
  Future<void> startEmpty() async {
    if (emptyError case final error?) throw error;
  }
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
    folder.error = const CopyFailed(FileSystemException('Offline'));
    await tester.tap(find.text('Retry'));
    await tester.pump();
    await tester.pump();
    expect((folder.tries, storage.opened), (2, 0));
    expect(find.textContaining('Could not copy your settings'), findsOneWidget);
    expect(find.textContaining('Offline'), findsOneWidget);

    folder.error = const CopyFailed(
        CopyProblem(CopyProblemKind.onlyInICloud, 'appdata.hive'));
    await tester.tap(find.text('Retry'));
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('only in iCloud'), findsOneWidget);
    expect(find.textContaining('appdata.hive'), findsOneWidget);

    // Now it's about the new folder, and Retry copies again.
    folder.emptyError = const FileSystemException('Disk full');
    await tester.tap(find.text('Start with new settings'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Could not open your settings.'), findsOneWidget);
    expect(find.text('Start with new settings'), findsNothing);
    await tester.tap(find.text('Retry'));
    await tester.pump();
    await tester.pump();
    expect((folder.tries, storage.opened), (4, 0));
    folder.emptyError = null;

    await tester.tap(find.text('Start with new settings'));
    await tester.pump();
    await tester.pump();
    expect((folder.tries, storage.opened), (4, 1));
    // Starting without can't help with this one.
    expect(find.textContaining('Stop here'), findsOneWidget);
    expect(find.text('Start with new settings'), findsNothing);
  });

  testWidgets('an unknown data folder is not a failed copy', (tester) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [
        dataFolderProvider.overrideWith(
            (ref) => throw const FileSystemException('No current folder')),
      ],
      child: const MaterialApp(home: SplashPage()),
    ));
    await tester.pump();
    await tester.pump();
    expect(find.text('Could not open your settings.'), findsOneWidget);
    expect(find.textContaining('No current folder'), findsOneWidget);
    // The message of Riverpod has two stack traces around it.
    expect(find.textContaining('ProviderException'), findsNothing);
    expect(find.text('Start with new settings'), findsNothing);
  });
}
