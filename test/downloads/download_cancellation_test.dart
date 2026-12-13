import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:tts_mod_vault/src/downloads/ui/download_validation_dialog.dart';
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart';
import 'package:tts_mod_vault/src/downloads/download.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_type.dart';
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

void main() {
  test('cancel reaches the first scheme probe and stays busy until drained',
      () async {
    final container = ProviderContainer();
    final root = await Directory.systemTemp.createTemp('vault-cancel-');
    final images = await Directory(p.join(root.path, 'Mods', 'Images'))
        .create(recursive: true);
    final download = container.read(downloadProvider.notifier);
    final entered = Completer<RequestOptions>();
    final release = Completer<void>();
    final methods = <String>[];
    addTearDown(() async {
      if (!release.isCompleted) release.complete();
      download.dio.close(force: true);
      container.dispose();
      await root.delete(recursive: true);
    });
    await container
        .read(directoriesProvider.notifier)
        .isModsDirectoryValid(root.path);
    download.dio.interceptors
        .add(InterceptorsWrapper(onRequest: (options, handler) async {
      methods.add(options.method);
      if (!entered.isCompleted) {
        entered.complete(options);
        await release.future;
      }
      handler.resolve(Response(
          requestOptions: options,
          statusCode: 200,
          data: ResponseBody.fromBytes([1, 2, 3], 200)));
    }));
    final first = download.downloadFiles(
        modAssetListUrls: ['example.org/a.png'], type: AssetTypeEnum.image);
    final probe = await entered.future;
    final cancelling = download.cancelAllDownloads();
    final busy = container.read(downloadProvider).isDownloading;
    final overlap = download.downloadFiles(
        modAssetListUrls: ['https://example.org/b.png'],
        type: AssetTypeEnum.image);
    release.complete();
    await cancelling;
    expect((await overlap).status, DownloadStatus.busy);
    expect((await first).status, DownloadStatus.cancelled);
    expect(busy, isTrue);
    expect(probe.cancelToken?.isCancelled, isTrue);
    expect(methods, ['HEAD']);
    expect(container.read(downloadProvider).isDownloading, isFalse);
    expect(await images.list().length, 0);
    final next = await download.downloadFiles(
        modAssetListUrls: ['https://example.org/b.png'],
        type: AssetTypeEnum.image);
    expect(next.status, DownloadStatus.completed);
    expect(next.filenames, hasLength(1));
    expect(methods, ['HEAD', 'GET']);
    expect(container.read(downloadProvider).progress, 0);
    expect(await images.list().length, 1);
  });

  test('bulk cancellation stops before validation, backup, and cleanup',
      () async {
    final root = await Directory.systemTemp.createTemp('vault-bulk-stop-');
    final container = ProviderContainer();
    final download = container.read(downloadProvider.notifier);
    addTearDown(() async {
      download.dio.close(force: true);
      container.dispose();
      await Hive.close();
      await root.delete(recursive: true);
    });
    final backups = await Directory(p.join(root.path, 'backups')).create();
    final workshop = await Directory(p.join(root.path, 'Mods', 'Workshop'))
        .create(recursive: true);
    await Directory(p.join(root.path, 'Saves')).create();
    final file = await File(p.join(workshop.path, '123.json')).writeAsString(
        '{"SaveName":"Example","EpochTime":1700000000,"FaceURL":"https://example.org/test.png"}');
    Hive.init(root.path);
    await container.read(storageProvider).initializeStorage();
    await container.read(backupCacheProvider).initialize();
    final dirs = container.read(directoriesProvider.notifier);
    await dirs.isModsDirectoryValid(root.path);
    await dirs.isSavesDirectoryValid(root.path);
    await container.read(modsProvider.future);
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final bulk = container.read(bulkActionsProvider.notifier);
    final calls = <String>[];
    download.dio.interceptors
        .add(InterceptorsWrapper(onRequest: (options, handler) async {
      calls.add(options.method);
      await bulk.cancelBulkAction();
      handler.reject(
          DioException(requestOptions: options, type: DioExceptionType.cancel));
    }));
    final results = await bulk.downloadAndBackupAllMods(
        library.getAllMods(),
        BulkBackupBehaviorEnum.replace,
        backups.path,
        PostBackupDeletionEnum.deleteAllAssets,
        true);
    expect(calls, ['GET']);
    expect(results, isEmpty);
    expect(await backups.list().length, 0);
    expect(await file.exists(), isTrue);
    expect(container.read(directoriesProvider).backupsDir, isEmpty);
    expect(container.read(actionInProgressProvider), isFalse);
  });

  for (final choice in [
    'Stop',
    'Back up available files',
    'dismiss',
    'closed view'
  ]) {
    testWidgets('cancelled download continuation: $choice', (tester) async {
      final visible = ValueNotifier(true);
      addTearDown(visible.dispose);
      bool? confirmed;
      await tester.pumpWidget(MaterialApp(
          home: ValueListenableBuilder<bool>(
              valueListenable: visible,
              builder: (_, show, child) => show
                  ? Builder(
                      builder: (context) => TextButton(
                          onPressed: () async {
                            confirmed = await confirmBackupAfterCancellation(
                                context, 'Example',
                                cleanup: true);
                          },
                          child: const Text('Start')))
                  : const SizedBox())));
      await tester.tap(find.text('Start'));
      await tester.pumpAndSettle();
      expect(find.textContaining('cleanup'), findsOneWidget);
      if (choice == 'closed view') {
        visible.value = false;
        await tester.pump();
      }
      if (choice == 'dismiss') {
        await tester.tapAt(const Offset(5, 5));
      } else {
        await tester.tap(find.text(
            choice == 'closed view' ? 'Back up available files' : choice));
      }
      await tester.pumpAndSettle();
      expect(confirmed, choice == 'Back up available files');
    });
  }
}
