import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart'
    show StateNotifierProvider, StateProvider;
import 'package:tts_mod_vault/src/library/filtering/sort_and_filter.dart'
    show SortAndFilterNotifier;
import 'package:tts_mod_vault/src/library/filtering/sort_and_filter_state.dart'
    show FilterAssetsEnum, SortAndFilterState, SortOptionEnum;
import 'package:tts_mod_vault/src/library/library.dart' show ModsStateNotifier;
import 'package:tts_mod_vault/src/library/library_state.dart' show ModsState;
import 'package:tts_mod_vault/src/library/mod.dart' show ModTypeEnum, Mod;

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

final modsSearchQueryProvider = StateProvider<String>((ref) => '');

final selectedModTypeProvider = StateProvider<ModTypeEnum>(
  (ref) => ModTypeEnum.mod,
);

final loadingMessageProvider = StateProvider<String>((ref) => 'Loading');

final modsProvider = AsyncNotifierProvider<ModsStateNotifier, ModsState>(
  () => ModsStateNotifier(),
);

final sortAndFilterProvider =
    StateNotifierProvider<SortAndFilterNotifier, SortAndFilterState>(
      (ref) => SortAndFilterNotifier(ref),
    );

final refreshingSharedAssetsProvider = StateProvider<bool>((ref) => false);

final filteredModsProvider = Provider<List<Mod>>((ref) {
  final searchQuery = ref.watch(modsSearchQueryProvider);
  final sortAndFilter = ref.watch(sortAndFilterProvider);
  final selectedBackupStatuses = ref
      .watch(sortAndFilterProvider)
      .filteredBackupStatuses;
  final selectedModType = ref.watch(selectedModTypeProvider);
  final modsState = ref.watch(modsProvider).unwrapPrevious().value;

  if (modsState == null) {
    return [];
  }

  List<Mod> allMods = switch (selectedModType) {
    ModTypeEnum.mod => modsState.mods,
    ModTypeEnum.save => modsState.saves,
    ModTypeEnum.savedObject => modsState.savedObjects,
  };

  Set<String> selectedFolders = switch (selectedModType) {
    ModTypeEnum.mod => sortAndFilter.filteredModsFolders,
    ModTypeEnum.save => sortAndFilter.filteredSavesFolders,
    ModTypeEnum.savedObject => sortAndFilter.filteredSavesFolders,
  };

  // Filter mods
  List<Mod> filteredMods = allMods.where((mod) {
    if (searchQuery.isNotEmpty) {
      if (!mod.saveName.toLowerCase().contains(searchQuery.toLowerCase())) {
        return false; // Exclude if doesn't match search
      }
    }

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
      final downloadComplete = mod.modType == ModTypeEnum.savedObject
          ? mod.missingAssetCount == 0
          : mod.isDownloadComplete;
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
          mod.assetLists.images.isEmpty) {
        return false;
      }
      if (filters.contains(FilterAssetsEnum.model) &&
          mod.assetLists.models.isEmpty) {
        return false;
      }
      if (filters.contains(FilterAssetsEnum.pdf) &&
          mod.assetLists.pdf.isEmpty) {
        return false;
      }
      if (filters.contains(FilterAssetsEnum.assetBundle) &&
          mod.assetLists.assetBundles.isEmpty) {
        return false;
      }
    }

    return true;
  }).toList();

  // Sort mods
  switch (sortAndFilter.sortOption) {
    case SortOptionEnum.alphabeticalAsc:
      filteredMods.sort(
        (a, b) => a.saveName.toLowerCase().compareTo(b.saveName.toLowerCase()),
      );
      break;
    case SortOptionEnum.dateCreatedDesc:
      filteredMods.sort(
        (a, b) => b.createdAtTimestamp.compareTo(a.createdAtTimestamp),
      );
      break;
    case SortOptionEnum.missingAssets:
      filteredMods.sort(
        (a, b) => (b.missingAssetCount).compareTo(a.missingAssetCount),
      );
      break;
    case SortOptionEnum.lastModifiedDesc:
      filteredMods.sort(
        (a, b) => (b.lastModifiedTimestamp).compareTo(a.lastModifiedTimestamp),
      );
      break;
  }

  return filteredMods;
});
