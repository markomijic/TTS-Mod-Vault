import 'dart:convert' show utf8;
import 'dart:io' show Directory, File;
import 'dart:isolate' show Isolate;
import 'dart:typed_data' show Uint8List;

import 'package:flutter/foundation.dart' show compute;
import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show AsyncNotifier, AsyncValue, AsyncValueExtensions;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_urls.dart' show EntryUrls;
import 'package:tts_mod_vault/src/assets/asset_index.dart' show AssetFoldersScan;
import 'package:tts_mod_vault/src/assets/asset_name.dart'
    show assetStemKey, assetUrlKey, getFileNameFromURL, newSteamUserContentUrl, oldCloudUrl;
import 'package:tts_mod_vault/src/assets/asset_lists.dart'
    show AssetLists;
import 'package:tts_mod_vault/src/assets/asset.dart'
    show Asset;
import 'package:tts_mod_vault/src/backups/backup_status.dart'
    show ExistingBackupStatusEnum;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/library/loading/library_loader.dart'
    show loadLibrary;
import 'package:tts_mod_vault/src/library/mod.dart'
    show AudioAssetVisibility, InitialMod, Mod, ModTypeEnum;
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart'
    show
        InitialModsIsolateData,
        RenameModParams,
        UpdateUrlPrefixesParams,
        extractUrlsFromJson,
        extractUrlsInIsolate,
        extractUrlsFromJsonBytes,
        processInitialModsInIsolate,
        renameAssetFile,
        renameModSaveNameIsolate,
        buildAssetListsFromUrls,
        updateUrlPrefixesFilesIsolate;
import 'package:tts_mod_vault/src/library/library_state.dart' show ModsState;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show existingAssetListsProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider, existingBackupsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show
        libraryUrlsProvider,
        loadingMessageProvider,
        sortAndFilterProvider,
        refreshingSharedAssetsProvider,
        multiModsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;
import 'package:tts_mod_vault/src/backups/backup_filename.dart'
    show getBackupFilename, getBackupFilenameByMod;

class ModsStateNotifier extends AsyncNotifier<ModsState> {
  @override
  Future<ModsState> build() async {
    return ModsState(mods: [], saves: [], savedObjects: []);
  }

  /// After a failed load, the state still has the entries from before. Changing
  /// them would publish them as a complete library, which allows cleanup.
  bool get _isLoaded => state.asData != null;

  List<Mod> getAllMods() {
    return state.maybeWhen(
      data: (state) => [...state.mods, ...state.saves, ...state.savedObjects],
      orElse: () => [],
    );
  }

  Future<AsyncValue<ModsState>> loadModsData({
    bool clearCache = false,
    bool persistDirectories = false,
  }) async {
    void progress(String message) {
      ref.read(loadingMessageProvider.notifier).state = message;
    }
    progress('Loading');
    state = const AsyncValue.loading();
    AssetFoldersScan? assets;
    _notIndexed.clear();
    try {
      if (persistDirectories) {
        await ref.read(directoriesProvider.notifier).saveDirectories();
      }
      final warnings = <String>[];
      if (clearCache) {
        try {
          await ref.read(backupCacheProvider).clear();
          // Last, because a file of an earlier version may be in use.
          await ref.read(storageProvider).clearAllModData();
        } catch (error) {
          warnings.add('Could not clear the cache: $error');
        }
      }
      // Workers list the folders while this isolate goes on.
      assets = ref.read(existingAssetListsProvider.notifier).startLoading();
      try {
        await ref.read(existingBackupsProvider.notifier).loadExistingBackups();
      } catch (error) {
        warnings.add('Could not load backups: $error');
      }
      final snapshot = await loadLibrary(
        directories: ref.read(directoriesProvider),
        settings: ref.read(settingsProvider),
        assetFolders: assets,
        storage: ref.read(storageProvider),
        urls: ref.read(libraryUrlsProvider),
        attachBackup: _getModWithBackup,
        reportProgress: progress,
        initialWarnings: warnings,
      );
      final allProcessedMods = [
        ...snapshot.mods,
        ...snapshot.saves,
        ...snapshot.savedObjects,
      ];
      // Set filters state
      ref.read(sortAndFilterProvider.notifier).resetState();
      ref.read(sortAndFilterProvider.notifier).setFolders(allProcessedMods);

      state = AsyncValue.data(_notIndexed.isEmpty
          ? snapshot
          : _withSkippedPaths(snapshot, _notIndexed));
      final multiMods = ref.read(multiModsProvider);

      if (multiMods.length != 1 ||
          !allProcessedMods.any((mod) => mod.jsonFilePath == multiMods.first)) {
        resetSelectedMod();
      }
    } catch (error, stack) {
      state = AsyncValue.error(error, stack);
    } finally {
      assets?.cancel();
    }
    return state;
  }

  Future<Map<String, String>> getUrlsByMod(
    Mod mod, [
    bool forceExtraction = false,
  ]) async {
    if (forceExtraction) {
      return await extractUrlsFromJson(mod.jsonFilePath);
    }

    return ref.read(libraryUrlsProvider)[mod.entryKey]?.toMap() ??
        await extractUrlsFromJson(mod.jsonFilePath);
  }

