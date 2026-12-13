import 'dart:convert';
import 'dart:io';

import 'package:bson/bson.dart' show BsonCodec;
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/workshop/workshop_install.dart';
import 'package:tts_mod_vault/src/workshop/workshop_file.dart';
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider;
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

void main() {
  late Directory root;
  late Directory workshop;
  late ProviderContainer container;
  File mod(String id) => File(p.join(workshop.path, '$id.json'));
  const original = '{"SaveName":"Old","EpochTime":1700000000}';

  setUp(() async {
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
    await container.read(storageProvider).initializeStorage();
    await container.read(backupCacheProvider).initialize();
    final dirs = container.read(directoriesProvider.notifier);
    await dirs.isModsDirectoryValid(root.path);
    await dirs.isSavesDirectoryValid(root.path);
    await container.read(modsProvider.future);
  });

  final requests = <String>[];
  test('invalid staged content leaves original intact and permits retry',
      () async {
    final target = await mod('3').writeAsString(original);
    final before = await target.stat();
    await expectLater(replaceWorkshopJson(target, '{'), throwsFormatException);
    expect(await target.readAsString(), original);
    await replaceWorkshopJson(target, '{"SaveName":"New"}');
    expect(await target.readAsString(), '{"SaveName":"New"}');
    if (Platform.isWindows) {
      expect((await target.stat()).changed, before.changed);
    }
    expect(await workshop.list().length, 1);
  });

  http.Client steam() => MockClient((req) async {
        if (req.method == 'POST') {
          final id = req.bodyFields['publishedfileids[0]']!;
          return http.Response(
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
                    }
                  ]
                }
              }),
              200);
        }
        requests.add(req.url.path);
        if (req.url.path == '/preview') return http.Response('', 404);
        return http.Response.bytes(
            BsonCodec.serialize({'SaveName': 'Old', 'ObjectStates': []})
                .byteList,
            200);
      });

  test('forced update bypasses the 60 second tolerance', () async {
    await mod('2').writeAsString(original);
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final result = await http.runWithClient(
        () => container
            .read(downloadProvider.notifier)
            .downloadModUpdates(mods: library.getAllMods(), forceUpdate: true),
        steam);
    expect(result.successCount, 1);
    expect(library.getAllMods().single.saveName, 'New 2');
  });
  test('restart recovers a displaced original before scanning Workshop',
      () async {
    await File('${mod('3').path}.vault-previous').writeAsString(original);
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    expect(await mod('3').readAsString(), original);
    expect(library.getAllMods().single.saveName, 'Old');
  });

  test('occupied stage cannot damage original or unrelated file', () async {
    await mod('3').writeAsString(original);
    final stage = File('${mod('3').path}.vault-stage');
    await stage.writeAsString('occupied');
    final message = await http.runWithClient(
        () => container
            .read(downloadProvider.notifier)
            .downloadModsByIds(modIds: ['3'], targetDirectory: workshop.path),
        steam);
    expect(await mod('3').readAsString(), original);
    expect(await stage.readAsString(), 'occupied');
    expect(message, isNot(contains('successfully')));
  });

  test(
      'failed preview and failed indexing leave valid JSON with recovery advice',
      () async {
    final result = await http.runWithClient(
        () => installWorkshopItem(
            id: '3',
            directory: workshop.path,
            progress: (_) {},
            savePreview: (_) async => throw const HttpException('preview'),
            index: (_) async => null),
        steam);
    expect(result.status, InstallStatus.needsReindex);
    expect(result.error, contains('Refresh'));
    expect(jsonDecode(await mod('3').readAsString())['SaveName'], 'New 3');
  });

  test('unavailable, current and newer entries get independent outcomes',
      () async {
    requests.clear();
    for (final id in ['1', '2', '3']) {
      await mod(id).writeAsString(original);
    }
    final library = container.read(modsProvider.notifier);
    await library.loadModsData();
    final result = await http.runWithClient(
        () => container
            .read(downloadProvider.notifier)
            .downloadModUpdates(mods: library.getAllMods()),
        steam);
    expect(result.failCount, 1);
    expect(result.skippedCount, 1);
    expect(result.successCount, 1);
    expect(requests, ['/3', '/preview']);
    expect(await mod('1').readAsString(), original);
    expect(await mod('2').readAsString(), original);
    expect(jsonDecode(await mod('3').readAsString())['EpochTime'], 1700000061);
    expect(library.getAllMods().map((m) => m.saveName), contains('New 3'));
    expect(container.read(downloadProvider).isDownloading, isFalse);
  });
}
