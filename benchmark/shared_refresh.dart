import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tts_mod_vault/src/assets/asset_file_map.dart';
import 'package:tts_mod_vault/src/assets/asset_index.dart';
import 'package:tts_mod_vault/src/assets/asset_index_state.dart';
import 'package:tts_mod_vault/src/assets/asset_lists.dart';
import 'package:tts_mod_vault/src/assets/asset_name.dart';
import 'package:tts_mod_vault/src/assets/asset_providers.dart';
import 'package:tts_mod_vault/src/assets/asset_type.dart';
import 'package:tts_mod_vault/src/assets/asset_urls.dart';
import 'package:tts_mod_vault/src/backups/backup_status.dart';
import 'package:tts_mod_vault/src/library/library.dart';
import 'package:tts_mod_vault/src/library/library_providers.dart';
import 'package:tts_mod_vault/src/library/library_state.dart';
import 'package:tts_mod_vault/src/library/mod.dart';

class _Library extends ModsStateNotifier {
  _Library(this.mods);
  final List<Mod> mods;
  @override
  Future<ModsState> build() async => ModsState(mods: mods);
}

class _Files extends ExistingAssetsNotifier {
  _Files(super.ref, ExistingAssetsListsState files) {
    state = files;
  }
}

/// How many URLs the entries have. Mean 234, median about 88.
const _sizes = [20, 40, 60, 75, 100, 150, 200, 300, 450, 945];

String _url(int group, int index) {
  final random = Random(group * 4096 + index);
  final id = List.generate(18, (_) => random.nextInt(10)).join();
  final hash =
      List.generate(40, (_) => random.nextInt(16).toRadixString(16)).join();
  return 'https://steamusercontent-a.akamaihd.net/ugc/$id/${hash.toUpperCase()}/';
}

Mod _mod(int i) => Mod(
      modType: ModTypeEnum.mod,
      jsonFilePath: 'mods/$i.json',
      jsonFileName: '$i.json',
      parentFolderName: 'mods',
      saveName: 'Game $i',
      backupStatus: ExistingBackupStatusEnum.noBackup,
      createdAtTimestamp: i,
      lastModifiedTimestamp: i,
      backup: null,
      dateTimeStamp: null,
      imageFilePath: null,
      assetLists: AssetLists(),
      assetCount: 0,
      existingAssetCount: 0,
      audioVisibility: AudioAssetVisibility.useGlobalSetting,
      hasAudioAssets: false,
    );

/// What the user waits for after a download: the entry itself, then the other
/// entries with the same files. Ten entries each use mostly the same URLs, like
/// versions of a game. Every tenth of them has a file in common.
Future<void> profile(int size, int trials, void Function(String) emit) async {
  final everywhere = _url(-1, 0);
  final urls = <String, EntryUrls>{};
  final mods = <Mod>[];
  for (var i = 0; i < size; i++) {
    final group = i ~/ 10;
    final mod = _mod(i);
    mods.add(mod);
    urls[mod.entryKey] = EntryUrls.of('', {
      for (var j = 0; j < _sizes[group % 10]; j++)
        _url(j % 10 == 9 ? size + i : group, j):
            const ['FaceURL', 'MeshURL', 'DiffuseURL'][j % 3],
      if (i % 10 == 3) everywhere: 'FaceURL',
    });
  }
  final folder = FolderNames('images');
  void add(String url) {
    final name = utf8.encode('${getFileNameFromURL(url)}.png');
    folder.add(name, 0, name.length);
  }

  add(everywhere);
  for (var i = 0; i < 8500; i++) {
    add(_url(i ~/ 20, i % 20));
  }
  final none = AssetFileMap.empty();
  final files = ExistingAssetsListsState(
      assetBundles: none,
      audio: none,
      images: AssetFileMap.of(folder),
      models: none,
      pdf: none);
  final container = ProviderContainer(overrides: [
    modsProvider.overrideWith(() => _Library(mods)),
    existingAssetListsProvider.overrideWith((ref) => _Files(ref, files)),
  ]);
  final original = debugPrint;
  final phases = <String>[];
  debugPrint = (message, {wrapWidth}) => phases.add('$message');
  try {
    await container.read(modsProvider.future);
    container.read(libraryUrlsProvider).replaceAll(urls, since: 0);
    final library = container.read(modsProvider.notifier);
    container.read(filteredModsProvider);
    // As an entry with 945 URLs
    final selected = mods[90];
    final scenarios = {
      'none': {for (var j = 9; j < 200; j += 10) _url(size + 90, j)},
      'nine': {
        for (var j = 0; j < 20; j++)
          if (j % 10 != 9) _url(9, j)
      },
      'tenth': {everywhere},
    };
    for (var trial = -1; trial < trials; trial++) {
      for (final MapEntry(key: label, value: used) in scenarios.entries) {
        final names = {for (final url in used) getFileNameFromURL(url)};
        await Future<void>.delayed(const Duration(milliseconds: 20));
        var last = 0, longest = 0;
        final watch = Stopwatch()..start();
        void tick() {
          final now = watch.elapsedMicroseconds;
          longest = max(longest, now - last);
          last = now;
        }

        final timer =
            Timer.periodic(const Duration(milliseconds: 1), (_) => tick());
        await library.updateSelectedMod(selected);
        final own = watch.elapsedMicroseconds;
        phases.clear();
        await library.refreshModsWithSharedAssets(names,
            excludeEntryKey: selected.entryKey);
        final shared = watch.elapsedMicroseconds - own;
        final before = watch.elapsedMicroseconds;
        container.read(filteredModsProvider);
        final list = watch.elapsedMicroseconds - before;
        tick();
        timer.cancel();
        // The same for every correct implementation.
        var changed = 0, count = 0, existing = 0;
        final paths = StringBuffer();
        for (final mod in library.getAllMods()) {
          if (mod.assetCount == 0) continue;
          changed++;
          count += mod.assetCount;
          existing += mod.existingAssetCount;
          for (final type in AssetTypeEnum.values) {
            for (final asset in mod.getAssetsByType(type)) {
              paths.write('${asset.url}${asset.filePath}');
            }
          }
        }
        if (trial >= 0) {
          emit(jsonEncode([
            size, trial, label, own, shared, list, longest, //
            changed, count, existing, '$paths'.hashCode, phases,
          ]));
        }
      }
    }
  } finally {
    debugPrint = original;
    container.dispose();
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final out = File('samples.log');
  void emit(String line) =>
      out.writeAsStringSync('$line\n', mode: FileMode.append);
  try {
    await profile(4337, 5, emit);
  } catch (e, s) {
    emit('$e\n$s');
    exit(1);
  }
  exit(0);
}
