import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:isolate';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/app_providers.dart';
import 'package:tts_mod_vault/src/library/library_providers.dart';
import 'package:tts_mod_vault/src/library/ui/grid/mods_grid.dart';
import 'package:tts_mod_vault/src/library/ui/list/mods_list.dart';
import 'package:tts_mod_vault/src/library/ui/search.dart';

import 'package:tts_mod_vault/src/backups/backup_providers.dart';
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart';
import 'package:tts_mod_vault/src/backups/ui/grid/backups_grid.dart';

import 'search.dart' as fixture;

final binding = WidgetsFlutterBinding.ensureInitialized();
final frames = <int, ui.FrameTiming>{};
final out = File('samples.log');
void emit(Object data) =>
    out.writeAsStringSync('${jsonEncode(data)}\n', mode: FileMode.append);
Never fail(Object error, StackTrace? stack) {
  emit({'error': '$error', 'stack': '$stack'});
  exit(1);
}

Future<void> memory(String phase) async {
  final rss = ProcessInfo.currentRss;
  final peak = ProcessInfo.maxRss;
  final uri = (await Service.getInfo()).serverUri!;
  final client = HttpClient()..findProxy = (_) => 'DIRECT';
  try {
    final req = await client.getUrl(
      uri
          .resolve('getAllocationProfile')
          .replace(
            queryParameters: {
              'isolateId': Service.getIsolateId(Isolate.current)!,
              'gc': 'true',
            },
          ),
    );
    final data = jsonDecode(
      await (await req.close()).transform(utf8.decoder).join(),
    );
    final usage = data['result']['memoryUsage'];
    emit({
      'phase': phase,
      'heap': usage['heapUsage'],
      'external': usage['externalUsage'],
      'rss': rss,
      'peak': peak,
      'images': PaintingBinding.instance.imageCache.currentSizeBytes,
    });
  } finally {
    client.close();
  }
}

T findState<T extends State>([bool Function(T)? matches]) {
  T? result;
  void visit(Element e) {
    if (e is StatefulElement && e.state is T) {
      final state = e.state as T;
      if (matches == null || matches(state)) result = state;
    }
    e.visitChildren(visit);
  }

  visit(binding.rootElement!);
  return result!;
}

int get frame => binding.platformDispatcher.frameData.frameNumber;
int get now => DateTime.now().microsecondsSinceEpoch;
List<int> metrics(ui.FrameTiming t) => [
  t.buildDuration.inMicroseconds,
  t.rasterDuration.inMicroseconds,
  t.totalSpan.inMicroseconds,
  t.timestampInMicroseconds(ui.FramePhase.vsyncStart),
];

void record(List<ui.FrameTiming> batch) {
  for (final t in batch) {
    frames[t.frameNumber] = t;
  }
}

