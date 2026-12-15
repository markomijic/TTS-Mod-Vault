import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image/image.dart' as img;
import 'package:tts_mod_vault/src/backups/backup_providers.dart';
import 'package:tts_mod_vault/src/library/library_providers.dart';
import 'package:tts_mod_vault/src/settings/settings_providers.dart';
import 'package:tts_mod_vault/src/storage/storage_providers.dart';

void main() {
  test('provider refresh and query', () async {
    final root = Directory.systemTemp.createTempSync('vault-query-');
    final c = ProviderContainer();
    addTearDown(() async {
      c.dispose();
      await Hive.close();
      root.deleteSync(recursive: true);
    });
    Hive.init(root.path);
    await c.read(storageProvider).initializeStorage();
    await c.read(backupCacheProvider).initialize();
    final mods = '${root.path}/Mods';
    final saves = '${root.path}/Saves';
    for (final dir in ['$mods/Workshop', '$mods/Images', saves]) {
      Directory(dir).createSync(recursive: true);
    }
    final dirs = c.read(directoriesProvider.notifier);
    await dirs.isModsDirectoryValid(mods);
    await dirs.isSavesDirectoryValid(saves);
    await c.read(modsProvider.future);
    final png = img.encodePng(img.Image(width: 64, height: 64));
    int i = 0;
    for (final n in [100, 10000]) {
      for (; i < n; i++) {
        File('$mods/Workshop/$i.json').writeAsStringSync(
          '{"SaveName":"Game ${i * 7919 % 10000}","EpochTime":1700000000,"FaceURL":"https://example.org/$i.png"}',
        );
        if (i.isEven) {
          File('$mods/Images/httpsexampleorg${i}png.png').writeAsBytesSync(png);
        }
      }
      for (int t = 0; t <= 5; t++) {
        final w = Stopwatch()..start();
        final result = await c.read(modsProvider.notifier).loadModsData();
        w.stop();
        final items = result.requireValue.mods;
        expect(items.length, n);
        expect(items.where((m) => m.existingAssetCount == 1).length, n ~/ 2);
        final times = <int>[];
        for (final q in ['game', 'game 123', 'absent', '']) {
          final sw = Stopwatch()..start();
          c.read(modsSearchQueryProvider.notifier).state = q;
          final list = c.read(filteredModsProvider);
          sw.stop();
          times.add(sw.elapsedMicroseconds);
          expect(
            list.length,
            items.where((m) => m.saveName.toLowerCase().contains(q)).length,
          );
        }
        // ignore: avoid_print
        print('QUERY $n $t ${w.elapsedMicroseconds} $times');
      }
    }
  }, timeout: const Timeout(Duration(minutes: 5)));
}
