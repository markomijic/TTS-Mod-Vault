import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;
import 'package:tts_mod_vault/src/downloads/download.dart';
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/library/library.dart' show ModsStateNotifier;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show libraryUrlsProvider;
import 'package:tts_mod_vault/src/library/mod.dart'
    show AudioAssetVisibility, Mod;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;

import '../support/fixture_adapter.dart';
import '../support/library_fixture.dart';

class _Library extends ModsStateNotifier {
  Future<void> Function()? beforeRefresh;

  @override
  Future<void> refreshModsWithSharedAssets(Set<String> affectedFilenames,
      {String? excludeEntryKey}) async {
    await beforeRefresh?.call();
    await super.refreshModsWithSharedAssets(affectedFilenames,
        excludeEntryKey: excludeEntryKey);
  }
}

void main() {
  const a = 'https://example.org/a.png', b = 'https://example.org/b.png';
  late LibraryFixture fixture;
  late _Library library;
  late DownloadNotifier download;

  /// Each line, and when the progress bar goes away. A pause is a turn of the
  /// event loop, when the window could show what is there so far.
  late List<String> events;

  setUp(() async {
    fixture = await LibraryFixture.create(library: _Library.new);
    library = fixture.library as _Library;
    download = fixture.container.read(downloadProvider.notifier);
    download.dio.httpClientAdapter = FixtureAdapter((request, _) =>
        request.uri.path.contains('missing')
            ? ResponseBody.fromString('', 404)
            : ResponseBody.fromBytes(utf8.encode('image'), 200));
  });

  Future<Map<String, Mod>> load() async {
    final mods = await fixture.load();
    fixture.container.read(logProvider.notifier).clear();
    events = [];
    fixture.container.listen(logProvider, (_, state) {
      if (state.entries.isEmpty) return;
      events.add('${state.entries.last.level.name}: '
          '${state.entries.last.message}');
      Timer.run(() => events.add('pause'));
    });
    fixture.container.listen(downloadProvider, (before, state) {
      if (before!.isDownloading && !state.isDownloading) events.add('bar gone');
    });
    return mods;
  }

  void expectEnd(List<String> end) {
    expect(events.sublist(events.length - end.length), end);
    expect(fixture.container.read(actionInProgressProvider), isFalse);
  }

  Mod current(Mod mod) =>
      library.getAllMods().firstWhere((m) => m.entryKey == mod.entryKey);

  test('the last line comes when the progress bar goes away', () async {
    await fixture.entry('Mods/Workshop/1.json', [a, b], name: 'One');
    await fixture.entry('Mods/Workshop/2.json', [a], name: 'Two');
    final mods = await load();
    library.beforeRefresh = () async {
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(events.join('\n'), isNot(contains('finished')));
      expect(fixture.container.read(actionInProgressProvider), isTrue);
    };
    await download.downloadAllFiles(mods['1']!);
    expectEnd([
      'success: Download finished: One, 2 files downloaded',
      'bar gone',
    ]);
    expect(current(mods['1']!).existingAssetCount, 2);
    expect(current(mods['2']!).existingAssetCount, 1);
  });

  test('the last line also comes when the refresh fails', () async {
    await fixture.entry('Mods/Workshop/1.json', [a], name: 'One');
    final mods = await load();
    library.beforeRefresh = () => throw StateError('No table');
    final result = await download.downloadAllFiles(mods['1']!);
    expect(result.status, DownloadStatus.completed);
    expectEnd([
      'error: The file counts of other mods may be out of date. '
          'Refresh the library: No table',
      'success: Download finished: One, 1 file downloaded',
      'bar gone',
    ]);
  });

  test('the last line counts failed files', () async {
    await fixture.entry(
        'Mods/Workshop/1.json', [a, 'https://example.org/missing'],
        name: 'One');
    final mods = await load();
    await download.downloadAllFiles(mods['1']!);
    expectEnd([
      'warning: Download finished: One, 1 file downloaded, 1 failed',
      'bar gone',
    ]);
  });

  test('a cancelled download ends with its line', () async {
    await fixture.entry('Mods/Workshop/1.json', [a], name: 'One');
    final mods = await load();
    download.dio.httpClientAdapter = FixtureAdapter((_, _) {
      unawaited(download.cancelAllDownloads());
      return ResponseBody.fromString('image', 200);
    });
    final result = await download.downloadAllFiles(mods['1']!);
    expect(result.status, DownloadStatus.cancelled);
    expectEnd([
      'warning: Download cancelled: One, 0 files downloaded',
      'bar gone',
    ]);
  });

  test('Cancel during the refresh does not deny finished downloads', () async {
    await fixture.entry('Mods/Workshop/1.json', [a], name: 'One');
    final mods = await load();
    library.beforeRefresh = download.cancelAllDownloads;
    final result = await download.downloadAllFiles(mods['1']!);
    expect(result.status, DownloadStatus.cancelled);
    expectEnd([
      'success: Download finished: One, 1 file downloaded',
      'bar gone',
    ]);
  });

  test('the refresh leaves out one entry and those with unknown URLs',
      () async {
    for (final name in ['1', '2', '3']) {
      await fixture.entry('Mods/Workshop/$name.json', [a], name: name);
    }
    final mods = await load();
    fixture.container.read(libraryUrlsProvider).remove(mods['2']!.entryKey);
    // Without a mod, a download refreshes nothing.
    await download
        .downloadFiles(modAssetListUrls: [a], type: AssetTypeEnum.image);
    await library.refreshModsWithSharedAssets({'httpsexampleorgapng'},
        excludeEntryKey: mods['1']!.entryKey);
    expect([
      for (final name in ['1', '2', '3']) current(mods[name]!).existingAssetCount
    ], [0, 0, 1]);
  });

  test('other mods get the same counts as from a complete load', () async {
    const steam = 'https://steamusercontent-a.akamaihd.net/ugc/1/ABC/';
    const audio = 'https://example.org/a.mp3';
    Future<void> entry(String name, Map<String, String> urls) =>
        fixture.file('Mods/Workshop/$name.json').writeAsString(jsonEncode(
            {'SaveName': name, 'EpochTime': 1700000000, ...urls}));
    await entry('selected', {'FaceURL': steam, 'CurrentAudioURL': audio});
    await entry('oldHost',
        {'FaceURL': 'http://cloud-3.steamusercontent.com/ugc/1/ABC/'});
    await entry('otherCase', {'FaceURL': steam.toLowerCase(), 'BackURL': b});
    await entry('hiddenAudio', {'FaceURL': b, 'CurrentAudioURL': audio});
    await entry('shownAudio', {'FaceURL': b, 'CurrentAudioURL': audio});
    // The same link as another type is another file.
    await entry('otherType', {'MeshURL': steam});
    await entry('unrelated', {'FaceURL': b});
    var mods = await load();
    await library.setAudioVisibility(
        mods['hiddenAudio']!.jsonFilePath, AudioAssetVisibility.alwaysHide);
    await library.setAudioVisibility(
        mods['shownAudio']!.jsonFilePath, AudioAssetVisibility.alwaysShow);
    await fixture.set({'ignoreAudioAssets': true});
    mods = await load();

    // Hidden audio isn't downloaded with the rest, so ask for it.
    await download.downloadFiles(
        modAssetListUrls: [audio],
        type: AssetTypeEnum.audio,
        mod: mods['selected']);
    await download.downloadFiles(
        modAssetListUrls: [steam],
        type: AssetTypeEnum.image,
        mod: mods['selected']);

    Map<String, List<Object?>> summary() => {
          for (final mod in library.getAllMods())
            mod.jsonFileName: [
              mod.assetCount,
              mod.existingAssetCount,
              mod.hasAudioAssets,
              for (final type in AssetTypeEnum.values)
                for (final asset in mod.getAssetsByType(type))
                  '${type.name} ${asset.url} ${asset.filePath}',
            ],
        };
    final refreshed = summary();
    expect({
      for (final MapEntry(:key, :value) in refreshed.entries)
        key: '${value[1]} of ${value[0]}',
    }, {
      'selected': '1 of 1',
      'oldHost': '1 of 1',
      'otherCase': '1 of 2',
      'hiddenAudio': '0 of 1',
      'shownAudio': '1 of 2',
      'otherType': '0 of 1',
      'unrelated': '0 of 1',
    });
    await fixture.load();
    expect(refreshed, summary());
  });
}
