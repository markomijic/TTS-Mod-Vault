import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart'
    show StateNotifierProvider, StateProvider;
import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;
import 'package:tts_mod_vault/src/library/filtering/sort_and_filter.dart'
    show SortAndFilterNotifier;
import 'package:tts_mod_vault/src/library/filtering/sort_and_filter_state.dart'
    show FilterAssetsEnum, SortAndFilterState, SortOptionEnum;
import 'package:tts_mod_vault/src/library/library.dart' show ModsStateNotifier;
import 'package:tts_mod_vault/src/library/library_state.dart' show ModsState;
import 'package:tts_mod_vault/src/library/hidden_entries.dart'
    show HiddenEntries;
import 'package:tts_mod_vault/src/library/library_urls.dart' show LibraryUrls;
import 'package:tts_mod_vault/src/library/loading/url_cache.dart' show UrlCache;
import 'package:tts_mod_vault/src/library/mod.dart' show ModTypeEnum, Mod;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show dataFolderProvider;

final multiModsProvider = StateProvider<Set<String>>((ref) => {});

final selectedModProvider = Provider<Mod?>((ref) {
  final paths = ref.watch(multiModsProvider);
  if (paths.isEmpty) return null;

  final modsState = ref.watch(modsProvider);
  if (!modsState.hasValue) return null;

  final modType = ref.watch(selectedModTypeProvider);
  final selectedPath = paths.first;
  final data = modsState.value!;

  final list = switch (modType) {
    ModTypeEnum.mod => data.mods,
    ModTypeEnum.save => data.saves,
    ModTypeEnum.savedObject => data.savedObjects,
  };

  for (final mod in list) {
    if (mod.jsonFilePath == selectedPath) return mod;
  }
  return null;
});

final selectedModsListProvider = Provider<List<Mod>>((ref) {
  final paths = ref.watch(multiModsProvider);
  if (paths.isEmpty) return [];

  final modsState = ref.watch(modsProvider);
  if (!modsState.hasValue) return [];

  final modType = ref.watch(selectedModTypeProvider);
  final data = modsState.value!;

  final list = switch (modType) {
    ModTypeEnum.mod => data.mods,
    ModTypeEnum.save => data.saves,
    ModTypeEnum.savedObject => data.savedObjects,
  };

  final modsByPath = {for (final mod in list) mod.jsonFilePath: mod};
  return paths.map((p) => modsByPath[p]).whereType<Mod>().toList();
});

final libraryUrlsProvider = Provider((ref) => LibraryUrls());

final urlCacheProvider = Provider(
    (ref) => UrlCache(folder: ref.watch(dataFolderProvider)?.earlier));

final hiddenEntriesProvider = Provider(HiddenEntries.new);

final modsSearchQueryProvider = StateProvider<String>((ref) => '');

final selectedModTypeProvider = StateProvider<ModTypeEnum>(
  (ref) => ModTypeEnum.mod,
);

final loadingMessageProvider = StateProvider<String>((ref) => appText.loading);

final modsProvider = AsyncNotifierProvider<ModsStateNotifier, ModsState>(
  () => ModsStateNotifier(),
);

final sortAndFilterProvider =
    StateNotifierProvider<SortAndFilterNotifier, SortAndFilterState>(
      (ref) => SortAndFilterNotifier(ref),
    );

final refreshingSharedAssetsProvider = StateProvider<bool>((ref) => false);

/// How many changes to the definition of a single entry are running.
final changingEntriesProvider = StateProvider<int>((ref) => 0);

final filteredModsProvider = Provider<List<Mod>>((ref) {
  final order = ref.watch(_modOrderProvider);
  final query = ref.watch(modsSearchQueryProvider).toLowerCase();
  return order.search(query);
});

class _ModOrder {
  _ModOrder(this.source, this.compare, this.matchesFilters);

  final List<Mod> source;
  final Comparator<Mod> compare;
  final bool Function(Mod) matchesFilters;
  List<Mod>? _sorted;

