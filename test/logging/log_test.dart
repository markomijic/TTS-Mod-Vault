import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show cleanupProvider, deleteAssetsProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show
        backupCacheProvider,
        backupProvider,
        existingBackupsProvider,
        importBackupProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart';
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/logging/failure_reason.dart';
import 'package:tts_mod_vault/src/logging/log.dart' show Log;
import 'package:tts_mod_vault/src/logging/log_entry.dart';
import 'package:tts_mod_vault/src/logging/log_providers.dart';
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/storage/data_folder.dart' show DataFolder;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show dataFolderProvider, storageProvider;

void main() {
  late ProviderContainer container;
  late Directory root;
  late Directory backups;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('vault-log-actions-');
    container = ProviderContainer();
    addTearDown(() async {
      container.dispose();
      await Hive.close();
      await root.delete(recursive: true);
    });
    for (final folder in ['Mods/Workshop', 'Mods/Images', 'Saves']) {
      await Directory(p.join(root.path, folder)).create(recursive: true);
    }
    backups = await Directory(p.join(root.path, 'Backups')).create();
    Hive.init(p.join(root.path, 'Hive'));
    await container.read(storageProvider).initializeStorage();
    await container.read(backupCacheProvider).initialize();
    final dirs = container.read(directoriesProvider.notifier);
    await dirs.isModsDirectoryValid(p.join(root.path, 'Mods'));
    await dirs.isSavesDirectoryValid(p.join(root.path, 'Saves'));
    dirs.updateBackupsDirectory(backups.path);
    await container.read(modsProvider.future);
  });

  Log log() => container.read(logProvider.notifier);

  List<LogEntry> entries() => container.read(logProvider).entries;

  /// The level and text of what was logged since the last call.
  List<String> lines() {
    final result = [
      for (final entry in entries()) '${entry.level.name}: ${entry.message}',
    ];
    log().clear();
    return result;
  }

  File image(String name) =>
      File(p.join(root.path, 'Mods', 'Images', 'httpsexampleorg$name.png'));

  /// Entries with the images `ok`, `gone` and `page` each.
  Future<List<Mod>> library(List<String> names) async {
    for (final name in names) {
      await File(p.join(root.path, 'Mods', 'Workshop', '$name.json'))
          .writeAsString('{"SaveName":"$name","EpochTime":1700000000,'
              '"FaceURL":"https://example.org/ok$name",'
              '"BackURL":"https://example.org/gone$name",'
              '"DiffuseURL":"https://example.org/page$name"}');
    }
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    log().clear();
    return library.getAllMods()
      ..sort((a, b) => a.saveName.compareTo(b.saveName));
  }

  void serve() {
    container.read(downloadProvider.notifier).dio.interceptors.add(
      InterceptorsWrapper(onRequest: (options, handler) {
        final path = options.uri.path;
        final isGone = path.startsWith('/gone');
        final headers = {
          if (path.startsWith('/page')) 'content-type': ['text/html'],
        };
        final response = Response<dynamic>(
          requestOptions: options,
          statusCode: isGone ? 404 : 200,
          headers: Headers.fromMap(headers),
          data: ResponseBody.fromBytes(
              path.startsWith('/page') ? '<html>'.codeUnits : [1, 2, 3], 200,
              headers: headers),
        );
        if (isGone && !options.validateStatus(404)) {
          handler.reject(DioException.badResponse(
            statusCode: 404,
            requestOptions: options,
            response: response,
          ));
        } else {
          handler.resolve(response);
        }
      }),
    );
  }

  test('a download names each file that failed, and why', () async {
    serve();
    final mods = await library(['Catan']);
    await container.read(downloadProvider.notifier).downloadAllFiles(mods.single);
    final failures = entries()
        .where((entry) => entry.level == LogLevel.error)
        .toList();
    expect(failures.map((entry) => entry.details['URL']).toSet(),
        {'https://example.org/goneCatan', 'https://example.org/pageCatan'});
    expect(failures.map((entry) => entry.mod?.path).toSet(),
        {mods.single.jsonFilePath});
    final all = lines();
    expect(all.first, 'info: Download started: Catan');
    expect(
        all,
        containsAll([
          'error: Catan: Image not downloaded, HTTP 404, not found',
          'error: Catan: Image not downloaded, '
              'the server sent a web page instead of the file',
        ]));
    expect(all.last,
        'warning: Download finished: Catan, 1 file downloaded, 2 failed');
    expect(all, hasLength(4));
  });

  test('a bulk download has one first and last line, and all failures',
      () async {
    serve();
    final mods = await library(['Azul', 'Catan']);
    await container.read(bulkActionsProvider.notifier).downloadAllMods(mods);
    final all = lines();
    expect(all.first, 'info: Bulk download started: 2 mods');
    expect(all.where((line) => line.startsWith('error')), hasLength(4));
    expect(
        all.last,
        'warning: Bulk download finished: 2 of 2 mods done, '
        '2 files downloaded, 4 files failed');
    expect(all, hasLength(6));
  });

  test('backups say where they are, what they lack and why they failed',
      () async {
    final mods = await library(['Catan']);
    final backup = container.read(backupProvider.notifier);
    await backup.createBackup(mods.single,
        backupDirectory: backups.path, replaceExisting: false);
    expect(entries().last.details['Backup'],
        startsWith(backups.path));
    expect(lines(), [
      'info: Backup started: Catan',
      'warning: Backup finished without some assets: Catan, '
          '3 missing, 0 with several matches',
    ]);
    await backup.createBackup(mods.single,
        backupDirectory: backups.path, replaceExisting: false);
    final again = lines();
    expect(again, hasLength(2));
    expect(again.last, startsWith('error: Backup failed: Catan, '));

    for (final kind in ['ok', 'gone', 'page']) {
      await image('${kind}Catan').writeAsString('image');
    }
    final complete = await library(['Catan']);
    await container.read(bulkActionsProvider.notifier).backupAllMods(
        complete,
        BulkBackupBehaviorEnum.replace,
        backups.path,
        PostBackupDeletionEnum.deleteAllAssets,
        false);
    expect(lines(), [
      'info: Bulk backup started: 1 mod',
      'success: Bulk backup finished: 1 of 1 mod backed up, '
          '3 asset files deleted',
    ]);

    await container.read(existingBackupsProvider.notifier).deleteBackup(
        container.read(existingBackupsProvider).backups.single);
    expect(lines(), ['success: Backup deleted: Catan.ttsmod']);
  });

  test('a failed import and JSON import are errors', () async {
    final missing = p.join(root.path, 'gone.ttsmod');
    await container
        .read(bulkActionsProvider.notifier)
        .importBackups(filePaths: [missing]);
    final all = lines();
    expect(all.first, 'info: Import of gone.ttsmod started');
    expect(all[1], startsWith('error: Import failed: gone.ttsmod, '));
    expect(
        all.last,
        'warning: Import of gone.ttsmod finished: 0 asset files restored, '
        'with failures');

    await container.read(importBackupProvider.notifier).importJson(
        p.join(root.path, 'gone.json'), root.path, ModTypeEnum.mod, null);
    expect(lines().last, startsWith('error: JSON import failed: gone.json, '));
  });

  test('cleanup reports its result and leaves the app usable', () async {
    await library(['Catan']);
    final cleanup = container.read(cleanupProvider.notifier);
    final asked = <int>[];
    await cleanup.startCleanup(asked.add);
    expect(asked, isEmpty);
    expect(lines().last, 'success: Cleanup finished: no unused files found');

    final unused = await image('unused').writeAsString('x');
    await cleanup.startCleanup(asked.add);
    expect(asked, [1]);
    expect(container.read(actionInProgressProvider), isTrue);
    cleanup.cancel();
    expect(lines().last, 'info: Cleanup cancelled: no files were deleted');
    expect(await unused.exists(), isTrue);

    await cleanup.startCleanup(asked.add);
    await cleanup.executeDelete();
    expect(await unused.exists(), isFalse);
    expect(lines().last, 'success: Cleanup finished: 1 file deleted');
    expect(container.read(actionInProgressProvider), isFalse);
  });

  test('a file that cannot be deleted is an error, not a success', () async {
    await image('okCatan').writeAsString('image');
    final mods = await library(['Catan']);
    final folder = image('okCatan').parent;
    await Process.run('chmod', ['a-w', folder.path]);
    addTearDown(() => Process.run('chmod', ['u+w', folder.path]));
    final deletion = container.read(deleteAssetsProvider.notifier);
    await deletion.scanModAssets(mods.single);
    await deletion.executeDelete(mods.single);
    final all = lines();
    expect(all.first, 'info: Deleting asset files: Catan');
    expect(all[1],
        startsWith('error: Catan: ${p.basename(image('okCatan').path)} not deleted, '));
    expect(all.last,
        'warning: Asset files deleted: Catan, 0 files, 1 failed');
    deletion.resetState();
    // Clearing the panel must not hide the failure from the last line.
    final bulk = container.read(bulkActionsProvider.notifier).deleteAssetsAllMods(
        mods, PostBackupDeletionEnum.deleteAllAssets);
    log().clear();
    await bulk;
    expect(
        lines().last,
        'warning: Bulk asset deletion finished: 0 files of 1 mod deleted, '
        '1 problem');
  }, skip: Platform.isWindows ? 'Uses POSIX permissions' : false);

  test('changes to an entry are logged, also when they fail', () async {
    final mods = await library(['Azul', 'Catan']);
    final notifier = container.read(modsProvider.notifier);
    await notifier.renameMod(mods.first, 'Azul 2');
    expect(lines(), ['success: Renamed: Azul is now Azul 2']);
    await notifier.saveAsMod(mods.first, p.dirname(mods.first.jsonFilePath), 'Catan');
    expect(lines(),
        ['error: Not saved as mod: Azul, Catan.json is already in the folder']);
    await notifier.deleteMod(mods.last);
    expect(lines(), ['success: Deleted mod: Catan']);
  });

  test('URL updates count only what changed, and name files not renamed',
      () async {
    await image('okCatan').writeAsString('image');
    final mods = await library(['Azul', 'Catan']);
    final notifier = container.read(modsProvider.notifier);
    await notifier.updateUrlPrefixes(
        mods.first, ['https://elsewhere.org/'], 'https://x.org/', true);
    expect(lines(), [
      'info: URL update started: Azul',
      'info: URL update finished: Azul, nothing to change',
    ]);
    final bulk = container.read(bulkActionsProvider.notifier);
    await bulk.updateUrlPrefixesAllMods(
        mods,
        ['http://cloud-3.steamusercontent.com/'],
        'https://steamusercontent-a.akamaihd.net/',
        true);
    expect(lines(),
        contains('success: Bulk URL update finished: 0 of 2 mods changed'));

    // Something with the new name is in the way.
    await Directory(p.join(image('x').parent.path, 'httpsxorgokCatan.png'))
        .create();
    await bulk.updateUrlPrefixesAllMods(
        notifier.getAllMods(), ['https://example.org/okCatan'],
        'https://x.org/okCatan', true);
    final all = lines();
    expect(
        all,
        contains(startsWith(
            'error: Catan: httpsexampleorgokCatan.png not renamed, ')));
    expect(
        all,
        contains('warning: Bulk URL update finished: 1 of 2 mods changed, '
            '1 file not renamed'));
  });

  test('an incomplete file is not blamed on a URL update', () async {
    final mods = await library(['Catan']);
    await File(mods.single.jsonFilePath)
        .writeAsString('{"SaveName":"Catan","FaceURL":"https://exam');
    final notifier = container.read(modsProvider.notifier);
    await notifier.updateUrlPrefixes(
        mods.single, ['https://elsewhere.org/'], 'https://x.org/', false);
    expect(lines().last,
        'error: URLs not updated, the file is incomplete: Catan');
    await notifier.saveAsMod(
        mods.single, p.dirname(mods.single.jsonFilePath), 'Copy');
    expect(lines(), [
      'warning: Saved, but not in the library yet: Catan. Refresh to add it.',
    ]);
  });

  test('Workshop updates and downloads name each mod that failed', () async {
    container.read(downloadProvider.notifier).dio.interceptors.add(
        InterceptorsWrapper(
            onRequest: (options, handler) => handler.resolve(
                Response(requestOptions: options, statusCode: 503))));
    final mods = await library(['1', '2']);
    final download = container.read(downloadProvider.notifier);
    await download.downloadModUpdates(mods: [mods.first]);
    expect(lines(), [
      'info: Mod update started: 1',
      'error: Mod not updated: 1, the Workshop answered with HTTP 503',
    ]);
    await container
        .read(bulkActionsProvider.notifier)
        .updateModsAll(mods, false);
    expect(lines(), [
      'info: Bulk mod update started: 2 mods',
      'error: Mod not updated: 1, the Workshop answered with HTTP 503',
      'error: Mod not updated: 2, the Workshop answered with HTTP 503',
      'warning: Bulk mod update finished: 0 mods updated, '
          '0 already up to date, 2 failed',
    ]);
    await download.downloadModsByIds(
        modIds: ['7'], targetDirectory: p.dirname(mods.first.jsonFilePath));
    expect(lines(), [
      'info: Workshop download started: 1 mod',
      'error: Workshop mod 7: the Workshop answered with HTTP 503',
      'warning: Workshop download finished: 0 of 1 mod downloaded',
    ]);
  });

  test('a bulk URL check lists the invalid URLs of each mod', () async {
    serve();
    final mods = await library(['Azul', 'Catan']);
    await container.read(bulkActionsProvider.notifier).checkUrlsAllMods(mods);
    expect(entries()[1].details['Invalid']!.split('\n').toSet(),
        {'https://example.org/goneAzul', 'https://example.org/pageAzul'});
    expect(lines(), [
      'info: Bulk URL check started: 2 mods',
      'warning: Azul: 2 invalid URLs',
      'warning: Catan: 2 invalid URLs',
      'warning: Bulk URL check finished: 2 of 2 mods checked, 2 with problems',
    ]);
  });

  test('a partial library is one line with the skipped files', () async {
    await library(['Catan']);
    await File(p.join(root.path, 'Saves', 'Cut.json'))
        .writeAsString('{"SaveName":"Cut",');
    await container.read(modsProvider.notifier).loadModsData();
    expect(entries().first.message, 'Loading the library');
    final entry = entries().last;
    expect(entry.level, LogLevel.warning);
    expect(entry.message,
        'Library partly loaded: 1 mod, 0 saves, 1 skipped');
    expect(entry.details['Skipped'], contains('Cut.json'));
  });

  test('only problems that arrive while the panel is closed are unseen',
      () async {
    log()
      ..info('one')
      ..error('two')
      ..warning('three');
    expect(container.read(logProvider).unseenProblems, 2);
    await container.read(logPanelProvider.notifier).toggle();
    expect(container.read(logProvider).unseenProblems, 0);
    log().error('four');
    expect(container.read(logProvider).unseenProblems, 0);
    await container.read(logPanelProvider.notifier).toggle();
    log().error('five');
    expect(container.read(logProvider).unseenProblems, 1);
  });

  test('the oldest entries go when there are too many, and counts follow', () {
    for (var i = 0; i <= Log.maxEntries; i++) {
      i < 500 ? log().error('$i') : log().info('$i');
    }
    final state = container.read(logProvider);
    expect(state.entries.length, Log.maxEntries - 999);
    expect(state.entries.last.message, '${Log.maxEntries}');
    expect(state.counts[LogLevel.error], 0);
    expect(state.counts[LogLevel.info], state.entries.length);
  });

  test('levels and text narrow the shown entries together', () {
    log()
      ..error('Catan: failed', details: {'URL': 'https://example.org/A.png'})
      ..warning('Catan: cancelled')
      ..error('Azul: failed');
    final panel = container.read(logPanelProvider.notifier);
    List<String> shown() =>
        [for (final entry in container.read(shownLogProvider)) entry.message];
    panel.toggleLevel(LogLevel.error);
    expect(shown(), ['Catan: failed', 'Azul: failed']);
    panel.setQuery(' CATAN ');
    expect(shown(), ['Catan: failed']);
    panel.setQuery('a.png');
    expect(shown(), ['Catan: failed']);
    panel
      ..toggleLevel(LogLevel.error)
      ..setQuery('');
    expect(shown(), hasLength(3));
  });

  test('the panel stays open and keeps its height after a restart', () async {
    await container.read(logPanelProvider.notifier).toggle();
    await container.read(logPanelProvider.notifier).setHeight(333);
    final next = ProviderContainer();
    addTearDown(next.dispose);
    await next.read(storageProvider).initializeStorage();
    final panel = next.read(logPanelProvider);
    expect((panel.isOpen, panel.height), (true, 333));
  });

  test('the file is in the data folder and survives clearing the panel',
      () async {
    final folder = p.join(root.path, 'data');
    final withFile = ProviderContainer(overrides: [
      dataFolderProvider.overrideWithValue(
          DataFolder(folder, earlier: () async => null)),
    ]);
    addTearDown(withFile.dispose);
    withFile.read(logProvider.notifier)
      ..error('Catan: failed', details: {'URL': 'https://example.org/a'})
      ..clear();
    await withFile.read(logFileProvider)!.flush();
    expect(
        await File(p.join(folder, 'logs', 'vault.log')).readAsString(),
        endsWith(' ERROR   Catan: failed\n    URL: https://example.org/a\n'));
  });

  test('entries as text keep later lines indented', () {
    final entry = LogEntry(
      id: 0,
      time: DateTime(2026, 1, 2, 3, 4, 5),
      level: LogLevel.error,
      message: 'Catan: failed\nbadly',
      details: {'Invalid': 'a\nb'},
      mod: const LogMod(name: 'Catan', path: '/x.json', type: ModTypeEnum.mod),
    );
    expect(entry.toText(), '''
2026-01-02 03:04:05 ERROR   Catan: failed
      badly
    Invalid: a
      b
    JSON: /x.json''');
  });

  test('reasons are short', () {
    final options = RequestOptions(path: 'https://example.org');
    expect(
        failureReason(DioException.connectionTimeout(
            timeout: const Duration(seconds: 1), requestOptions: options)),
        'the server took too long to answer');
    expect(failureReason(const FormatException('Bad file')), 'Bad file');
    expect(failureReason(StateError('Not ready')), 'Not ready');
    expect(
        failureReason(const FileSystemException(
            'Cannot open', '/a', OSError('No space left', 28))),
        'No space left (/a)');
  });
}
