import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tts_mod_vault/src/assets/asset_lists.dart';
import 'package:tts_mod_vault/src/backups/backup_status.dart';
import 'package:tts_mod_vault/src/library/filtering/sort_and_filter_state.dart';
import 'package:tts_mod_vault/src/library/library.dart';
import 'package:tts_mod_vault/src/library/library_providers.dart';
import 'package:tts_mod_vault/src/library/library_state.dart';
import 'package:tts_mod_vault/src/library/mod.dart';

class SyntheticLibrary extends ModsStateNotifier {
  SyntheticLibrary(this.mods);
  final List<Mod> mods;
  @override
  Future<ModsState> build() async => ModsState(mods: mods);
}

enum Corpus { mixed, ascii, repeated }

Mod syntheticMod(int i, Corpus corpus, {String? cover}) {
  const regions = [
    'Azure',
    'Amber',
    'Coral',
    'Ivory',
    'Étoile',
    'Frost',
    'Jade',
    'Onyx',
  ];
  final id = corpus == Corpus.repeated ? i % 54 : i;
  final region = regions[id % 8];
  final number = (id ~/ 2).toString().padLeft(5, '0');
  var name = '$region Realm Pack #$number';
  if (id % 5 == 0) {
    name += ' — Campaign Edition';
  } else if (id % 11 == 0 && corpus != Corpus.repeated) {
    name = 'Realm Classic';
  }
  if (corpus != Corpus.mixed) {
    name = name.replaceAll('É', 'E').replaceAll('—', '-');
  }
  return Mod(
    modType: ModTypeEnum.mod,
    jsonFilePath: 'mods/$i.json',
    jsonFileName: '$i.json',
    parentFolderName: 'folder${i % 10}',
    saveName: name,
    backupStatus: ExistingBackupStatusEnum.values[i % 4],
    createdAtTimestamp: i,
    lastModifiedTimestamp: (i * 7919) % 100003,
    backup: null,
    dateTimeStamp: null,
    imageFilePath: cover,
    assetLists: AssetLists(),
    assetCount: 10,
    existingAssetCount: 10 - i % 3,
    audioVisibility: AudioAssetVisibility.useGlobalSetting,
    hasAudioAssets: false,
  );
}

Future<void> profile(
  int size,
  void Function(String) emit, {
  Corpus corpus = Corpus.mixed,
}) async {
  final mods = List.generate(size, (i) => syntheticMod(i, corpus))
    ..shuffle(Random(42));
  final c = ProviderContainer(
    overrides: [modsProvider.overrideWith(() => SyntheticLibrary(mods))],
  );
  try {
    await c.read(modsProvider.future);
    final filters = c.read(sortAndFilterProvider.notifier);
    final query = c.read(modsSearchQueryProvider.notifier);
    final names = {for (final m in mods) m: m.saveName.toLowerCase()};
    c.read(filteredModsProvider);
    for (var trial = -2; trial < 20; trial++) {
      void measure(
        String label,
        void Function() change,
        bool Function(Mod) matches, {
        int Function(Mod)? descending,
      }) {
        final sw = Stopwatch()..start();
        change();
        final result = c.read(filteredModsProvider);
        sw.stop();
        final expected = mods.where(matches).toSet();
        for (var i = 0; i < result.length; i++) {
          final m = result[i];
          if (!expected.remove(m)) {
            throw StateError('Unexpected item in $label');
          }
          if (i == 0) continue;
          final prev = result[i - 1];
          if (descending == null
              ? names[prev]!.compareTo(names[m]!) > 0
              : descending(prev) < descending(m)) {
            throw StateError('Invalid order in $label');
          }
        }
        if (expected.isNotEmpty) throw StateError('Missing items in $label');
        if (trial >= 0) {
          emit(
            jsonEncode([
              corpus.name,
              size,
              trial,
              label,
              result.length,
              sw.elapsedMicroseconds,
            ]),
          );
        }
      }

      bool all(Mod m) => true;
      bool missing(Mod m) => m.existingAssetCount < 10;
      bool folder(Mod m) => m.parentFolderName == 'folder1';
      bool status(Mod m) => m.backupStatus == ExistingBackupStatusEnum.noBackup;
      measure('broad', () => query.state = 'ReALm', all);
      measure(
        'region',
        () => query.state = corpus == Corpus.mixed ? 'éTOILE' : 'eTOILE',
        (m) =>
            names[m]!.startsWith(corpus == Corpus.mixed ? 'étoile' : 'etoile'),
      );
      measure(
        'rare',
        () => query.state = '00001',
        (m) => names[m]!.endsWith('00001'),
      );
      measure('absent', () => query.state = 'void', (_) => false);
      measure('clear', () => query.state = '', all);
      measure(
        'created',
        () => filters.setSortOption(SortOptionEnum.dateCreatedDesc),
        all,
        descending: (m) => m.createdAtTimestamp,
      );
      measure(
        'broadCreated',
        () => query.state = 'ReALm',
        all,
        descending: (m) => m.createdAtTimestamp,
      );
      query.state = '';
      c.read(filteredModsProvider);
      measure(
        'modified',
        () => filters.setSortOption(SortOptionEnum.lastModifiedDesc),
        all,
        descending: (m) => m.lastModifiedTimestamp,
      );
      measure(
        'missingSort',
        () => filters.setSortOption(SortOptionEnum.missingAssets),
        all,
        descending: (m) => m.missingAssetCount,
      );
      filters.setSortOption(SortOptionEnum.alphabeticalAsc);
      c.read(filteredModsProvider);
      measure(
        'missing',
        () => filters.addFilteredAssets(FilterAssetsEnum.missing),
        missing,
      );
      measure('combined', () {
        filters.addFilteredModFolder('folder1');
        filters.addFilteredBackupStatus(ExistingBackupStatusEnum.noBackup);
      }, (m) => missing(m) && folder(m) && status(m));
      filters.resetState();
      c.read(filteredModsProvider);
      measure('folder', () => filters.addFilteredModFolder('folder1'), folder);
      filters.resetState();
      c.read(filteredModsProvider);
      measure(
        'backup',
        () =>
            filters.addFilteredBackupStatus(ExistingBackupStatusEnum.noBackup),
        status,
      );
      filters.resetState();
      c.read(filteredModsProvider);
    }
  } finally {
    c.dispose();
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final out = File('samples.log');
  void emit(String line) =>
      out.writeAsStringSync('$line\n', mode: FileMode.append);
  try {
    for (final size in [1000, 4220, 10000, 50000]) {
      await profile(size, emit, corpus: Corpus.ascii);
      await profile(
        size,
        emit,
        corpus: size == 4220 ? Corpus.repeated : Corpus.mixed,
      );
    }
  } catch (e, s) {
    emit('$e\n$s');
    exit(1);
  }
  exit(0);
}