  List<Mod> search(String query) {
    if (query.isEmpty) {
      final sorted = _sorted ??= (source.where(matchesFilters).toList()
        ..sort(compare));
      // Consumers receive a fresh list and cannot mutate the cached order.
      return sorted.toList();
    }
    final sorted = _sorted;
    if (sorted != null) {
      final result = <Mod>[];
      var tied = false;
      var excluded = false;
      for (final mod in sorted) {
        if (mod.lowercaseSaveName.contains(query)) {
          if (!tied && result.isNotEmpty && compare(result.last, mod) == 0) {
            tied = true;
          }
          result.add(mod);
        } else {
          excluded = true;
        }
        // List.sort is unstable. A subset with ties needs the same input
        // order as the original filter-then-sort operation.
        if (tied && excluded) break;
      }
      if (!tied || !excluded) return result;
    }

    // A selective first read should only sort its matches.
    return source
        .where(
          (mod) => mod.lowercaseSaveName.contains(query) && matchesFilters(mod),
        )
        .toList()
      ..sort(compare);
  }
}

// Keep only the current tab and filter configuration. Changing the query
// alone leaves the ordered references available for the next search.
final _modOrderProvider = Provider<_ModOrder>((ref) {
  final state = ref.watch(modsProvider).unwrapPrevious().value;
  final selectedModType = ref.watch(selectedModTypeProvider);
  final sortAndFilter = ref.watch(sortAndFilterProvider);
  final source = switch (selectedModType) {
    ModTypeEnum.mod => state?.mods,
    ModTypeEnum.save => state?.saves,
    ModTypeEnum.savedObject => state?.savedObjects,
  };
  final Comparator<Mod> compare = switch (sortAndFilter.sortOption) {
    SortOptionEnum.alphabeticalAsc => (a, b) => a.lowercaseSaveName.compareTo(
      b.lowercaseSaveName,
    ),
    SortOptionEnum.dateCreatedDesc => (a, b) => b.createdAtTimestamp.compareTo(
      a.createdAtTimestamp,
    ),
    SortOptionEnum.missingAssets => (a, b) => b.missingAssetCount.compareTo(
      a.missingAssetCount,
    ),
    SortOptionEnum.lastModifiedDesc => (
      a,
      b,
    ) => b.lastModifiedTimestamp.compareTo(a.lastModifiedTimestamp),
  };
  final selectedBackupStatuses = sortAndFilter.filteredBackupStatuses;

  final selectedFolders = switch (selectedModType) {
    ModTypeEnum.mod => sortAndFilter.filteredModsFolders,
    ModTypeEnum.save => sortAndFilter.filteredSavesFolders,
    ModTypeEnum.savedObject => sortAndFilter.filteredSavedObjectsFolders,
  };

  return _ModOrder(source ?? const [], compare, (mod) {
    if (selectedFolders.isNotEmpty) {
      if (!selectedFolders.contains(mod.parentFolderName)) {
        return false; // Exclude if not in selected folders
      }
    }

    if (selectedBackupStatuses.isNotEmpty) {
      if (!selectedBackupStatuses.contains(mod.backupStatus)) {
        return false; // Exclude if not in selected backup statuses
      }
    }

    if (sortAndFilter.filteredAssets.isNotEmpty) {
      final filters = sortAndFilter.filteredAssets;
      final downloadComplete = mod.isDownloadComplete;
      if (filters.contains(FilterAssetsEnum.complete) && !downloadComplete) {
        return false;
      }
      if (filters.contains(FilterAssetsEnum.missing) && downloadComplete) {
        return false;
      }
      if (filters.contains(FilterAssetsEnum.audio) && !mod.hasAudioAssets) {
        return false;
      }
      if (filters.contains(FilterAssetsEnum.image) &&
          !mod.assetLists.hasType(AssetTypeEnum.image)) {
        return false;
      }
      if (filters.contains(FilterAssetsEnum.model) &&
          !mod.assetLists.hasType(AssetTypeEnum.model)) {
        return false;
      }
      if (filters.contains(FilterAssetsEnum.pdf) &&
          !mod.assetLists.hasType(AssetTypeEnum.pdf)) {
        return false;
      }
      if (filters.contains(FilterAssetsEnum.assetBundle) &&
          !mod.assetLists.hasType(AssetTypeEnum.assetBundle)) {
        return false;
      }
    }

    return true;
  });
});