Future<void> run() async {
  FlutterError.onError = (e) => fail(e.exception, e.stack);
  final parts = File('scenario').readAsStringSync().trim().split(' ');
  final size = int.parse(parts.first);
  final grid = parts[1] == 'grid';
  final backups = parts[1] == 'backups';
  final query = backups ? backupsSearchQueryProvider : modsSearchQueryProvider;
  final covers = parts[2] == 'covers';
  final corpus = size == 4220 ? fixture.Corpus.repeated : fixture.Corpus.mixed;
  await Service.controlWebServer(enable: true);
  runApp(const MaterialApp(home: Scaffold()));
  await Future<void>.delayed(const Duration(milliseconds: 500));
  final view = binding.platformDispatcher.views.first;
  emit({
    'scenario': parts,
    'width': view.physicalSize.width,
    'height': view.physicalSize.height,
    'scale': view.devicePixelRatio,
    'hz': view.display.refreshRate,
  });
  await memory('empty');
  final mods = List.generate(
    size,
    (i) => fixture.syntheticMod(
      i,
      corpus,
      cover: covers ? 'covers/${i % 128}.png' : null,
    ),
  )..shuffle(Random(42));
  final c = ProviderContainer(
    overrides: [
      modsProvider.overrideWith(() => fixture.SyntheticLibrary(mods)),
      if (backups)
        matchedBackupsProvider.overrideWithValue([
          for (final m in mods)
            ExistingBackup(
              filename: '${m.saveName} (${m.jsonFileName}).ttsmod',
              filepath: 'archives/${m.jsonFileName}.ttsmod',
              parentFolderName: 'archives',
              lastModifiedTimestamp: m.lastModifiedTimestamp,
              totalAssetCount: m.assetCount,
              fileSize: 1024,
              matchingModFilepath: m.imageFilePath?.replaceFirst(
                '.png',
                '.json',
              ),
            ),
        ]),
      actionInProgressProvider.overrideWithValue(false),
    ],
  );
  await c.read(modsProvider.future);
  await memory('loaded');

  final resultFrames = <String, int>{};
  runApp(
    UncontrolledProviderScope(
      container: c,
      child: MaterialApp(
        home: Scaffold(
          body: FractionallySizedBox(
            widthFactor: 2 / 3,
            child: Column(
              children: [
                Search(searchQueryProvider: query),
                Expanded(
                  child: Consumer(
                    builder: (context, ref, _) {
                      resultFrames.putIfAbsent(ref.watch(query), () => frame);
                      if (backups) {
                        return BackupsGrid(
                          backups: ref.watch(filteredBackupsProvider),
                        );
                      }
                      final items = ref.watch(filteredModsProvider);
                      return grid
                          ? ModsGrid(mods: items)
                          : ModsList(mods: items);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  await binding.endOfFrame;
  void expand(Element e) {
    final w = e.widget;
    if (w is ElevatedButton) w.onPressed!();
    e.visitChildren(expand);
  }

  expand(binding.rootElement!);
  await binding.endOfFrame;
  final input = findState<EditableTextState>();
  await Future<void>.delayed(const Duration(milliseconds: 800));
  await memory('ready');
  binding.addTimingsCallback(record);
  final edits = <List<dynamic>>[];
  for (int trial = -2; trial < 12; trial++) {
    for (final text in ['Azure', '']) {
      resultFrames.remove(text);
      final start = now;
      input.updateEditingValue(
        TextEditingValue(
          text: text,
          selection: TextSelection.collapsed(offset: text.length),
        ),
      );
      final published = Completer<int>();
      final sub = c.listen(query, (_, value) {
        if (value == text) published.complete(now);
      });
      final changed = await published.future.timeout(
        const Duration(seconds: 3),
      );
      sub.close();
      await binding.endOfFrame;
      final count = backups
          ? c.read(filteredBackupsProvider).length
          : c.read(filteredModsProvider).length;
      if (text.isEmpty ? count != size : count == 0 || count >= size) {
        throw StateError('Bad result $count');
      }
      if (trial >= 0) {
        edits.add([
          text,
          trial,
          start,
          changed - start,
          resultFrames[text]!,
          count,
        ]);
      }
      await Future<void>.delayed(const Duration(milliseconds: 60));
    }
  }
  await Future<void>.delayed(const Duration(milliseconds: 500));
  for (final edit in edits) {
    final t = frames[edit[4]]!;
    final latency =
        t.timestampInMicroseconds(ui.FramePhase.rasterFinishWallTime) -
        (edit[2] as int);
    if (latency < edit[3] || latency > 3000000) {
      throw StateError('Invalid latency $latency');
    }
    emit({
      'query': edit[0],
      'trial': edit[1],
      'publish': edit[3],
      'rasterEnd': latency,
      'count': edit[5],
      'frame': metrics(t),
    });
  }
  frames.clear();
  edits.clear();
  await memory('searched');
  final scroll = findState<ScrollableState>(
    (state) => state.widget.axisDirection == AxisDirection.down,
  ).position;
  for (int pass = 0; pass < 2; pass++) {
    final first = frame;
    await scroll.animateTo(
      pass == 0 ? 12000 : 0,
      duration: const Duration(seconds: 3),
      curve: Curves.linear,
    );
    final last = frame;
    await Future<void>.delayed(const Duration(milliseconds: 600));
    final batch = frames.values
        .where((t) => t.frameNumber > first && t.frameNumber <= last)
        .map(metrics)
        .toList();
    if (batch.length < 10 || scroll.pixels != (pass == 0 ? 12000 : 0)) {
      throw StateError('Invalid scroll');
    }
    emit({'pass': pass, 'frames': batch});
    batch.clear();
    frames.clear();
    await memory('scroll$pass');
  }
  binding.removeTimingsCallback(record);
  frames.clear();
  runApp(const MaterialApp(home: Scaffold()));
  await binding.endOfFrame;
  c.dispose();

  PaintingBinding.instance.imageCache.clear();
  await Future<void>.delayed(const Duration(seconds: 1));
}

Future<void> main() async {
  try {
    await run();
    await memory('disposed');
    exit(0);
  } catch (e, s) {
    fail(e, s);
  }
}
