import 'dart:convert' show utf8;
import 'dart:io' show Directory, File, FileSystemEntity, FileSystemException;
import 'dart:isolate' show Isolate;
import 'dart:typed_data' show Uint8List;

import 'package:flutter/foundation.dart' show compute;
import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show AsyncNotifier, AsyncValue, AsyncValueExtensions;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_urls.dart'
    show EntryUrls, isAssetOfType;
import 'package:tts_mod_vault/src/assets/asset_index.dart' show AssetFoldersScan;
import 'package:tts_mod_vault/src/assets/asset_name.dart'
    show assetStemKey, assetUrlKey, getFileNameFromURL, newSteamUserContentUrl, oldCloudUrl;
import 'package:tts_mod_vault/src/assets/asset_lists.dart'
    show AssetLists;
import 'package:tts_mod_vault/src/assets/asset.dart'
    show Asset;
import 'package:tts_mod_vault/src/backups/backup_status.dart'
    show ExistingBackupStatusEnum, isBackupOutOfDate;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/library/loading/library_loader.dart'
    show loadLibrary;
import 'package:tts_mod_vault/src/library/mod.dart'
    show
        AudioAssetVisibility,
        InitialMod,
        Mod,
        ModTypeEnum,
        libraryEntryKey;
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart'
    show
        InitialModsIsolateData,
        RenameModParams,
        UpdateUrlPrefixesParams,
        extractUrlsFromJson,
        extractUrlsInIsolate,
        extractUrlsFromJsonBytes,
        filesToRename,
        isUsableUrl,
        replaceUrls,
        processInitialModsInIsolate,
        AssetRenamer,
        renameModSaveNameIsolate,
        buildAssetListsFromUrls,
        updateUrlPrefixesFilesIsolate;
import 'package:tts_mod_vault/src/shared/platform/json_file.dart'
    show copyFile, replaceJsonFile;
import 'package:tts_mod_vault/src/shared/widgets/cover_image.dart'
    show coverChanged;
import 'package:tts_mod_vault/src/library/asset_users.dart' show AssetUsers;
import 'package:tts_mod_vault/src/library/library_state.dart' show ModsState;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show existingAssetListsProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider, backupProvider, existingBackupsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show
        changingEntriesProvider,
        hiddenEntriesProvider,
        libraryUrlsProvider,
        loadingMessageProvider,
        selectedModTypeProvider,
        sortAndFilterProvider,
        refreshingSharedAssetsProvider,
        multiModsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;
