import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tts_mod_vault/src/assets/asset_lists.dart';
import 'package:tts_mod_vault/src/backups/backup_status.dart';
import 'package:tts_mod_vault/src/library/filtering/sort_and_filter_state.dart';
import 'package:tts_mod_vault/src/library/library.dart';
import 'package:tts_mod_vault/src/library/library_providers.dart';
import 'package:tts_mod_vault/src/library/library_state.dart';
import 'package:tts_mod_vault/src/library/mod.dart';

class _CountingMod extends Fake implements Mod {
  _CountingMod(this.name);
  final String name;
  int reads = 0;

  @override
  String get lowercaseSaveName {
    reads++;
    return name;
  }
}

class _Library extends ModsStateNotifier {
  _Library(this.mods);
  final List<Mod> mods;
  @override
  Future<ModsState> build() async => ModsState(mods: mods);
}

Mod _mod(int i, {int? missing, String? title}) => Mod(
  modType: ModTypeEnum.mod,
  jsonFilePath: 'workshop/$i.json',
  jsonFileName: '$i.json',
  parentFolderName: i.isEven ? 'a' : 'b',
  saveName: title ?? '${i % 3 == 0 ? "Other" : "Game"} ${i % 7}',
  backupStatus: ExistingBackupStatusEnum.noBackup,
  createdAtTimestamp: i % 5,
  lastModifiedTimestamp: i % 9,
  backup: null,
  dateTimeStamp: null,
  imageFilePath: null,
  assetLists: AssetLists(),
  assetCount: 10,
  existingAssetCount: 10 - (missing ?? i % 4),
  audioVisibility: AudioAssetVisibility.useGlobalSetting,
  hasAudioAssets: false,
);

void main() {
  late ProviderContainer container;
  late List<Mod> mods;
  setUp(() async {
    mods = List.generate(120, (i) => _mod(i));
    container = ProviderContainer(
      overrides: [modsProvider.overrideWith(() => _Library(mods))],
    );
    addTearDown(container.dispose);
    await container.read(modsProvider.future);
  });
  List<Mod> read() => container.read(filteredModsProvider);

  test(
    'clearing a warm search reuses order without reading sort keys',
    () async {
      final entries = [_CountingMod('beta'), _CountingMod('alpha')];
      final local = ProviderContainer(
        overrides: [modsProvider.overrideWith(() => _Library(entries))],
      );
      addTearDown(local.dispose);
      await local.read(modsProvider.future);
      final full = local.read(filteredModsProvider);
      expect(full, entries.reversed.toList());
      final query = local.read(modsSearchQueryProvider.notifier);
      query.state = 'beta';
      expect(local.read(filteredModsProvider), [entries.first]);
      for (final m in entries) {
        m.reads = 0;
      }
      query.state = '';
      expect(local.read(filteredModsProvider), full);
      expect(entries.map((m) => m.reads), [0, 0]);
    },
  );

  test(
    'subsets retain exact filter-then-sort tie order across sort changes',
    () {
      final filters = container.read(sortAndFilterProvider.notifier);
      final query = container.read(modsSearchQueryProvider.notifier);
      final original = mods.toList();
      final orders = <SortOptionEnum, Comparator<Mod>>{
        SortOptionEnum.alphabeticalAsc: (a, b) =>
            a.lowercaseSaveName.compareTo(b.lowercaseSaveName),
        SortOptionEnum.dateCreatedDesc: (a, b) =>
            b.createdAtTimestamp.compareTo(a.createdAtTimestamp),
        SortOptionEnum.lastModifiedDesc: (a, b) =>
            b.lastModifiedTimestamp.compareTo(a.lastModifiedTimestamp),
        SortOptionEnum.missingAssets: (a, b) =>
            b.missingAssetCount.compareTo(a.missingAssetCount),
      };
      for (final entry in orders.entries) {
        filters.setSortOption(entry.key);
        final full = original.toList()..sort(entry.value);
        expect(read(), full);
        query.state = 'GAME';
        final matches = original.where((m) => m.saveName.startsWith('Game'));
        expect(read(), matches.toList()..sort(entry.value));
        filters.addFilteredModFolder('a');
        expect(
          read(),
          matches.where((m) => m.parentFolderName == 'a').toList()
            ..sort(entry.value),
        );
        filters.resetState();
        query.state = '';
        expect(read(), full);
        expect(mods, original);
      }
    },
  );

  test('warm subset without ties follows cached order and keeps original references', () {
    final library = container.read(modsProvider.notifier);
    final z = _mod(0, title: 'Special Z');
    final a = _mod(1, title: 'Special A');
    final b = _mod(2, title: 'Special B');
    for (final m in [z, a, b]) {
      library.updateMod(m);
    }
    final full = read();
    expect(full, hasLength(mods.length));
    final query = container.read(modsSearchQueryProvider.notifier);
    query.state = 'SPECIAL';
    expect(read(), [a, b, z]);
    query.state = 'special b';
    expect(read(), [b]);
    query.state = '';
    expect(read(), full);
  });

  test('selective first read, result mutation and asset updates keep selection by path', () {
    final query = container.read(modsSearchQueryProvider.notifier);
    final filters = container.read(sortAndFilterProvider.notifier);
    filters.setSortOption(SortOptionEnum.missingAssets);
    query.state = 'absent';
    expect(read(), isEmpty);
    query.state = '';
    final full = read();
    expect(full, hasLength(mods.length));
    full.clear();
    query.state = 'a';
    expect(read(), hasLength(80));
    query.state = '';
    expect(read(), hasLength(mods.length));
    final replacement = _mod(1, missing: 10);
    container.read(multiModsProvider.notifier).state = {mods[1].jsonFilePath};
    expect(container.read(selectedModProvider), same(mods[1]));
    container.read(modsProvider.notifier).updateMod(replacement);
    expect(read().first, same(replacement));
    expect(container.read(selectedModProvider), same(replacement));
    expect(read(), isNot(contains(mods[1])));
  });
}
