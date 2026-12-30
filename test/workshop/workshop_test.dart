import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:bson/bson.dart' show BsonCodec;
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:image/image.dart' as img;
import 'package:tts_mod_vault/src/shared/dio_provider.dart' show dioProvider;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/workshop/workshop_install.dart';
import 'package:tts_mod_vault/src/shared/platform/json_file.dart';
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider;
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/downloads/transfer.dart' show pauseUnit;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

import '../support/fixture_adapter.dart';

void main() {
  late Directory root;
  late Directory workshop;
  late ProviderContainer container;
  File mod(String id) => File(p.join(workshop.path, '$id.json'));
  const original = '{"SaveName":"Old","EpochTime":1700000000}';

  late FixtureAdapter adapter;
  late Dio dio;
  final requests = <String>[];
  late Map<String, String> fields;
  late int metadataStatus;
  late int fileStatus;
  late bool timeout;
  List<int>? previewBytes;
  List<int>? fileBytes;
  Stream<Uint8List>? endless;

  ResponseBody steam(RequestOptions req, List<int> body) {
    if (req.method == 'POST') {
      fields = Uri.splitQueryString(utf8.decode(body));
      final id = fields['publishedfileids[0]']!;
      return ResponseBody.fromString(
        jsonEncode({
          'response': {
            'publishedfiledetails': [
              {
                'consumer_app_id': 286160,
                'publishedfileid': id,
                if (id != '1')
                  'time_updated': id == '2' ? 1700000060 : 1700000061,
                'title': 'New $id',
                'file_url': 'https://example.org/$id',
                'preview_url': 'https://example.org/preview',
              },
            ],
          },
        }),
        metadataStatus,
      );
    }
    requests.add(req.uri.path);
    if (req.uri.path == '/preview') {
      final bytes = previewBytes;
      if (bytes == null) return ResponseBody.fromString('', 404);
      return ResponseBody.fromBytes(bytes, 200);
    }
    if (timeout) {
      throw DioException.receiveTimeout(
        requestOptions: req,
        timeout: const Duration(seconds: 60),
      );
    }
    if (endless case final body?) return ResponseBody(body, 200);
    return ResponseBody.fromBytes(
      fileBytes ?? BsonCodec.serialize({
        'SaveName': 'Old',
        'ObjectStates': [],
        'Description': 'Žuti 🎲',
      }).byteList,
      fileStatus,
    );
  }

  setUp(() async {
    pauseUnit = const Duration(milliseconds: 10);
    requests.clear();
    metadataStatus = 200;
    fileStatus = 200;
    timeout = false;
    previewBytes = null;
    fileBytes = null;
    endless = null;
    root = await Directory.systemTemp.createTemp('vault-workshop-');
    workshop = await Directory(p.join(root.path, 'Mods', 'Workshop'))
        .create(recursive: true);
    await Directory(p.join(root.path, 'Saves')).create();
    Hive.init(root.path);
    container = ProviderContainer();
    addTearDown(() async {
      container.dispose();
      await Hive.close();
      await root.delete(recursive: true);
    });
    dio = container.read(dioProvider);
    adapter = FixtureAdapter(steam);
    dio.httpClientAdapter = adapter;
    await container.read(storageProvider).initializeStorage();
    await container.read(backupCacheProvider).initialize();
    final dirs = container.read(directoriesProvider.notifier);
    await dirs.isModsDirectoryValid(root.path);
    await dirs.isSavesDirectoryValid(root.path);
    await container.read(modsProvider.future);
  });

  test(
    'invalid staged content leaves original intact and permits retry',
    () async {
      final target = await mod('3').writeAsString(original);
      final before = await target.stat();
      await expectLater(
        replaceJsonFile(target, '{'),
        throwsFormatException,
      );
      expect(await target.readAsString(), original);
      await replaceJsonFile(target, '{"SaveName":"New"}');
      expect(await target.readAsString(), '{"SaveName":"New"}');
      if (Platform.isWindows) {
        expect((await target.stat()).changed, before.changed);
      }
      expect(await workshop.list().length, 1);
    },
  );

  test('forced update bypasses the 60 second tolerance', () async {
    await mod('2').writeAsString(original);
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final result = await container
        .read(downloadProvider.notifier)
        .downloadModUpdates(mods: library.getAllMods(), forceUpdate: true);
    expect(result.successCount, 1);
    expect(library.getAllMods().single.saveName, 'New 2');
  });
  test(
    'restart recovers a displaced original before scanning Workshop',
    () async {
      await File('${mod('3').path}.vault-previous').writeAsString(original);
      final library = container.read(modsProvider.notifier);
      await library.loadModsData();
      expect(await mod('3').readAsString(), original);
      expect(library.getAllMods().single.saveName, 'Old');
    },
  );

  test('an update works after one that was interrupted', () async {
    await mod('3').writeAsString(original);
    // The app stopped while it wrote the new file, or, on Windows, before it
    // removed the version before.
    for (final (name, content) in [
      ('stage', '{"SaveNa'),
      ('previous', '{"SaveName":"Older"}'),
    ]) {
      final left = name == 'stage'
          ? stageOf(mod('3'))
          : File('${mod('3').path}.vault-previous');
      await left.writeAsString(content);
      final message = await container
          .read(downloadProvider.notifier)
          .downloadModsByIds(modIds: ['3'], targetDirectory: workshop.path);
      expect(message, contains('Mod downloaded'), reason: name);
      expect(await left.exists(), isFalse, reason: name);
      expect(jsonDecode(await mod('3').readAsString())['SaveName'], 'New 3');
    }
  });

  test('the version before stays while the current file is broken', () async {
    await mod('3').writeAsString('{"SaveNa');
    final previous = File('${mod('3').path}.vault-previous');
    await previous.writeAsString(original);
    await expectLater(
      replaceJsonFile(mod('3'), '{"SaveName":"New"}'),
      throwsA(isA<FileSystemException>()),
    );
    expect(await previous.readAsString(), original);
    expect(await mod('3').readAsString(), '{"SaveNa');
  });

  test('anything but a file in place of the stage stays', () async {
    final stage = Directory(stageOf(mod('3')).path);
    await stage.create();
    await mod('3').writeAsString(original);
    await expectLater(
      replaceJsonFile(mod('3'), '{"SaveName":"New"}'),
      throwsA(isA<FileSystemException>()),
    );
    expect(await mod('3').readAsString(), original);
    expect(await stage.exists(), isTrue);
  });

  test('an update replaces a read-only file and keeps its permissions',
      () async {
    await mod('3').writeAsString(original);
    await Process.run('chmod', ['440', mod('3').path]);
    await replaceJsonFile(mod('3'), '{"SaveName":"New"}');
    expect(await mod('3').readAsString(), '{"SaveName":"New"}');
    expect((await mod('3').stat()).mode & 0x1ff, 0x120);
    expect(await workshop.list().length, 1);
  }, skip: Platform.isWindows ? 'chmod' : false);

  test('long Windows paths get their prefix', () {
    final deep = 'a' * 250;
    expect(longWindowsPath(r'C:\Games\1.json'), r'C:\Games\1.json');
    expect(longWindowsPath('C:/$deep/1.json'), '\\\\?\\C:\\$deep\\1.json');
    expect(longWindowsPath('\\\\nas\\$deep\\1.json'),
        '\\\\?\\UNC\\nas\\$deep\\1.json');
  });

  test('numbers that JSON does not have become text', () {
    final bytes = BsonCodec.serialize({
      'SaveName': 'Old',
      'ObjectStates': [
        {'x': double.nan, 'y': double.infinity, 'z': double.negativeInfinity},
      ],
    }).byteList;
    final content = jsonDecode(convertWorkshopData(bytes, 5, null)) as Map;
    expect(content['ObjectStates'], [
      {'x': 'NaN', 'y': 'Infinity', 'z': '-Infinity'},
    ]);
    expect(content['EpochTime'], 5);
  });

  test('the window can react while a large mod is converted', () async {
    fileBytes = BsonCodec.serialize({
      'SaveName': 'Old',
      'ObjectStates': [
        for (var i = 0; i < 60000; i++)
          {'GUID': '$i', 'Transform': {'posX': i * 0.1, 'posY': 1.5}},
      ],
    }).byteList;
    var last = DateTime.now();
    var longest = Duration.zero;
    final stopwatch = Stopwatch()..start();
    final timer = Timer.periodic(const Duration(milliseconds: 1), (_) {
      final now = DateTime.now();
      final gap = now.difference(last);
      if (gap > longest) longest = gap;
      last = now;
    });
    final result = await installWorkshopItem(
      dio: dio,
      id: '3',
      directory: workshop.path,
      progress: (_) {},
      savePreview: (_) async {},
      index: (_) async => 'New 3',
    );
    stopwatch.stop();
    timer.cancel();
    expect(result.status, InstallStatus.installed);
    // Half of it at once would mean that the work is not in the background.
    expect(longest, lessThan(stopwatch.elapsed ~/ 2));
  });

  group('while a download runs', () {
    late Future<void> started;
    setUp(() {
      final begun = Completer<void>();
      started = begun.future;
      final body = StreamController<Uint8List>(onListen: begun.complete);
      endless = body.stream;
    });

    test('mods by ID keep the app busy, and Cancel stops them', () async {
      final library = container.read(modsProvider.notifier);
      await library.loadModsData();
      final download = container.read(downloadProvider.notifier);
      final running = download.downloadModsByIds(
        modIds: ['3', '4'],
        targetDirectory: workshop.path,
      );
      await started;
      expect(container.read(actionInProgressProvider), isTrue);
      // The bar in the details is not for them.
      expect(container.read(downloadProvider).isDownloading, isFalse);
      expect(
        await download.downloadModsByIds(
            modIds: ['5'], targetDirectory: workshop.path),
        contains('current action'),
      );
      await download.cancelAllDownloads();
      expect(await running, isEmpty);
      expect(requests, ['/3']);
      expect(await workshop.list().length, 0);
      expect(container.read(actionInProgressProvider), isFalse);
      expect(container.read(downloadProvider).cancelledDownloads, isFalse);
      expect(container.read(logProvider).entries.last.message,
          'Workshop download cancelled: 0 of 2 mods downloaded');
    });

    test('Cancel stops the update of a single mod', () async {
      await mod('3').writeAsString(original);
      final library = container.read(modsProvider.notifier);
      await library.loadModsData();
      final download = container.read(downloadProvider.notifier);
      final running = download.downloadModUpdates(mods: library.getAllMods());
      await started;
      await download.cancelAllDownloads();
      final result = await running;
      expect(result.results, isEmpty);
      expect(result.failCount, 0);
      expect(await mod('3').readAsString(), original);
      expect(container.read(actionInProgressProvider), isFalse);
      expect(container.read(logProvider).entries.last.message,
          'Mod update cancelled: Old');
    });

    test('Cancel between two attempts is no failure', () async {
      endless = null;
      timeout = true;
      pauseUnit = const Duration(minutes: 1);
      final download = container.read(downloadProvider.notifier);
      await mod('3').writeAsString(original);
      final library = container.read(modsProvider.notifier);
      await library.loadModsData();
      final running = download.downloadModUpdates(mods: library.getAllMods());
      while (requests.isEmpty) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await download.cancelAllDownloads();
      final result = await running;
      expect(result.failCount, 0);
      expect(result.results, isEmpty);
      expect(container.read(logProvider).entries.last.message,
          'Mod update cancelled: Old');
    });

    test('Cancel in a bulk update stops the running one too', () async {
      await mod('3').writeAsString(original);
      final library = container.read(modsProvider.notifier);
      await library.loadModsData();
      final bulk = container.read(bulkActionsProvider.notifier);
      final running = bulk.updateModsAll(library.getAllMods(), false);
      await started;
      await bulk.cancelBulkAction();
      final result = await running;
      expect(result.wasCancelled, isTrue);
      expect(result.results, isEmpty);
      expect(await mod('3').readAsString(), original);
    });
  });

  test(
    'failed preview and failed indexing leave valid JSON with recovery advice',
    () async {
      final result = await installWorkshopItem(
        dio: dio,
        id: '3',
        directory: workshop.path,
        progress: (_) {},
        savePreview: (_) async => throw const HttpException('preview'),
        index: (_) async => null,
      );
      expect(result.status, InstallStatus.needsReindex);
      expect(result.error, contains('refresh the library'));
      expect(jsonDecode(await mod('3').readAsString())['SaveName'], 'New 3');
    },
  );

  test(
    'unavailable, current and newer entries get independent outcomes',
    () async {
      for (final id in ['1', '2', '3']) {
        await mod(id).writeAsString(original);
      }
      final library = container.read(modsProvider.notifier);
      await library.loadModsData();
      final result = await container
          .read(downloadProvider.notifier)
          .downloadModUpdates(mods: library.getAllMods());
      expect(result.failCount, 1);
      expect(result.skippedCount, 1);
      expect(result.successCount, 1);
      expect(requests, ['/3', '/preview']);
      expect(await mod('1').readAsString(), original);
      expect(await mod('2').readAsString(), original);
      expect(
        jsonDecode(await mod('3').readAsString())['EpochTime'],
        1700000061,
      );
      expect(library.getAllMods().map((m) => m.saveName), contains('New 3'));
      expect(container.read(downloadProvider).isDownloading, isFalse);
    },
  );

  test(
    'Workshop encodes the Steam form and downloads BSON and PNG bytes',
    () async {
      previewBytes = img.encodePng(img.Image(width: 4, height: 3));
      final download = container.read(downloadProvider.notifier);
      expect(download.dio, same(dio));
      final result = await download.downloadModsByIds(
        modIds: ['3'],
        targetDirectory: workshop.path,
      );
      expect(result, contains('Mod downloaded'));
      final post = adapter.requests.first;
      expect(
        post.uri.toString(),
        'https://api.steampowered.com/ISteamRemoteStorage/GetPublishedFileDetails/v1/',
      );
      expect(post.contentType, Headers.formUrlEncodedContentType);
      expect(fields, {'itemcount': '1', 'publishedfileids[0]': '3'});
      expect(adapter.requests.map((r) => r.method), ['POST', 'GET', 'GET']);
      expect(requests, ['/3', '/preview']);
      expect(
        jsonDecode(await mod('3').readAsString())['Description'],
        'Žuti 🎲',
      );
      final png = await File(p.join(workshop.path, '3.png')).readAsBytes();
      final preview = img.decodePng(png)!;
      expect([preview.width, preview.height], [256, 256]);
    },
  );

  test(
    'preview keeps the center crop and leaves existing temp files alone',
    () async {
      final otherFile = File(p.join(workshop.path, '3_temp.png'));
      await otherFile.writeAsString('unrelated');
      final source = img.Image(width: 512, height: 256, numChannels: 4);
      for (final pixel in source) {
        pixel.setRgba(pixel.x ~/ 2, pixel.y, 90, 128);
      }
      previewBytes = img.encodePng(source);
      await container
          .read(downloadProvider.notifier)
          .downloadModsByIds(modIds: ['3'], targetDirectory: workshop.path);

      final file = File(p.join(workshop.path, '3.png'));
      final preview = img.decodePng(await file.readAsBytes())!;
      expect(preview.getPixel(0, 0).toList(), [64, 0, 90, 128]);
      expect(preview.getPixel(254, 254).toList(), [191, 254, 90, 128]);
      expect(await otherFile.readAsString(), 'unrelated');
    },
  );

  test(
    'corrupt preview preserves the existing PNG and still indexes the mod',
    () async {
      final file = File(p.join(workshop.path, '3.png'));
      final previous = img.encodePng(img.Image(width: 2, height: 2));
      await file.writeAsBytes(previous);
      previewBytes = [1, 2, 3];
      final result = await container
          .read(downloadProvider.notifier)
          .downloadModsByIds(modIds: ['3'], targetDirectory: workshop.path);
      expect(result, contains('Mod downloaded'));
      expect(requests, ['/3', '/preview']);
      expect(await file.readAsBytes(), previous);
      expect(
        container.read(modsProvider.notifier).getAllMods().single.saveName,
        'New 3',
      );
    },
  );

  test('failed Steam metadata never downloads or replaces the file', () async {
    metadataStatus = 503;
    await mod('3').writeAsString(original);
    final message = await container
        .read(downloadProvider.notifier)
        .downloadModsByIds(modIds: ['3'], targetDirectory: workshop.path);
    expect(message, contains('HTTP 503'));
    expect(adapter.requests.map((r) => r.method), ['POST', 'POST', 'POST']);
    expect(await mod('3').readAsString(), original);
  });

  for (final failure in ['HTTP error', 'timeout']) {
    test(
      'BSON $failure preserves the original and skips the preview',
      () async {
        timeout = failure == 'timeout';
        fileStatus = 404;
        await mod('3').writeAsString(original);
        final result = await container
            .read(downloadProvider.notifier)
            .downloadModsByIds(modIds: ['3'], targetDirectory: workshop.path);
        expect(result, isNot(contains('Mod downloaded')));
        // Only a timeout can go away.
        expect(requests, List.filled(timeout ? 3 : 1, '/3'));
        expect(await mod('3').readAsString(), original);
        expect(container.read(downloadProvider).isDownloading, isFalse);
      },
    );
  }
}
