import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_type.dart';
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart';
import 'package:tts_mod_vault/src/downloads/download.dart';
import 'package:tts_mod_vault/src/downloads/download_rules.dart' show UrlStatus;
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/downloads/transfer.dart' show pauseUnit;
import 'package:tts_mod_vault/src/library/filtering/sort_and_filter_state.dart'
    show FilterAssetsEnum;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show filteredModsProvider, modsProvider, sortAndFilterProvider;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/settings/settings_state.dart'
    show SettingsState;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

import '../support/fixture_adapter.dart';

void main() {
  const steam = 'https://steamusercontent-a.akamaihd.net/ugc/1/ABC';
  late Directory root, images;
  late ProviderContainer container;
  late DownloadNotifier download;
  late FixtureAdapter adapter;
  late ResponseBody Function(RequestOptions) respond;

  ResponseBody reply(Object body, {int status = 200, String? type}) =>
      ResponseBody.fromBytes(body is String ? utf8.encode(body) : body as List<int>,
          status, headers: {
        if (type != null) 'content-type': [type],
      });

  List<String> asked() =>
      [for (final r in adapter.requests) '${r.method} ${r.uri}'];
  Future<List<String>> files() async =>
      [await for (final file in images.list()) p.basename(file.path)];
  Future<DownloadOutcome> fetch(List<String> urls) => download.downloadFiles(
      modAssetListUrls: urls, type: AssetTypeEnum.image);
  String log() => [
        for (final entry in container.read(logProvider).entries)
          '${entry.message} ${entry.details}'
      ].join('\n');

  setUp(() async {
    pauseUnit = const Duration(milliseconds: 10);
    root = await Directory.systemTemp.createTemp('vault-failures-');
    images = await Directory(p.join(root.path, 'Mods', 'Images'))
        .create(recursive: true);
    await Directory(p.join(root.path, 'Mods', 'Workshop')).create();
    await Directory(p.join(root.path, 'Saves')).create();
    Hive.init(root.path);
    container = ProviderContainer();
    addTearDown(() async {
      container.dispose();
      await Hive.close();
      await root.delete(recursive: true);
    });
    await container.read(storageProvider).initializeStorage();
    await container.read(backupCacheProvider).initialize();
    final dirs = container.read(directoriesProvider.notifier);
    await dirs.isModsDirectoryValid(root.path);
    await dirs.isSavesDirectoryValid(root.path);
    await container.read(modsProvider.future);
    download = container.read(downloadProvider.notifier);
    adapter = FixtureAdapter((request, _) => respond(request));
    download.dio.httpClientAdapter = adapter;
  });

  Future<void> addMod(List<String> urls) async {
    await File(p.join(root.path, 'Mods', 'Workshop', '1.json'))
        .writeAsString(jsonEncode({
      'SaveName': 'Example',
      'EpochTime': 1700000000,
      'ObjectStates': [
        for (final url in urls) {'FaceURL': url}
      ],
    }));
    await container.read(modsProvider.notifier).loadModsData();
  }

  for (final page in {
    'a login page': '<!doctype html><html lang="en">Log in',
    'an empty file': '',
  }.entries) {
    test('${page.key} is a failure and leaves no file', () async {
      respond = (_) => reply(page.value, type: 'text/html');
      final result = await fetch(['https://example.org/a.png']);
      expect(result.failed, 1);
      expect(result.filenames, isEmpty);
      expect(await files(), isEmpty);
    });
  }

  test('an empty file is reported as one', () async {
    respond = (_) => reply('');
    expect((await fetch(['https://example.org/a.png'])).failed, 1);
    expect(log(), contains('empty file'));
  });

  test('links with the same file name share one download', () async {
    respond = (_) => reply([1, 2, 3]);
    final result =
        await fetch(['https://example.org/a-b', 'https://example.org/ab']);
    expect(result.failed, 0);
    expect(asked(), ['GET https://example.org/a-b']);
    expect(await files(), ['httpsexampleorgab.png']);
  });

  test('the next link with the same file name helps if one fails', () async {
    respond = (request) =>
        request.uri.path == '/a-b' ? reply('', status: 404) : reply([1, 2, 3]);
    final result =
        await fetch(['https://example.org/a-b', 'https://example.org/ab']);
    expect(result.filenames, hasLength(1));
    expect(result.failed, 0);
    expect(log(), isNot(contains('404')));
    expect(await files(), ['httpsexampleorgab.png']);
  });

  test('a download that breaks off is tried again', () async {
    var attempts = 0;
    final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(server.close);
    server.listen((socket) {
      socket.listen((_) async {
        final complete = ++attempts > 1;
        socket.write('HTTP/1.1 200 OK\r\ncontent-length: 10\r\n'
            'connection: close\r\n\r\n${complete ? '0123456789' : '01234'}');
        await socket.flush();
        socket.destroy();
      }, onError: (_) {});
    });
    download.dio.httpClientAdapter = HttpClientAdapter();
    final result = await fetch(['http://127.0.0.1:${server.port}/a']);
    expect(result.failed, 0, reason: log());
    expect(attempts, 2);
    final file = await images.list().single as File;
    expect(await file.readAsString(), '0123456789');
  });

  test('a link without http:// gives the real reason', () async {
    respond = (_) => reply('', status: 403);
    expect((await fetch(['example.org/a.png'])).failed, 1);
    expect(asked().last, 'GET https://example.org/a.png');
    expect(log(), contains('403'));
  });

  test('without http:// the scheme with a clear answer counts', () async {
    respond = (request) => request.uri.scheme == 'https'
        ? throw DioException.connectionError(
            requestOptions: request, reason: 'refused')
        : reply('', status: 404);
    expect(await download.checkUrl('example.org/a.png'), UrlStatus.invalid);
    expect((await fetch(['example.org/a.png'])).failed, 1);
    expect(log(), contains('404'));
  });

  test('a file that the server calls a web page is still valid', () async {
    const url = 'https://example.org/a.obj';
    respond = (_) => reply('# Blender\nv 1 2 3', type: 'text/html');
    expect(await download.checkUrl(url), UrlStatus.live);
    respond = (_) => reply('<html lang="en">', type: 'text/html');
    expect(await download.checkUrl(url), UrlStatus.invalid);
  });

  test('the scheme can have capital letters', () async {
    respond = (_) => reply([1, 2, 3]);
    expect(await download.checkUrl('HTTP://example.org/a.png'), UrlStatus.live);
    expect((await fetch(['HTTP://example.org/a.png'])).failed, 0);
    expect(asked().toSet(),
        {'HEAD http://example.org/a.png', 'GET http://example.org/a.png'});
  });

  test('lost connections leave a URL unchecked, endless redirects do not',
      () async {
    respond = (request) => throw DioException.receiveTimeout(
        requestOptions: request, timeout: const Duration(seconds: 15));
    expect(await download.checkUrl('https://example.org/a'), UrlStatus.unknown);
    respond = (request) => throw DioException(
        requestOptions: request,
        error: const RedirectException('Redirect limit exceeded', []));
    expect(await download.checkUrl('https://example.org/a'), UrlStatus.invalid);
  });

  test('excluded domains also apply without http://', () async {
    respond = (_) => reply([1, 2, 3]);
    final settings = container.read(settingsProvider.notifier);
    await settings.saveSettings(SettingsState.fromJson({
      ...container.read(settingsProvider).toJson(),
      'ignoredDomains': ['x.com'],
    }));
    final result = await fetch(
        ['https://x.com/1', 'x.com/2', 'https://dropbox.com/3']);
    expect(asked(), ['GET https://dropbox.com/3']);
    expect(result.filenames, hasLength(1));
    expect(result.failed, 0);
  });

  test('a Steam link without the last / is valid if the other one works',
      () async {
    await addMod([steam]);
    // The answer for a missing file depends on the server.
    for (final missing in [
      reply('', status: 404),
      reply('<html>', type: 'text/html'),
    ]) {
      final body = missing;
      respond = (request) => request.uri.path.endsWith('/')
          ? reply([1])
          : reply(body.statusCode == 404 ? '' : '<html>',
              status: body.statusCode,
              type: body.statusCode == 404 ? null : 'text/html');
      final mod = container.read(modsProvider.notifier).getAllMods().single;
      final result = await download.checkModUrlsLive(mod);
      expect(result.invalidUrls, isEmpty);
      expect((await fetch([steam])).failed, 0);
      await images.list().single.then((file) => file.delete());
      await container.read(modsProvider.notifier).loadModsData();
    }
  });

  for (final status in [503, 429]) {
    test('HTTP $status makes no URL invalid', () async {
      const down = 'https://example.org/down.png';
      const gone = 'https://example.org/gone.png';
      await addMod([down]);
      final library = container.read(modsProvider.notifier);
      respond = (request) => reply('',
          status: request.uri.path == '/gone.png' ? 404 : status);

      final result = await download.downloadAllFiles(library.getAllMods().single);
      expect(result.failed, 1);
      expect(library.getAllMods().single.isDownloadComplete, isFalse);
      // Null, so that "Check URLs" doesn't say that everything is fine.
      expect(library.getAllMods().single.invalidUrls, isNull);

      await addMod([down, gone]);
      final check = await download.checkModUrlsLive(library.getAllMods().single);
      expect(check.invalidUrls, [gone]);
      expect(check.uncheckedUrls, [down]);
      expect(log(), contains('1 URL not checked'));
      expect(library.getAllMods().single.isDownloadComplete, isFalse);
      await library.loadModsData();
      expect(library.getAllMods().single.invalidUrls, [gone]);
    }, timeout: const Timeout(Duration(seconds: 30)));
  }

  test('a download only sends its own requests', () async {
    const gone = 'https://example.org/gone.png';
    await addMod([gone]);
    final library = container.read(modsProvider.notifier);
    respond = (_) => reply('', status: 404);
    final results = [
      await download.downloadAllFiles(library.getAllMods().single),
      await download.downloadFiles(
          modAssetListUrls: [gone],
          type: AssetTypeEnum.image,
          mod: library.getAllMods().single),
    ];
    expect([for (final result in results) result.failed], [1, 1]);
    expect(asked(), ['GET $gone', 'GET $gone']);
    expect(log(), contains(gone));
    expect(library.getAllMods().single.invalidUrls, isNull);
    await library.loadModsData();
    expect(library.getAllMods().single.invalidUrls, isNull);
  });

  test('bulk downloads only send their own requests', () async {
    const gone = 'https://example.org/gone.png';
    await addMod([gone]);
    final library = container.read(modsProvider.notifier);
    final bulk = container.read(bulkActionsProvider.notifier);
    final backups = await Directory(p.join(root.path, 'backups')).create();
    respond = (_) => reply('', status: 404);
    await bulk.downloadAllMods(library.getAllMods());
    expect(asked(), ['GET $gone']);
    expect(log(), contains('1 of 1 mod'));
    await bulk.downloadAndBackupAllMods(
        library.getAllMods(),
        BulkBackupBehaviorEnum.replace,
        backups.path,
        PostBackupDeletionEnum.none,
        false);
    expect(asked(), ['GET $gone', 'GET $gone']);
    expect(await backups.list().length, 1);
    expect(library.getAllMods().single.invalidUrls, isNull);
  });

  test('a mod with files on excluded domains sends no request', () async {
    await addMod(['https://x.com/1.png']);
    final settings = container.read(settingsProvider.notifier);
    await settings.saveSettings(SettingsState.fromJson({
      ...container.read(settingsProvider).toJson(),
      'ignoredDomains': ['x.com'],
    }));
    respond = (_) => reply('', status: 404);
    final mod = container.read(modsProvider.notifier).getAllMods().single;
    final result = await download.downloadAllFiles(mod);
    expect(result.status, DownloadStatus.completed);
    expect(result.failed, 0);
    expect(asked(), isEmpty);
  });

  test('a download leaves the known invalid URLs alone', () async {
    const url = 'https://example.org/a.png';
    await addMod([url]);
    final library = container.read(modsProvider.notifier);
    respond = (_) => reply([1, 2, 3]);
    await download.downloadAllFiles(library.getAllMods().single);
    expect(library.getAllMods().single.missingAssetCount, 0);
    library.updateModInvalidUrls(library.getAllMods().single, [url]);
    adapter.requests.clear();

    final result =
        await download.downloadAllFiles(library.getAllMods().single);
    expect(result.status, DownloadStatus.completed);
    expect(asked(), isEmpty);
    expect(library.getAllMods().single.invalidUrls, [url]);
    await library.loadModsData();
    expect(library.getAllMods().single.invalidUrls, [url]);
  });

  test('an earlier wrong result goes away', () async {
    const url = 'https://example.org/a.png';
    await addMod([url]);
    final library = container.read(modsProvider.notifier);
    library.updateModInvalidUrls(library.getAllMods().single, [url]);
    expect(library.getAllMods().single.invalidUrls, [url]);
    respond = (_) => reply('', status: 503);
    await download.checkModUrlsLive(library.getAllMods().single);
    expect(library.getAllMods().single.invalidUrls, isNull);
    await library.loadModsData();
    expect(library.getAllMods().single.invalidUrls, isNull);
  });

  test('an entry with a missing file is not complete, also if its URL is invalid',
      () async {
    const url = 'https://example.org/a.png';
    await addMod([url]);
    final library = container.read(modsProvider.notifier);
    final filters = container.read(sortAndFilterProvider.notifier);
    List<Mod> shown(FilterAssetsEnum filter) {
      filters.addFilteredAssets(filter);
      return container.read(filteredModsProvider);
    }

    expect(container.read(settingsProvider).showCompleteTick, isFalse);
    library.updateModInvalidUrls(library.getAllMods().single, [url]);
    expect(library.getAllMods().single.isDownloadComplete, isFalse);
    expect(shown(FilterAssetsEnum.missing), hasLength(1));
    expect(shown(FilterAssetsEnum.complete), isEmpty);

    respond = (_) => reply([1, 2, 3]);
    await download.downloadAllFiles(library.getAllMods().single);
    expect(library.getAllMods().single.isDownloadComplete, isTrue);
    expect(shown(FilterAssetsEnum.missing), isEmpty);
    expect(shown(FilterAssetsEnum.complete), hasLength(1));
  });
}