import 'package:tts_mod_vault/src/backups/backup_filename.dart'
    show getBackupFilename, getBackupFilenameByMod, sanitizeFileName;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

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
    progress(appText.loading);
    ref.read(logProvider.notifier).info(appText.loadingTheLibrary);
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
          warnings.add(appText.couldNotClearTheCache(error));
        }
      }
      // Workers list the folders while this isolate goes on.
      assets = ref.read(existingAssetListsProvider.notifier).startLoading();
      try {
        await ref.read(existingBackupsProvider.notifier).loadExistingBackups();
      } catch (error) {
        warnings.add(appText.couldNotLoadBackups(error));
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
      _logLoaded(state.requireValue);
    } catch (error, stack) {
      ref
          .read(logProvider.notifier)
          .error(appText.libraryNotLoaded(failureReason(error)));
      state = AsyncValue.error(error, stack);
    } finally {
      assets?.cancel();
    }
    return state;
  }

  void _logLoaded(ModsState loaded) {
    final log = ref.read(logProvider.notifier);
    final counts = '${appText.modCount(loaded.mods.length)}, '
        '${appText.saveCount(loaded.saves.length)}'
        '${loaded.savedObjects.isEmpty ? '' : ', '
            '${appText.savedObjectCount(loaded.savedObjects.length)}'}';
    if (loaded.loadWarnings.isEmpty && loaded.skippedPaths.isEmpty) {
      log.info(appText.libraryLoaded(counts));
      return;
    }
    final skipped = loaded.skippedPaths.length;
    log.warning(
      appText.libraryPartiallyLoaded(
        counts,
        skipped > 0 ? appText.andSkipped(skipped) : '',
      ),
      details: {
        if (loaded.loadWarnings.isNotEmpty)
          appText.detailProblems: loaded.loadWarnings.join('\n'),
        if (skipped > 0)
          appText.detailSkipped: [
            for (final MapEntry(key: path, value: reason)
                in loaded.skippedPaths.entries)
              '$path ($reason)',
          ].join('\n'),
      },
    );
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
          for (final path in paths) path: appText.refreshToRetryIndexing,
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

    // The details only show entries of the current tab.
    if (ref.read(selectedModTypeProvider) == modType) {
      setSelectedMod(completeMod);
    }
    return completeMod;
  }

  /// Copies a save's JSON file (and its sibling image) into [targetFolder] using
  /// [fileName] as the new base name, then registers it as a mod.
  ///
  /// The log has the outcome. If a file with the chosen name already exists in
  /// [targetFolder], nothing is copied.
  Future<void> saveAsMod(
    Mod save,
    String targetFolder,
    String fileName,
  ) async {
    final log = ref.read(logProvider.notifier);
    void logFailure(String reason) => log.error(
        appText.notSavedAsMod(save.saveName, reason),
        details: {appText.detailFolder: targetFolder},
        mod: save);
    try {
      // Strip a typed .json, but nothing else, as in "Game v1.5".
      final typed = p.basename(fileName.trim());
      final baseName = p.extension(typed).toLowerCase() == '.json'
          ? p.withoutExtension(typed)
          : typed;
      if (baseName.isEmpty || typed.toLowerCase() == '.json') {
        logFailure(appText.fileNameInvalid);
        return;
      }

      final targetPath = p.join(targetFolder, '$baseName.json');

      // Warn and abort on collision instead of overwriting
      if (File(targetPath).existsSync()) {
        logFailure(appText.jsonExistsInFolder(baseName));
        return;
      }

      final imagePath = p.join(targetFolder, '$baseName.png');
      if ((save.imageFilePath ?? '').isNotEmpty &&
          File(imagePath).existsSync()) {
        logFailure(appText.imageExistsInFolder(baseName));
        return;
      }

      // Ensure the target folder exists
      await Directory(targetFolder).create(recursive: true);

      // Copy the JSON file
      await copyFile(File(save.jsonFilePath), targetPath);

      // Copy the sibling image if present (failure does not abort the operation)
      if (save.imageFilePath != null && save.imageFilePath!.isNotEmpty) {
        try {
          final imageSource = File(save.imageFilePath!);
          if (imageSource.existsSync()) {
            await copyFile(imageSource, imagePath);
            coverChanged(imagePath);
          }
        } catch (e) {
          log.warning(
              appText.imageNotCopied(save.saveName, failureReason(e)),
              mod: save);
        }
      }

      // Register the copied file as a mod
      Mod? added;
      var reason = '';
      try {
        added = await indexSingleMod(targetPath, ModTypeEnum.mod);
      } catch (error) {
        reason = failureReason(error);
      }
      if (added == null) {
        log.warning(
          appText.savedNotInLibrary(save.saveName),
          details: {
            appText.detailSavedTo: targetPath,
            if (reason.isNotEmpty) appText.detailReason: reason,
          },
        );
        return;
      }
      log.success(appText.savedAsMod(save.saveName),
          details: {appText.detailSavedTo: targetPath});
    } catch (e) {
      logFailure(failureReason(e));
    }
  }

  /// After the backup names that belong to the entries changed.
  void matchBackupsAgain() =>
      updateModsBatch(getAllMods().map(_getModWithBackup).toList());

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
      if (!isBackupOutOfDate(backup.lastModifiedTimestamp, dateTimeStamp)) {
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

  /// Stores the result of a check. Without invalid URLs, one that isn't
  /// [isComplete] would look as if everything were fine, so it isn't kept.
  Future<void> updateModInvalidUrls(Mod mod, List<String> found,
      {bool isComplete = true}) async {
    final invalidUrls = isComplete || found.isNotEmpty ? found : null;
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
    final storage = ref.read(storageProvider);
    if (invalidUrls == null) {
      await storage.deleteModInvalidUrls(mod.entryKey);
      return;
    }
    await storage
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
        if (isAssetOfType(element.value, assetType)) {
          // Determine if audio should be ignored for this specific mod
          if (assetType == AssetTypeEnum.audio) {
            hasAudioInJson = true;

            if (ignoreAudio) {
              continue; // Skip adding to urlsByType
            }
          }

          urlsByType[assetType]!.add(element.key);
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

  /// The log has the result.
  Future<void> deleteMod(Mod mod) async {
    final log = ref.read(logProvider.notifier);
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
        try {
          if (await imageFile.exists()) await imageFile.delete();
        } on FileSystemException catch (error) {
          // The entry is gone all the same.
          log.warning(
              appText.imageNotDeleted(mod.saveName, failureReason(error)),
              details: {appText.detailFile: imageFile.path},
              mod: mod);
        }
      }

      // Clean up cached storage data
      await ref.read(storageProvider).deleteMod(mod.entryKey);
      ref.read(libraryUrlsProvider).remove(mod.entryKey);
      log.success(appText.entryDeleted(mod.modType.label, mod.saveName),
          details: {appText.detailFile: mod.jsonFilePath});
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
      log.error(
        appText.fileNotDeleted(
          mod.saveName,
          mod.modType.label,
          failureReason(e),
        ),
        mod: mod,
      );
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

  /// All URLs of an entry with their files, also audio that is hidden.
  Map<String, List<String>> filesByUrl(Mod mod) {
    final urls = ref.read(libraryUrlsProvider)[mod.entryKey]?.toMap();
    final lists = urls == null
        ? mod.assetLists
        : _getAssetListsFromUrls(urls, AudioAssetVisibility.alwaysShow).$1;
    final files = <String, List<String>>{};
    for (final type in AssetTypeEnum.values) {
      for (final asset in lists.ofType(type)) {
        (files[asset.url] ??= []).addAll([?asset.filePath]);
      }
    }
    return files;
  }

  /// Who uses [files], also among hidden entries. Call this before changing any
  /// definition.
  Future<AssetUsers> findAssetUsers(Set<String> files) async {
    if (files.isEmpty) return AssetUsers.find(const {}, files);
    try {
      if (state.asData?.value.scanIncomplete != false) {
        return AssetUsers.unknown();
      }
      final hidden = await ref.read(hiddenEntriesProvider).scan();
      final urls = {...ref.read(libraryUrlsProvider).all, ...hidden.urls};
      if (hidden.unreadable.isNotEmpty ||
          getAllMods().any((mod) => urls[mod.entryKey] == null)) {
        return AssetUsers.unknown();
      }
      return await AssetUsers.find(urls, files);
    } catch (error) {
      debugPrint('findAssetUsers error: $error');
      return AssetUsers.unknown();
    }
  }

  /// Each file that kept its name, which no longer fits the URL.
  void logFailedRenames(Mod mod, Map<String, String> reasons) {
    for (final MapEntry(key: path, value: reason) in reasons.entries) {
      ref.read(logProvider.notifier).error(
        appText.fileNotRenamed(mod.saveName, p.basename(path), reason),
        details: {appText.detailFile: path},
        mod: mod,
      );
    }
  }

  void _logUnreadable(Mod mod, {required bool isChanged}) => ref
      .read(logProvider.notifier)
      .error(
        '${isChanged ? appText.urlsChangedFileIncomplete : appText.urlsNotUpdatedFileIncomplete}'
        ': ${mod.saveName}',
        mod: mod,
      );

  /// The app is busy until [change] ends, so that no backup or deletion starts
  /// meanwhile.
  Future<T> _whileChanging<T>(Future<T> Function() change) async {
    final running = ref.read(changingEntriesProvider.notifier);
    running.state++;
    try {
      return await change();
    } finally {
      if (running.mounted) running.state--;
    }
  }

  Future<void> updateModAsset({
    required Mod selectedMod,
    required Asset oldAsset,
    required AssetTypeEnum assetType,
    required String newAssetUrl,
    required bool renameFile,
  }) =>
      _whileChanging(() => _updateModAsset(
          selectedMod, oldAsset, assetType, newAssetUrl, renameFile));

  Future<void> _updateModAsset(
    Mod selectedMod,
    Asset oldAsset,
    AssetTypeEnum assetType,
    String newAssetUrl,
    bool renameFile,
  ) async {
    try {
      if (!_isLoaded) {
        return;
      }

      final libraryUrls = ref.read(libraryUrlsProvider);
      final Mod completeMod;
      Map<String, String>? urls;
      final files = renameFile
          ? filesByUrl(selectedMod)[oldAsset.url] ?? const <String>[]
          : const <String>[];
      libraryUrls.beginEdit(selectedMod.entryKey);
      try {
        final users =
            await findAssetUsers(files.map(AssetRenamer.keyOf).toSet());
        await _replaceUrlInJsonFile(
          selectedMod.jsonFilePath,
          oldAsset.url,
          newAssetUrl,
        );
        final jsonURLs = _urlsOfComplete(selectedMod.jsonFilePath,
            await File(selectedMod.jsonFilePath).readAsBytes());
        if (jsonURLs == null) {
          _logUnreadable(selectedMod, isChanged: true);
          return;
        }

        for (final file in files) {
          // The entry itself can still have another link to the file.
          final key = AssetRenamer.keyOf(file);
          final used = users.usedByOthers(selectedMod.entryKey, {key});
          final reason = await _renameInWorker(file, newAssetUrl,
              jsonURLs.keys.map(assetUrlKey).contains(key) ? {key} : used);
          if (reason != null) logFailedRenames(selectedMod, {file: reason});
        }
        if (files.isNotEmpty) {
          await ref
              .read(existingAssetListsProvider.notifier)
              .loadExistingAssetsLists();
        }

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
      ref
          .read(logProvider.notifier)
          .success(
            appText.urlReplaced(selectedMod.saveName),
            details: {
              appText.detailOldUrl: oldAsset.url,
              appText.detailNewUrl: newAssetUrl,
            },
            mod: selectedMod,
          );
    } catch (e) {
      ref
          .read(logProvider.notifier)
          .error(
            appText.urlNotReplaced(selectedMod.saveName, failureReason(e)),
            details: {
              appText.detailOldUrl: oldAsset.url,
              appText.detailNewUrl: newAssetUrl,
            },
            mod: selectedMod,
          );
    }
  }

  /// Renames the mod by replacing the top-level "SaveName" value in its JSON
  /// file. Returns `false` when that failed, or when the file has no "SaveName"
  /// property (e.g. saved objects) and nothing is changed. The log says which.
  Future<bool> renameMod(
    Mod mod,
    String newSaveName, {
    bool renameBackup = false,
  }) =>
      _whileChanging(() => _renameMod(mod, newSaveName, renameBackup));

  Future<bool> _renameMod(
      Mod mod, String newSaveName, bool renameBackup) async {
    if (mod.modType == ModTypeEnum.savedObject) {
      return _renameSavedObject(mod, newSaveName.trim(), renameBackup);
    }
    final log = ref.read(logProvider.notifier);
    try {
      final trimmedName = newSaveName.trim();

      final renamed = await compute(
        renameModSaveNameIsolate,
        RenameModParams(mod.jsonFilePath, trimmedName),
      );

      if (!renamed) {
        log.warning(
            appText.entryHasNoName(mod.saveName),
            mod: mod);
        return false;
      }

      // The same URLs, but no longer from the file as it was scanned.
      final libraryUrls = ref.read(libraryUrlsProvider);
      final urls = libraryUrls[mod.entryKey];
      if (urls != null) libraryUrls.setEdited(mod.entryKey, urls.toMap());

      final fileStat = await File(mod.jsonFilePath).stat();

      // Rename the matching backup so it keeps matching the mod under its new
      // name, preserving whichever filename form the existing backup used.
      ExistingBackup? renamedBackup;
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

        renamedBackup =
            await _renameBackup(mod, trimmedName, newBackupFilename);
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
        backup: renamedBackup ?? mod.backup,
        backupStatus: mod.backupStatus,
        assetLists: mod.assetLists,
        assetCount: mod.assetCount,
        existingAssetCount: mod.existingAssetCount,
        hasAudioAssets: mod.hasAudioAssets,
        audioVisibility: mod.audioVisibility,
        invalidUrls: mod.invalidUrls,
      );

      if (renamedBackup != null) {
        updateMod(updatedMod);
      } else {
        // The backup with the old name can belong to another entry.
        await updateModBackup(updatedMod);
      }
      log.success(appText.entryRenamed(mod.saveName, trimmedName),
          mod: updatedMod);
      return true;
    } catch (e) {
      log.error(
        appText.entryNotRenamed(mod.saveName, failureReason(e)),
        mod: mod,
      );
      return false;
    }
  }

  /// Gives the backup of [mod] another [filename], for its new [name]. [mod] is
  /// the entry as it was before. Returns null if the backup keeps its name.
  Future<ExistingBackup?> _renameBackup(
      Mod mod, String name, String filename) async {
    final backup = mod.backup!;
    if (backup.filename == filename) return null;
    final log = ref.read(logProvider.notifier);
    final details = {appText.detailBackup: backup.filepath};
    final other = await ref
        .read(backupProvider.notifier)
        .sharedBackups()
        .otherOwner(backup.filepath, mod);
    if (other != null) {
      log.warning(appText.backupOfOtherNotRenamed(backup.filename, other.name),
          details: details, mod: mod);
      return null;
    }
    final renamed = await ref
        .read(existingBackupsProvider.notifier)
        .renameBackupFile(backup, filename);
    if (renamed == null) {
      log.warning(appText.backupNotRenamed(backup.filename, name),
          details: details, mod: mod);
    }
    return renamed;
  }

  /// The game and the Vault name a saved object after its file.
  Future<bool> _renameSavedObject(
      Mod mod, String name, bool renameBackup) async {
    final log = ref.read(logProvider.notifier);
    bool fail(String reason) {
      log.error(appText.entryNotRenamed(mod.saveName, reason), mod: mod);
      return false;
    }

    try {
      if (!_isLoaded) return false;
      if (name.isEmpty || sanitizeFileName('$name.json') != '$name.json') {
        return fail(appText.fileNameInvalid);
      }
      final folder = p.dirname(mod.jsonFilePath);
      final jsonPath = p.join(folder, '$name.json');
      final imagePath = p.join(folder, '$name.png');
      final image = mod.imageFilePath;
      final hasImage = image != null && File(image).existsSync();
      // Only the case may differ, which is the same file on most disks.
      bool isTaken(String path, String old) =>
          File(path).existsSync() && !FileSystemEntity.identicalSync(path, old);
      if (isTaken(jsonPath, mod.jsonFilePath)) {
        return fail(appText.jsonExistsInFolder(name));
      }
      if (hasImage && isTaken(imagePath, image)) {
        return fail(appText.imageExistsInFolder(name));
      }

      await File(mod.jsonFilePath).rename(jsonPath);
      if (hasImage) {
        try {
          await File(image).rename(imagePath);
          coverChanged(imagePath);
        } on FileSystemException catch (error) {
          log.warning(
              appText.imageNotCopied(mod.saveName, failureReason(error)),
              mod: mod);
        }
      }

      // The place of an entry is its identity.
      final key = libraryEntryKey(mod.modType, jsonPath);
      final storage = ref.read(storageProvider);
      final libraryUrls = ref.read(libraryUrlsProvider);
      final urls = libraryUrls[mod.entryKey];
      if (key != mod.entryKey) await storage.deleteMod(mod.entryKey);
      // Also without a choice, because an earlier file can have left one.
      await storage.setModAudioPreference(key, mod.audioVisibility);
      if (mod.invalidUrls case final invalid?) {
        await storage.saveModInvalidUrls(
            key, mod.lastModifiedTimestamp, invalid,
            revision: urls?.revision ?? '');
      } else {
        await storage.deleteModInvalidUrls(key);
      }
      if (renameBackup && mod.backup != null) {
        final filename = getBackupFilename(
          saveName: name,
          jsonFileName: name,
          modType: mod.modType,
          forceIncludeJsonFilename: false,
        );
        await _renameBackup(mod, name, filename);
      }

      libraryUrls.remove(mod.entryKey);
      if (urls != null) libraryUrls.setScanned(key, urls);
      final updated = _getModWithBackup(Mod(
        modType: mod.modType,
        jsonFilePath: jsonPath,
        jsonFileName: name,
        parentFolderName: mod.parentFolderName,
        saveName: name,
        createdAtTimestamp: mod.createdAtTimestamp,
        lastModifiedTimestamp: mod.lastModifiedTimestamp,
        dateTimeStamp: mod.dateTimeStamp,
        imageFilePath: File(imagePath).existsSync() ? imagePath : null,
        backup: null,
        backupStatus: ExistingBackupStatusEnum.noBackup,
        assetLists: mod.assetLists,
        assetCount: mod.assetCount,
        existingAssetCount: mod.existingAssetCount,
        hasAudioAssets: mod.hasAudioAssets,
        audioVisibility: mod.audioVisibility,
        invalidUrls: mod.invalidUrls,
      ));
      final current = state.requireValue;
      state = AsyncValue.data(current.copyWith(savedObjects: [
        for (final other in current.savedObjects)
          other.jsonFilePath == mod.jsonFilePath ? updated : other,
      ]));
      setSelectedMod(updated);
      log.success(appText.entryRenamed(mod.saveName, name), mod: updated);
      return true;
    } catch (error) {
      return fail(failureReason(error));
    }
  }

  Future<void> _replaceUrlInJsonFile(
    String filePath,
    String oldUrl,
    String newUrl,
  ) async {
    if (!isUsableUrl(newUrl)) throw FormatException(appText.urlNotUsable);
    if (!await _replaceUrlInWorker(filePath, oldUrl, newUrl)) {
      throw FormatException(appText.urlNotInFile);
    }
  }

  Future<void> updateUrlPrefixes(
    Mod mod,
    List<String> oldPrefixes,
    String newPrefix,
    bool renameFile,
  ) =>
      _whileChanging(
          () => _updateUrlPrefixes(mod, oldPrefixes, newPrefix, renameFile));

  Future<void> _updateUrlPrefixes(
    Mod mod,
    List<String> oldPrefixes,
    String newPrefix,
    bool renameFile,
  ) async {
    final assets = filesByUrl(mod);
    final modJsonFilePath = mod.jsonFilePath;

    final log = ref.read(logProvider.notifier);
    final libraryUrls = ref.read(libraryUrlsProvider);
    Mod? completeMod;
    Map<String, String>? urls;
    var failedRenames = 0;
    log.info(appText.urlUpdateStarted(mod.saveName), mod: mod);
    libraryUrls.beginEdit(mod.entryKey);
    try {
      if (!isUsableUrl(newPrefix)) throw FormatException(appText.urlNotUsable);
      final files =
          renameFile ? filesToRename(assets, oldPrefixes) : const <String>{};
      final users = await findAssetUsers(files);
      final result = await compute(
        updateUrlPrefixesFilesIsolate,
        UpdateUrlPrefixesParams(
          modJsonFilePath,
          oldPrefixes,
          newPrefix,
          renameFile,
          assets,
          usedByOthers: users.usedByOthers(mod.entryKey, files),
        ),
      );
      logFailedRenames(mod, result.failedRenames);
      failedRenames = result.failedRenames.length;
      final jsonURLs =
          _urlsOfComplete(modJsonFilePath, utf8.encode(result.jsonString));
      if (jsonURLs == null) {
        _logUnreadable(mod, isChanged: result.updated);
        return;
      }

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
    } catch (error) {
      log.error(appText.urlsNotUpdated(mod.saveName, failureReason(error)),
          mod: mod);
      return;
    } finally {
      libraryUrls.endEdit(mod.entryKey, urls);
    }

    if (completeMod == null) {
      log.info(appText.urlUpdateNothingToChange(mod.saveName),
          mod: mod);
      return;
    }
    updateMod(completeMod);
    if (failedRenames > 0) {
      log.warning(
        appText.urlUpdateFinishedNotRenamed(
          mod.saveName,
          appText.fileCount(failedRenames),
        ),
        mod: mod,
      );
    } else {
      log.success(appText.urlUpdateFinished(mod.saveName), mod: mod);
    }
  }
}

/// Returns whether the definition had the URL.
Future<bool> _replaceUrlInWorker(String path, String oldUrl, String newUrl) =>
    Isolate.run(() async {
      final file = File(path);
      final (:json, :urls) = replaceUrls(
          await file.readAsString(), [oldUrl], {oldUrl: newUrl});
      if (urls.isEmpty) return false;
      await replaceJsonFile(file, json, mustParse: false);
      return true;
    });

Future<String?> _renameInWorker(
        String file, String newUrl, Set<String>? used) =>
    Isolate.run(() => AssetRenamer(used).rename(file, newUrl));

// On its own, so that the closure carries nothing but [entry] along.
Future<EntryUrls?> _readUrls(InitialMod entry) => Isolate.run(
    () => extractUrlsInIsolate([entry]).urls[entry.entryKey]);