  // TODO remove & replace with getCompleteMod + updateMod?
  Future<Mod> updateSelectedMod(Mod selectedMod) async {
    try {
      if (!_isLoaded) return selectedMod;

      final modList = switch (selectedMod.modType) {
        ModTypeEnum.mod => state.value!.mods,
        ModTypeEnum.save => state.value!.saves,
        ModTypeEnum.savedObject => state.value!.savedObjects,
      };

      final modIndex = modList.indexWhere(
        (m) => m.jsonFilePath == selectedMod.jsonFilePath,
      );

      if (modIndex == -1) return selectedMod;

      final urls =
          ref.read(libraryUrlsProvider)[selectedMod.entryKey]?.toMap() ??
          await extractUrlsFromJson(selectedMod.jsonFilePath);

      final updatedMod = await getCompleteMod(selectedMod, urls);
      // Checks the state again. A load may have ended meanwhile.
      updateMod(updatedMod);
      return updatedMod;
    } catch (e, stack) {
      debugPrint('updateSelectedMod error: $e');
      state = AsyncValue.error(e, stack);
    }

    return selectedMod;
  }

  void updateMod(Mod mod) {
    try {
      if (!_isLoaded) return;

      final modList = switch (mod.modType) {
        ModTypeEnum.mod => state.value!.mods,
        ModTypeEnum.save => state.value!.saves,
        ModTypeEnum.savedObject => state.value!.savedObjects,
      };

      final normalizedPath = p.normalize(mod.jsonFilePath);
      final modIndex = modList.indexWhere(
        (m) => p.normalize(m.jsonFilePath) == normalizedPath,
      );

      if (modIndex == -1) return;

      final updatedList = [...modList];
      updatedList[modIndex] = mod;

      switch (mod.modType) {
        case ModTypeEnum.mod:
          state = AsyncValue.data(state.value!.copyWith(mods: updatedList));
          break;
        case ModTypeEnum.save:
          state = AsyncValue.data(state.value!.copyWith(saves: updatedList));
          break;
        case ModTypeEnum.savedObject:
          state = AsyncValue.data(
            state.value!.copyWith(savedObjects: updatedList),
          );
          break;
      }
    } catch (e, stack) {
      debugPrint('updateMod error: $e');
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> addSingleMod(String jsonFilePath, ModTypeEnum modType) async {
    try {
      await indexSingleMod(jsonFilePath, modType);
    } catch (e, stack) {
      debugPrint('addSingleMod error: $e');
      state = AsyncValue.error(e, stack);
    }
  }

  /// Returns the published entry, or null when the library or file is unavailable.
  /// Workshop batches can report an indexing error without losing other entries.
  Future<Mod?> indexSingleMod(String jsonFilePath, ModTypeEnum modType) async {
    if (!_isLoaded) {
      _notIndexed.add(jsonFilePath);
      return null;
    }
    try {
      final indexed = await _indexEntry(jsonFilePath, modType);
      if (indexed == null) _recordSkippedPath(jsonFilePath);
      return indexed;
    } catch (_) {
      _recordSkippedPath(jsonFilePath);
      rethrow;
    }
  }

  void _recordSkippedPath(String path) {
    final snapshot = state.asData?.value;
    if (snapshot == null) {
      _notIndexed.add(path);
      return;
    }
    state = AsyncValue.data(_withSkippedPaths(snapshot, [path]));
  }

  /// Entries that were added while a load was running, which may have missed
  /// them.
  final _notIndexed = <String>{};

  ModsState _withSkippedPaths(ModsState snapshot, Iterable<String> paths) =>
      ModsState(
        mods: snapshot.mods,
        saves: snapshot.saves,
        savedObjects: snapshot.savedObjects,
        loadWarnings: snapshot.loadWarnings,
        skippedPaths: {
          ...snapshot.skippedPaths,
          for (final path in paths) path: 'Refresh to retry indexing',
        },
        scanIncomplete: true,
      );

  Future<Mod?> _indexEntry(String jsonFilePath, ModTypeEnum modType) async {

    final initialMod = await Isolate.run(
      () => processInitialModsInIsolate(
        InitialModsIsolateData(
          jsonsPaths: [p.normalize(jsonFilePath)],
          modType: modType,
        ),
      ),
    );

    if (initialMod.isEmpty) {
      debugPrint('addSingleMod - failed to create initial mod');
      return null;
    }

    final newMod = initialMod.first;

    // Reads it like a load does. A definition that can't be read, or is cut off,
    // counts as skipped, because its files would look unused.
    final read = await _readUrls(newMod);
    if (read == null) return null;
    final urls = read.toMap();
    final tempMod = Mod.fromInitial(
      newMod,
      assetLists: AssetLists(
        assetBundles: [],
        audio: [],
        images: [],
        models: [],
        pdf: [],
      ),
      assetCount: 0,
      existingAssetCount: 0,
      missingAssetCount: 0,
      audioVisibility: ref
          .read(storageProvider)
          .getModAudioPreference(newMod.entryKey),
      hasAudioAssets: false,
    );
    final completeMod = await getCompleteMod(tempMod, urls);

    // A load may have started meanwhile, or failed.
    if (!_isLoaded) return null;
    ref.read(libraryUrlsProvider).setScanned(newMod.entryKey, read);

    // Add to appropriate list or replace if already exists
    final currentState = state.value!;
    final normalizedPath = p.normalize(completeMod.jsonFilePath);

    switch (modType) {
      case ModTypeEnum.mod:
        final existingIndex = currentState.mods.indexWhere(
          (mod) => p.normalize(mod.jsonFilePath) == normalizedPath,
        );
        final updatedList = existingIndex >= 0
            ? [
                ...currentState.mods.sublist(0, existingIndex),
                completeMod,
                ...currentState.mods.sublist(existingIndex + 1),
              ]
            : [...currentState.mods, completeMod];
        state = AsyncValue.data(currentState.copyWith(mods: updatedList));
        ref
            .read(sortAndFilterProvider.notifier)
            .addModFolder(completeMod.parentFolderName);
        break;
      case ModTypeEnum.save:
        final existingIndex = currentState.saves.indexWhere(
          (mod) => p.normalize(mod.jsonFilePath) == normalizedPath,
        );
        final updatedList = existingIndex >= 0
            ? [
                ...currentState.saves.sublist(0, existingIndex),
                completeMod,
                ...currentState.saves.sublist(existingIndex + 1),
              ]
            : [...currentState.saves, completeMod];
        state = AsyncValue.data(currentState.copyWith(saves: updatedList));
        ref
            .read(sortAndFilterProvider.notifier)
            .addSaveFolder(completeMod.parentFolderName);
        break;
      case ModTypeEnum.savedObject:
        final existingIndex = currentState.savedObjects.indexWhere(
          (mod) => p.normalize(mod.jsonFilePath) == normalizedPath,
        );
        final updatedList = existingIndex >= 0
            ? [
                ...currentState.savedObjects.sublist(0, existingIndex),
                completeMod,
                ...currentState.savedObjects.sublist(existingIndex + 1),
              ]
            : [...currentState.savedObjects, completeMod];
        state = AsyncValue.data(
          currentState.copyWith(savedObjects: updatedList),
        );
        ref
            .read(sortAndFilterProvider.notifier)
            .addSavedObjectFolder(completeMod.parentFolderName);
        break;
    }

    // Set as selected mod
    setSelectedMod(completeMod);
    return completeMod;
  }

  /// Copies a save's JSON file (and its sibling image) into [targetFolder] using
  /// [fileName] as the new base name, then registers it as a mod.
  ///
  /// Returns a result message describing the outcome. If a file with the chosen
  /// name already exists in [targetFolder], nothing is copied and a warning
  /// message is returned.
  Future<String> saveAsMod(
    Mod save,
    String targetFolder,
    String fileName,
  ) async {
    try {
      // Strip any user-typed extension to avoid e.g. ".json.json"
      final baseName = p.basenameWithoutExtension(fileName.trim());
      if (baseName.isEmpty) {
        return 'Please enter a valid file name';
      }

      final targetPath = p.join(targetFolder, '$baseName.json');

      // Warn and abort on collision instead of overwriting
      if (File(targetPath).existsSync()) {
        return 'A file named "$baseName.json" already exists in the target folder';
      }

      // Ensure the target folder exists
      await Directory(targetFolder).create(recursive: true);

      // Copy the JSON file
      await File(save.jsonFilePath).copy(targetPath);

      // Copy the sibling image if present (failure does not abort the operation)
      if (save.imageFilePath != null && save.imageFilePath!.isNotEmpty) {
        try {
          final imageSource = File(save.imageFilePath!);
          if (imageSource.existsSync()) {
            await imageSource.copy(p.join(targetFolder, '$baseName.png'));
          }
        } catch (e) {
          debugPrint('saveAsMod - image copy failed: $e');
        }
      }

      // Register the copied file as a mod
      await addSingleMod(targetPath, ModTypeEnum.mod);

      return '${save.saveName} saved as mod successfully';
    } catch (e) {
      debugPrint('saveAsMod error: $e');
      return 'Failed to save as mod: $e';
    }
  }

  Mod _getModWithBackup(Mod mod) {
    try {
      final backup = ref
          .read(existingBackupsProvider.notifier)
          .getBackupByMod(mod);

      return Mod(
        modType: mod.modType,
        jsonFilePath: mod.jsonFilePath,
        jsonFileName: mod.jsonFileName,
        parentFolderName: mod.parentFolderName,
        saveName: mod.saveName,
        createdAtTimestamp: mod.createdAtTimestamp,
        lastModifiedTimestamp: mod.lastModifiedTimestamp,
        dateTimeStamp: mod.dateTimeStamp,
        imageFilePath: mod.imageFilePath,
        assetLists: mod.assetLists,
        assetCount: mod.assetCount,
        existingAssetCount: mod.existingAssetCount,
        audioVisibility: mod.audioVisibility,
        hasAudioAssets: mod.hasAudioAssets,
        backupStatus: getModBackupStatus(
          backup,
          mod.dateTimeStamp,
          mod.existingAssetCount,
        ),
        backup: backup,
        invalidUrls: mod.invalidUrls,
        entryKey: mod.entryKey,
      );
    } catch (e) {
      return mod;
    }
  }

  Future<Mod> getCompleteMod(
    Mod mod,
    Map<String, String> jsonURLs, {
    bool refreshLastModified = false,
  }) async {
    ExistingBackup? backup = ref
        .read(existingBackupsProvider.notifier)
        .getBackupByMod(mod);

    final assetLists = _getAssetListsFromUrls(jsonURLs, mod.audioVisibility);

    int lastModifiedTimestamp = mod.lastModifiedTimestamp;
    if (refreshLastModified) {
      final fileStat = await File(mod.jsonFilePath).stat();
      lastModifiedTimestamp = fileStat.modified.microsecondsSinceEpoch ~/ 1000;
    }

    // Creating new Mod object because copyWith returns previous backup value if new one is null
    return Mod(
      modType: mod.modType,
      jsonFilePath: mod.jsonFilePath,
      jsonFileName: mod.jsonFileName,
      parentFolderName: mod.parentFolderName,
      saveName: mod.saveName,
      createdAtTimestamp: mod.createdAtTimestamp,
      lastModifiedTimestamp: lastModifiedTimestamp,
      dateTimeStamp: mod.dateTimeStamp,
      imageFilePath: mod.imageFilePath,
      backup: backup,
      backupStatus: getModBackupStatus(
        backup,
        mod.dateTimeStamp,
        assetLists.$3,
      ),
      assetLists: assetLists.$1,
      assetCount: assetLists.$2,
      existingAssetCount: assetLists.$3,
      hasAudioAssets: assetLists.$4,
      audioVisibility: mod.audioVisibility,
      invalidUrls: refreshLastModified ? null : mod.invalidUrls,
    );
  }

  ExistingBackupStatusEnum getModBackupStatus(
    ExistingBackup? backup,
    String? dateTimeStamp,
    int existingAssetCount,
  ) {
    ExistingBackupStatusEnum backupStatus = ExistingBackupStatusEnum.noBackup;

    if (backup != null) {
      if (dateTimeStamp == null ||
          backup.lastModifiedTimestamp > int.parse(dateTimeStamp)) {
        if (backup.totalAssetCount != existingAssetCount) {
          backupStatus = ExistingBackupStatusEnum.assetCountMismatch;
        } else {
          backupStatus = ExistingBackupStatusEnum.upToDate;
        }
      } else {
        backupStatus = ExistingBackupStatusEnum.outOfDate;
      }
    }
    return backupStatus;
  }

  /// Finds all mods that reference any of the [affectedFilenames] and
  /// re-processes their asset lists against the current existingAssetListsProvider.
  /// Skips [excludeEntryKey] (typically the already-updated selected mod).
  /// Heavy computation runs in isolates to avoid UI lag.
  Future<void> refreshModsWithSharedAssets(
    Set<String> affectedFilenames, {
    String? excludeEntryKey,
  }) async {
    if (!_isLoaded || affectedFilenames.isEmpty) return;

    ref.read(refreshingSharedAssetsProvider.notifier).state = true;
    try {
      // 1. Read all data on UI thread (fast provider reads)
      final allModUrls = ref.read(libraryUrlsProvider).all;
      final existingAssets = ref.read(existingAssetListsProvider);
      final ignoreAudioGlobal = ref.read(settingsProvider).ignoreAudioAssets;
      final allMods = getAllMods();
      final modAudioPreferences = <String, AudioAssetVisibility>{};
      for (final mod in allMods) {
        modAudioPreferences[mod.entryKey] = mod.audioVisibility;
      }

      // 2. Find affected mods in isolate
      final affectedEntryKeys = await Isolate.run(
        () => _findAffectedModsStatic(
          allModUrls,
          affectedFilenames,
          excludeEntryKey,
        ),
      );

      if (affectedEntryKeys.isEmpty) return;

      // 3. Recompute asset lists in isolate
      final recomputedResults = await Isolate.run(
        () => _recomputeAffectedModAssetsStatic(
          affectedEntryKeys: affectedEntryKeys,
          allModUrls: allModUrls,
          assetBundles: existingAssets.assetBundles,
          audio: existingAssets.audio,
          images: existingAssets.images,
          models: existingAssets.models,
          pdf: existingAssets.pdf,
          ignoreAudioGlobal: ignoreAudioGlobal,
          modAudioPreferences: modAudioPreferences,
        ),
      );

      // 4. Apply updates in a single batch on UI thread
      final recomputedMap = <String, (AssetLists, int, int, bool)>{};
      for (final result in recomputedResults) {
        recomputedMap[result.$1] = (result.$2, result.$3, result.$4, result.$5);
      }

      final updatedMods = <Mod>[];
      for (final mod in allMods) {
        final recomputed = recomputedMap[mod.entryKey];
        if (recomputed == null) continue;

        updatedMods.add(
          Mod(
            modType: mod.modType,
            jsonFilePath: mod.jsonFilePath,
            jsonFileName: mod.jsonFileName,
            parentFolderName: mod.parentFolderName,
            saveName: mod.saveName,
            createdAtTimestamp: mod.createdAtTimestamp,
            lastModifiedTimestamp: mod.lastModifiedTimestamp,
            dateTimeStamp: mod.dateTimeStamp,
            imageFilePath: mod.imageFilePath,
            backup: mod.backup,
            backupStatus: getModBackupStatus(
              mod.backup,
              mod.dateTimeStamp,
              recomputed.$3,
            ),
            audioVisibility: mod.audioVisibility,
            assetLists: recomputed.$1,
            assetCount: recomputed.$2,
            existingAssetCount: recomputed.$3,
            hasAudioAssets: recomputed.$4,
            invalidUrls: mod.invalidUrls,
          ),
        );
      }

      updateModsBatch(updatedMods);
    } finally {
      ref.read(refreshingSharedAssetsProvider.notifier).state = false;
    }
  }

  /// Finds which mod entryKeys reference any of the affected filenames.
  /// Runs in an isolate.
  static Set<String> _findAffectedModsStatic(
    Map<String, EntryUrls> allModUrls,
    Set<String> affectedFilenames,
    String? excludeEntryKey,
  ) {
    final affectedEntryKeys = <String>{};
    final affectedKeys = affectedFilenames.map(assetStemKey).toSet();

    for (final entry in allModUrls.entries) {
      final entryKey = entry.key;
      if (entryKey == excludeEntryKey) continue;

      for (final url in entry.value.toMap().keys) {
        if (affectedKeys.contains(assetUrlKey(url))) {
          affectedEntryKeys.add(entryKey);
          break;
        }
      }
    }

    return affectedEntryKeys;
  }

  /// Recomputes asset lists for affected mods. Runs in an isolate.
  static List<(String, AssetLists, int, int, bool)>
  _recomputeAffectedModAssetsStatic({
    required Set<String> affectedEntryKeys,
    required Map<String, EntryUrls> allModUrls,
    required Map<String, String> assetBundles,
    required Map<String, String> audio,
    required Map<String, String> images,
    required Map<String, String> models,
    required Map<String, String> pdf,
    required bool ignoreAudioGlobal,
    required Map<String, AudioAssetVisibility> modAudioPreferences,
  }) {
    final results = <(String, AssetLists, int, int, bool)>[];

    for (final entryKey in affectedEntryKeys) {
      final urls = allModUrls[entryKey]?.toMap();
      if (urls == null) continue;

      final assetData = buildAssetListsFromUrls(
        urls,
        assetBundles,
        audio,
        images,
        models,
        pdf,
        ignoreAudioGlobal,
        entryKey,
        modAudioPreferences,
      );

      results.add((
        entryKey,
        assetData.$1,
        assetData.$2,
        assetData.$3,
        assetData.$4,
      ));
    }

    return results;
  }

  /// Updates multiple mods in a single state mutation, triggering only one rebuild.
  void updateModsBatch(List<Mod> updatedMods) {
    if (!_isLoaded || updatedMods.isEmpty) return;

    try {
      final updatedByPath = <String, Mod>{};
      for (final mod in updatedMods) {
        updatedByPath[p.normalize(mod.jsonFilePath)] = mod;
      }

      List<Mod>? newMods;
      List<Mod>? newSaves;
      List<Mod>? newSavedObjects;

      for (final mod in updatedMods) {
        switch (mod.modType) {
          case ModTypeEnum.mod:
            newMods ??= [...state.value!.mods];
            break;
          case ModTypeEnum.save:
            newSaves ??= [...state.value!.saves];
            break;
          case ModTypeEnum.savedObject:
            newSavedObjects ??= [...state.value!.savedObjects];
            break;
        }
      }

      void applyToList(List<Mod> list) {
        for (int i = 0; i < list.length; i++) {
          final updated = updatedByPath[p.normalize(list[i].jsonFilePath)];
          if (updated != null) {
            list[i] = updated;
          }
        }
      }

      if (newMods != null) applyToList(newMods);
      if (newSaves != null) applyToList(newSaves);
      if (newSavedObjects != null) applyToList(newSavedObjects);

      state = AsyncValue.data(
        state.value!.copyWith(
          mods: newMods,
          saves: newSaves,
          savedObjects: newSavedObjects,
        ),
      );
    } catch (e, stack) {
      debugPrint('updateModsBatch error: $e');
      state = AsyncValue.error(e, stack);
    }
  }

  Future<Mod> updateModBackup(Mod mod) async {
    ExistingBackup? backup = ref
        .read(existingBackupsProvider.notifier)
        .getBackupByMod(mod);

    // Creating new Mod object because copyWith returns previous backup value if new one is null
    final updatedMod = Mod(
      modType: mod.modType,
      jsonFilePath: mod.jsonFilePath,
      jsonFileName: mod.jsonFileName,
      parentFolderName: mod.parentFolderName,
      saveName: mod.saveName,
      backupStatus: getModBackupStatus(
        backup,
        mod.dateTimeStamp,
        mod.existingAssetCount,
      ),
      createdAtTimestamp: mod.createdAtTimestamp,
      lastModifiedTimestamp: mod.lastModifiedTimestamp,
      backup: backup,
      dateTimeStamp: mod.dateTimeStamp,
      imageFilePath: mod.imageFilePath,
      assetLists: mod.assetLists,
      assetCount: mod.assetCount,
      existingAssetCount: mod.existingAssetCount,
      hasAudioAssets: mod.hasAudioAssets,
      audioVisibility: mod.audioVisibility,
      invalidUrls: mod.invalidUrls,
    );

    updateMod(updatedMod);

    return updatedMod;
  }

  Future<void> updateModInvalidUrls(Mod mod, List<String> invalidUrls) async {
    final updatedMod = Mod(
      modType: mod.modType,
      jsonFilePath: mod.jsonFilePath,
      jsonFileName: mod.jsonFileName,
      parentFolderName: mod.parentFolderName,
      saveName: mod.saveName,
      createdAtTimestamp: mod.createdAtTimestamp,
      lastModifiedTimestamp: mod.lastModifiedTimestamp,
      dateTimeStamp: mod.dateTimeStamp,
      imageFilePath: mod.imageFilePath,
      backup: mod.backup,
      backupStatus: mod.backupStatus,
      assetLists: mod.assetLists,
      assetCount: mod.assetCount,
      existingAssetCount: mod.existingAssetCount,
      hasAudioAssets: mod.hasAudioAssets,
      audioVisibility: mod.audioVisibility,
      invalidUrls: invalidUrls,
    );
    updateMod(updatedMod);
    await ref
        .read(storageProvider)
        .saveModInvalidUrls(
          mod.entryKey,
          mod.lastModifiedTimestamp,
          invalidUrls,
          revision: ref.read(libraryUrlsProvider)[mod.entryKey]?.revision ?? '',
        );
  }

  Future<void> setAudioVisibility(
    String jsonFilePath,
    AudioAssetVisibility visibility,
  ) async {
    Mod? currentEntry() => getAllMods()
        .where((entry) => entry.jsonFilePath == jsonFilePath)
        .firstOrNull;

    final entry = currentEntry();
    if (entry == null || entry.audioVisibility == visibility) return;
    final storage = ref.read(storageProvider);
    final urls = ref.read(libraryUrlsProvider)[entry.entryKey]?.toMap() ??
        await extractUrlsFromJson(entry.jsonFilePath);
    await storage.setModAudioPreference(entry.entryKey, visibility);

    // Keep any validation or backup changes published during the write.
    final mod = currentEntry();
    if (mod == null) return;
    final assetLists = _getAssetListsFromUrls(urls, visibility);
    final updatedMod = Mod(
      modType: mod.modType,
      jsonFilePath: mod.jsonFilePath,
      jsonFileName: mod.jsonFileName,
      parentFolderName: mod.parentFolderName,
      saveName: mod.saveName,
      createdAtTimestamp: mod.createdAtTimestamp,
      lastModifiedTimestamp: mod.lastModifiedTimestamp,
      dateTimeStamp: mod.dateTimeStamp,
      imageFilePath: mod.imageFilePath,
      backup: mod.backup,
      backupStatus: getModBackupStatus(
        mod.backup,
        mod.dateTimeStamp,
        assetLists.$3,
      ),
      audioVisibility: visibility,
      // -----------------------------------------
      assetLists: assetLists.$1,
      assetCount: assetLists.$2,
      existingAssetCount: assetLists.$3,
      hasAudioAssets: assetLists.$4,
      invalidUrls: mod.invalidUrls,
    );

    updateMod(updatedMod);
  }

  Map<String, String> _getAssetMapByType(AssetTypeEnum type) {
    final existingAssets = ref.read(existingAssetListsProvider);
    return switch (type) {
      AssetTypeEnum.assetBundle => existingAssets.assetBundles,
      AssetTypeEnum.audio => existingAssets.audio,
      AssetTypeEnum.image => existingAssets.images,
      AssetTypeEnum.model => existingAssets.models,
      AssetTypeEnum.pdf => existingAssets.pdf,
    };
  }

  List<Asset> _getAssetsByType(List<String> urls, AssetTypeEnum type) {
    final assetMap = _getAssetMapByType(type);

    return urls.map((url) {
      final normalizedUrl = url.replaceAll(oldCloudUrl, newSteamUserContentUrl);
      final filename = getFileNameFromURL(normalizedUrl);
      final filepath =
          assetMap[filename.toLowerCase()]; // O(1) case-insensitive lookup!

      return Asset(
        url: normalizedUrl,
        fileExists: filepath != null,
        type: type,
        filePath: filepath,
      );
    }).toList();
  }

  // TODO remove/replace with isolate method?
  (AssetLists, int, int, bool) _getAssetListsFromUrls(
    Map<String, String> data,
    AudioAssetVisibility visibility,
  ) {
    final ignoreAudioGlobal = ref.read(settingsProvider).ignoreAudioAssets;
    final ignoreAudio = switch (visibility) {
      AudioAssetVisibility.alwaysShow => false,
      AudioAssetVisibility.alwaysHide => true,
      AudioAssetVisibility.useGlobalSetting => ignoreAudioGlobal,
    };

    Map<AssetTypeEnum, List<String>> urlsByType = {
      for (final type in AssetTypeEnum.values) type: [],
    };

    bool hasAudioInJson = false;

    for (final element in data.entries) {
      for (final assetType in AssetTypeEnum.values) {
        if (assetType.subtypes.contains(element.value)) {
          // Determine if audio should be ignored for this specific mod
          if (assetType == AssetTypeEnum.audio) {
            hasAudioInJson = true;

            if (ignoreAudio) {
              break; // Skip adding to urlsByType
            }
          }

          urlsByType[assetType]!.add(element.key);
          break;
        }
      }
    }

    final results = AssetTypeEnum.values
        .map((type) => _getAssetsByType(urlsByType[type] ?? [], type))
        .toList();

    final totalCount = results.expand((list) => list).length;
    final existingFilesCount = results
        .expand((list) => list)
        .where((asset) => asset.fileExists)
        .length;

    return (
      AssetLists(
        assetBundles: results[0],
        audio: results[1],
        images: results[2],
        models: results[3],
        pdf: results[4],
      ),
      totalCount,
      existingFilesCount,
      hasAudioInJson,
    );
  }

  void setSelectedMod(Mod mod) {
    ref.read(multiModsProvider.notifier).state = {mod.jsonFilePath};
  }

  void resetSelectedMod() {
    ref.read(multiModsProvider.notifier).state = {};
  }

  Future<void> deleteMod(Mod mod) async {
    try {
      if (!_isLoaded) return;

      // Delete JSON file
      final jsonFile = File(mod.jsonFilePath);
      if (await jsonFile.exists()) {
        await jsonFile.delete();
      }

      // Delete image file if it exists
      if (mod.imageFilePath != null) {
        final imageFile = File(mod.imageFilePath!);
        if (await imageFile.exists()) {
          await imageFile.delete();
        }
      }

      // Clean up cached storage data
      await ref.read(storageProvider).deleteMod(mod.entryKey);
      ref.read(libraryUrlsProvider).remove(mod.entryKey);
      // A load may have started meanwhile, or failed.
      if (!_isLoaded) return;

      // Remove from state
      final currentState = state.value!;
      final normalizedPath = p.normalize(mod.jsonFilePath);

      switch (mod.modType) {
        case ModTypeEnum.mod:
          final updatedList = currentState.mods
              .where((m) => p.normalize(m.jsonFilePath) != normalizedPath)
              .toList();
          state = AsyncValue.data(currentState.copyWith(mods: updatedList));
          break;
        case ModTypeEnum.save:
          final updatedList = currentState.saves
              .where((m) => p.normalize(m.jsonFilePath) != normalizedPath)
              .toList();
          state = AsyncValue.data(currentState.copyWith(saves: updatedList));
          break;
        case ModTypeEnum.savedObject:
          final updatedList = currentState.savedObjects
              .where((m) => p.normalize(m.jsonFilePath) != normalizedPath)
              .toList();
          state = AsyncValue.data(
            currentState.copyWith(savedObjects: updatedList),
          );
          break;
      }

      resetSelectedMod();
    } catch (e) {
      debugPrint('deleteMod error: $e');
      rethrow;
    }
  }

  /// Null for a definition that is cut off, which then counts as skipped. Its
  /// files would look unused.
  Map<String, String>? _urlsOfComplete(String path, Uint8List bytes) {
    try {
      return extractUrlsFromJsonBytes(bytes);
    } on FormatException {
      _recordSkippedPath(path);
      return null;
    }
  }

  Future<void> updateModAsset({
    required Mod selectedMod,
    required Asset oldAsset,
    required AssetTypeEnum assetType,
    required String newAssetUrl,
    required bool renameFile,
  }) async {
    try {
      if (!_isLoaded) {
        return;
      }

      final libraryUrls = ref.read(libraryUrlsProvider);
      final Mod completeMod;
      Map<String, String>? urls;
      libraryUrls.beginEdit(selectedMod.entryKey);
      try {
        await _replaceUrlInJsonFile(
          selectedMod.jsonFilePath,
          oldAsset.url,
          newAssetUrl,
        );

        if (renameFile && oldAsset.filePath != null) {
          await renameAssetFile(oldAsset.filePath!, newAssetUrl);
          await ref
              .read(existingAssetListsProvider.notifier)
              .setExistingAssetsListByType(assetType);
        }

        final jsonURLs = _urlsOfComplete(selectedMod.jsonFilePath,
            await File(selectedMod.jsonFilePath).readAsBytes());
        if (jsonURLs == null) return;
        completeMod = await getCompleteMod(
          selectedMod,
          jsonURLs,
          refreshLastModified: true,
        );
        urls = jsonURLs;
      } finally {
        libraryUrls.endEdit(selectedMod.entryKey, urls);
      }

      updateMod(completeMod);
    } catch (e) {
      debugPrint('updateModAsset error: $e');
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// Renames the mod by replacing the top-level "SaveName" value in its JSON
  /// file. Returns `false` when the file has no "SaveName" property (e.g. saved
  /// objects), in which case nothing is changed.
  Future<bool> renameMod(
    Mod mod,
    String newSaveName, {
    bool renameBackup = false,
  }) async {
    try {
      final trimmedName = newSaveName.trim();

      final renamed = await compute(
        renameModSaveNameIsolate,
        RenameModParams(mod.jsonFilePath, trimmedName),
      );

      if (!renamed) return false;

      // The same URLs, but no longer from the file as it was scanned.
      final libraryUrls = ref.read(libraryUrlsProvider);
      final urls = libraryUrls[mod.entryKey];
      if (urls != null) libraryUrls.setEdited(mod.entryKey, urls.toMap());

      final fileStat = await File(mod.jsonFilePath).stat();

      // Rename the matching backup so it keeps matching the mod under its new
      // name, preserving whichever filename form the existing backup used.
      var updatedBackup = mod.backup;
      if (renameBackup && mod.backup != null) {
        final usedForce =
            mod.backup!.filename == getBackupFilenameByMod(mod, true) &&
            mod.backup!.filename != getBackupFilenameByMod(mod, false);

        final newBackupFilename = getBackupFilename(
          saveName: trimmedName,
          jsonFileName: mod.jsonFileName,
          modType: mod.modType,
          forceIncludeJsonFilename: usedForce,
        );

        if (newBackupFilename != mod.backup!.filename) {
          final renamedBackup = await ref
              .read(existingBackupsProvider.notifier)
              .renameBackupFile(mod.backup!, newBackupFilename);
          if (renamedBackup != null) {
            updatedBackup = renamedBackup;
          }
        }
      }

      // Creating a new Mod object because copyWith returns the previous backup
      // value when the new one is null.
      final updatedMod = Mod(
        modType: mod.modType,
        jsonFilePath: mod.jsonFilePath,
        jsonFileName: mod.jsonFileName,
        parentFolderName: mod.parentFolderName,
        saveName: trimmedName,
        createdAtTimestamp: mod.createdAtTimestamp,
        lastModifiedTimestamp: fileStat.modified.microsecondsSinceEpoch ~/ 1000,
        dateTimeStamp: mod.dateTimeStamp,
        imageFilePath: mod.imageFilePath,
        backup: updatedBackup,
        backupStatus: mod.backupStatus,
        assetLists: mod.assetLists,
        assetCount: mod.assetCount,
        existingAssetCount: mod.existingAssetCount,
        hasAudioAssets: mod.hasAudioAssets,
        audioVisibility: mod.audioVisibility,
        invalidUrls: mod.invalidUrls,
      );

      updateMod(updatedMod);
      return true;
    } catch (e) {
      debugPrint('renameMod error: $e');
      return false;
    }
  }

  Future<void> _replaceUrlInJsonFile(
    String filePath,
    String oldUrl,
    String newUrl,
  ) async {
    String jsonString = await File(filePath).readAsString();

    final oldUrlAsCloudUrl = oldUrl.startsWith(newSteamUserContentUrl)
        ? oldUrl.replaceFirst(newSteamUserContentUrl, oldCloudUrl)
        : '';

    final targetUrl =
        oldUrlAsCloudUrl.isNotEmpty && jsonString.contains(oldUrlAsCloudUrl)
        ? oldUrlAsCloudUrl
        : oldUrl;

    await File(
      filePath,
    ).writeAsString(jsonString.replaceAll(targetUrl, newUrl));
  }

  Future<void> updateUrlPrefixes(
    Mod mod,
    List<String> oldPrefixes,
    String newPrefix,
    bool renameFile,
  ) async {
    final assets = Map.fromEntries(
      mod.getAllAssets().map((a) => MapEntry(a.url, a.filePath)),
    );
    final modJsonFilePath = mod.jsonFilePath;

    final libraryUrls = ref.read(libraryUrlsProvider);
    Mod? completeMod;
    Map<String, String>? urls;
    libraryUrls.beginEdit(mod.entryKey);
    try {
      final result = await compute(
        updateUrlPrefixesFilesIsolate,
        UpdateUrlPrefixesParams(
          modJsonFilePath,
          oldPrefixes,
          newPrefix,
          renameFile,
          assets,
        ),
      );
      final jsonURLs =
          _urlsOfComplete(modJsonFilePath, utf8.encode(result.jsonString));
      if (jsonURLs == null) return;

      if (result.updated) {
        await ref
            .read(existingAssetListsProvider.notifier)
            .loadExistingAssetsLists();
        completeMod = await getCompleteMod(
          mod,
          jsonURLs,
          refreshLastModified: true,
        );
      }
      urls = jsonURLs;
    } finally {
      libraryUrls.endEdit(mod.entryKey, urls);
    }

    if (completeMod != null) updateMod(completeMod);
  }
}

// On its own, so that the closure carries nothing but [entry] along.
Future<EntryUrls?> _readUrls(InitialMod entry) => Isolate.run(
    () => extractUrlsInIsolate([entry]).urls[entry.entryKey]);
