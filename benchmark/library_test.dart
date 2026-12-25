import 'counters.dart';

import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:tts_mod_vault/src/assets/asset_file_map.dart';
import 'package:tts_mod_vault/src/assets/asset_folder_worker.dart';
import 'package:tts_mod_vault/src/assets/asset_index.dart';
import 'package:tts_mod_vault/src/assets/asset_index_state.dart';
import 'package:tts_mod_vault/src/assets/asset_type.dart';
import 'package:tts_mod_vault/src/settings/directories/directories_state.dart';
import 'package:tts_mod_vault/src/settings/settings_state.dart';
import 'package:tts_mod_vault/src/storage/storage.dart';
import 'package:tts_mod_vault/src/library/loading/library_loader.dart';

void main() {
  test('synthetic loader', () async {
    final original = debugPrint;
    final root = Directory.systemTemp.createTempSync('vault-bench-');
    try {
      final dirs = DirectoriesState.fromDirs(
        '${root.path}/Mods',
        '${root.path}/Saves',
        '${root.path}/Archives',
      );
      for (final path in [
        dirs.workshopDir,
        dirs.savesDir,
        dirs.savedObjectsDir,
        dirs.backupsDir,
      ]) {
        Directory(path).createSync(recursive: true);
      }
      int count = 0, bytes = 0;
      for (final n in [100, 1000, 5000, 10000]) {
        for (; count < n; count++) {
          final i = count;
          final obj = {
            'SaveName': 'Game $i',
            'EpochTime': 1700000000,
            'Description':
                'x' *
                (i % 50 == 0
                    ? 100000
                    : i % 4 == 0
                    ? 8000
                    : 500),
            'ObjectStates': [
              for (int j = 0; j < 4 + i % 29; j++)
                {
                  'FaceURL':
                      'https://example.invalid/${j < 3 ? "common" : i}/$j.png',
                },
              if (i % 5 == 0) {'PDFUrl': 'https://example.invalid/$i.pdf'},
            ],
          };
          final data =
              (i % 3 == 0
                      ? const JsonEncoder()
                      : const JsonEncoder.withIndent('  '))
                  .convert(obj);
          bytes += data.length;
          File('${i % 5 == 1 ? dirs.savesDir : dirs.workshopDir}/$i.json')
              .writeAsStringSync(data);
        }
        for (int trial = 0; trial < 5; trial++) {
          Hive.init('${root.path}/db$n-$trial');
          final storage = Storage();
          await storage.initializeStorage();
          for (final mode in ['cold', 'warm', 'one']) {
            final file = File('${dirs.workshopDir}/0.json');
            final base = file.readAsStringSync();
            if (mode == 'one') {
              file.writeAsStringSync(
                base.replaceFirst('Game 0', 'Changed 0 $trial $n'),
              );
            }
            int updates = 0;
            final marks = <String, int>{};
            final watch = Stopwatch();
            debugPrint = (String? s, {int? wrapWidth}) {
              if (s?.startsWith("Applying ") ?? false) {
                updates = int.parse(s!.split(" ")[1]);
              }
              if (s?.contains('getting initial') ?? false) {
                marks['scanned'] = watch.elapsedMicroseconds;
              }
            };
            final rss = ProcessInfo.currentRss;
            final before = counters();
            watch.start();
            final state = await loadLibrary(
              directories: dirs,
              settings: SettingsState.defaultState(),
              findAssets: (entries) async => AssetSummary(
                ExistingAssetsListsState.empty(),
                [
                  for (final type in AssetTypeEnum.values)
                    countAssets(type, AssetFileMap.empty(), entries),
                ],
              ),
              storage: storage,
              attachBackup: (m) => m,
              reportProgress: (text) {
                final mark = switch (text) {
                  'Loading existing asset files' => 'read',
                  _ when text.startsWith('Loading ') => 'looked up',
                  _ => null,
                };
                if (mark != null) marks[mark] = watch.elapsedMicroseconds;
              },
              initialWarnings: [],
            );
            watch.stop();
            final after = counters();
            final end = ProcessInfo.currentRss;
            final peak = ProcessInfo.maxRss;
            debugPrint = original;
            final items = [...state.mods, ...state.saves];
            final refs = items.fold<int>(0, (v, m) => v + m.assetCount);
            if (updates !=
                (mode == "cold"
                    ? n
                    : mode == "one"
                    ? 1
                    : 0)) {
              throw StateError("updates $updates $mode");
            }
            if (items.length != n ||
                state.skippedPaths.isNotEmpty ||
                state.loadWarnings.isNotEmpty ||
                refs !=
                    n ~/ 5 +
                        List.generate(
                          n,
                          (i) => 4 + i % 29,
                        ).reduce((a, b) => a + b) ||
                mode == 'one' &&
                    !items.any((m) => m.saveName == 'Changed 0 $trial $n')) {
              throw StateError(
                '$n ${items.length} $refs ${state.loadWarnings}',
              );
            }
            // ignore: avoid_print
            print(
              'SAMPLE ${jsonEncode([
                n,
                trial,
                mode,
                watch.elapsedMicroseconds,
                rss,
                end,
                peak,
                bytes,
                refs,
                marks,
                updates,
                [for (int k = 0; k < before.length; k++) after[k] - before[k]],
              ])}',
            );
            if (mode == 'one') file.writeAsStringSync(base);
          }
          await Hive.close();
        }
      }
    } finally {
      debugPrint = original;
      await Hive.close();
      root.deleteSync(recursive: true);
    }
  }, timeout: const Timeout(Duration(minutes: 40)));
}
