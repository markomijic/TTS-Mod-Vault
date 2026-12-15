import 'dart:io';
import 'dart:isolate';
import 'dart:math' show max;
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:tts_mod_vault/src/assets/asset_index_state.dart';
import 'package:tts_mod_vault/src/settings/directories/directories_state.dart';
import 'package:tts_mod_vault/src/settings/settings_state.dart';
import 'package:tts_mod_vault/src/storage/storage.dart';
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart';
import 'package:tts_mod_vault/src/library/library_state.dart';

/// Builds one library snapshot. File-level omissions are recoverable.
/// Storage and worker failures propagate to the caller with the original stack.
Future<ModsState> loadLibrary({
  required DirectoriesState directories,
  required SettingsState settings,
  required ExistingAssetsListsState existingAssets,
  required Storage storage,
  required Mod Function(Mod) attachBackup,
  required void Function(String) reportProgress,
  required List<String> initialWarnings,
}) async {
  for (final root in [directories.modsDir, directories.savesDir]) {
    if (root.isEmpty || !await Directory(root).exists()) {
      throw FileSystemException('Library folder unavailable', root);
    }
  }
  reportProgress('Creating lists of items to load');
  final workshopDir = directories.workshopDir;
  final savesDir = directories.savesDir;
  final savedObjectsDir = directories.savedObjectsDir;
  final ignoredSubfolders = settings.ignoredSubfolders;

  final jsonPathsFutures = [
    Isolate.run(
      () => getJsonFilesInDirectory(
        directoryPath: workshopDir,
        recoverWorkshop: true,
        optional: true,
        ignoredSubfolders: ignoredSubfolders,
      ),
    ),
    Isolate.run(
      () => getJsonFilesInDirectory(
        directoryPath: savesDir,
        ignoredSubfolders: ["Saved Objects", ...ignoredSubfolders],
      ),
    ),
  ];

  final showSavedObjects = settings.showSavedObjects;
  if (showSavedObjects) {
    jsonPathsFutures.add(
      Isolate.run(
        () => getJsonFilesInDirectory(
          directoryPath: savedObjectsDir,
          optional: true,
          ignoredSubfolders: ignoredSubfolders,
        ),
      ),
    );
  }

  final scans = await Future.wait(jsonPathsFutures);
  final warnings = [
    ...initialWarnings,
    for (final scan in scans) ...scan.warnings
  ];
  final jsonPaths = [for (final scan in scans) scan.paths];

  debugPrint('loadModsData - getting initial mods ${DateTime.now()}');

  List<(ModTypeEnum type, List<String>)> allPaths = [
    (ModTypeEnum.mod, jsonPaths[0]),
    (ModTypeEnum.save, jsonPaths[1]),
  ];

  if (showSavedObjects) {
    allPaths.add((ModTypeEnum.savedObject, jsonPaths[2]));
  }

  final initialMods = await _getInitialMods(allPaths);
  await storage.bindLegacyAudioPreferences(directories);
  final headers = initialMods.map((entry) => entry.jsonFilePath).toSet();
  final skipped = <String, String>{
    // Mixed batches omit empty definitions. Never prune on that partial scan.
    for (final entry in initialMods)
      if (entry.sizeBytes == 0) entry.jsonFilePath: 'Empty entry definition',
    for (final paths in jsonPaths)
      for (final path in paths)
        if (!headers.contains(path)) path: 'Could not read entry metadata',
  };
  final cachedUrls = storage.getFreshModUrls(initialMods);
  final audioPreferences = storage.getAllModAudioPreferences();

  // Create adaptive batches based on file sizes
  debugPrint('loadModsData - creating adaptive batches, ${DateTime.now()}');
  final List<List<InitialMod>> adaptiveBatches = await Isolate.run(
    () => createAdaptiveBatchesInIsolate(initialMods),
  );
  debugPrint(
    'loadModsData - created ${adaptiveBatches.length} adaptive batches',
  );

  // Distribute batches across isolates
  final numberOfIsolates = max(Platform.numberOfProcessors - 2, 2);
  debugPrint(
    'Using $numberOfIsolates isolates for ${adaptiveBatches.length} batches',
  );

  final batchesPerIsolate = _distributeBatchesAcrossIsolates(
    adaptiveBatches,
    numberOfIsolates,
  );
  debugPrint('Batch distribution:');
  for (int i = 0; i < batchesPerIsolate.length; i++) {
    final totalMods = batchesPerIsolate[i].expand((batch) => batch).length;
    debugPrint(
      '  Isolate $i: ${batchesPerIsolate[i].length} batches, $totalMods mods',
    );
  }

  // Create work data for each isolate
  final ignoreAudio = settings.ignoreAudioAssets;

  final List<IsolateWorkData> isolateWorkData = batchesPerIsolate.map((
    batches,
  ) {
    // Get all mods for this isolate to prepare relevant cached data
    final allModsForIsolate = batches.expand((batch) => batch).toList();

    return IsolateWorkData(
      batches: batches,
      cachedAssetLists: Map.fromEntries(
        allModsForIsolate.map(
          (mod) => MapEntry(mod.entryKey, cachedUrls[mod.entryKey]),
        ),
      ),
      ignoreAudioAssets: ignoreAudio,
      modAudioPreferences: Map.fromEntries(
        allModsForIsolate.map(
          (mod) => MapEntry(
            mod.entryKey,
            audioPreferences[mod.entryKey] ??
                AudioAssetVisibility.useGlobalSetting,
          ),
        ),
      ),
      // Pass asset maps for O(1) existence checks in isolate
      existingAssetBundles: existingAssets.assetBundles,
      existingAudio: existingAssets.audio,
      existingImages: existingAssets.images,
      existingModels: existingAssets.models,
      existingPdf: existingAssets.pdf,
    );
  }).toList();

  debugPrint('Starting ${isolateWorkData.length} isolates in parallel');

  reportProgress(showSavedObjects
      ? 'Loading ${jsonPaths[0].length} mods, ${jsonPaths[1].length} saves and ${jsonPaths[2].length} saved objects'
      : 'Loading ${jsonPaths[0].length} mods and ${jsonPaths[1].length} saves');

  final List<IsolateWorkResult> allResults = await Future.wait(
    isolateWorkData
        .map(
          (workData) =>
              Isolate.run(() => processMultipleBatchesInIsolate(workData)),
        )
        .toList(),
  );

  debugPrint(
    'All isolates completed at ${DateTime.now()}. Processing results...',
  );

  final List<Mod> allProcessedMods = [];
  final List<ModStorageUpdate> allStorageUpdates = [];

  for (final result in allResults) {
    skipped.addAll(result.skippedPaths);
    allProcessedMods.addAll(result.processedMods);
    allStorageUpdates.addAll(result.storageUpdates);
  }

  if (allStorageUpdates.isNotEmpty) {
    debugPrint('Applying ${allStorageUpdates.length} storage updates...');
    reportProgress('Updating cached data');

    await storage.saveModCache(allStorageUpdates);

    debugPrint('Bulk storage operations completed ${DateTime.now()}');
  }

  final allInvalidUrlResults = storage.getAllModInvalidUrlResults();
  final mods = <Mod>[];
  final saves = <Mod>[];
  final savedObjects = <Mod>[];

  for (final mod in allProcessedMods) {
    final cachedInvalidResult = allInvalidUrlResults[mod.entryKey];
    final cachedInvalidUrls = cachedInvalidResult != null &&
            cachedInvalidResult.lastModifiedTimestamp ==
                mod.lastModifiedTimestamp
        ? cachedInvalidResult.invalidUrls
        : null;

    // Apply audio preference to mod
    final modWithPreference = Mod(
      modType: mod.modType,
      jsonFilePath: mod.jsonFilePath,
      jsonFileName: mod.jsonFileName,
      parentFolderName: mod.parentFolderName,
      saveName: mod.saveName,
      createdAtTimestamp: mod.createdAtTimestamp,
      lastModifiedTimestamp: mod.lastModifiedTimestamp,
      dateTimeStamp: mod.dateTimeStamp,
      imageFilePath: mod.imageFilePath,
      backupStatus: mod.backupStatus,
      backup: mod.backup,
      assetLists: mod.assetLists,
      assetCount: mod.assetCount,
      existingAssetCount: mod.existingAssetCount,
      hasAudioAssets: mod.hasAudioAssets,
      audioVisibility: audioPreferences[mod.entryKey] ?? mod.audioVisibility,
      invalidUrls: cachedInvalidUrls,
    );

    switch (modWithPreference.modType) {
      case ModTypeEnum.mod:
        mods.add(attachBackup(modWithPreference));
        break;
      case ModTypeEnum.save:
        saves.add(attachBackup(modWithPreference));
        break;
      case ModTypeEnum.savedObject:
        if (showSavedObjects) {
          savedObjects.add(attachBackup(modWithPreference));
        }
        break;
    }
  }

  // A partial scan cannot establish that an absent entry was removed.
  if (skipped.isEmpty &&
      warnings.isEmpty &&
      await Directory(workshopDir).exists()) {
    await storage
        .pruneOrphanedModData(allProcessedMods.map((m) => m.entryKey).toSet());
  }
  return ModsState(
      mods: mods,
      saves: saves,
      savedObjects: savedObjects,
      scanIncomplete:
          skipped.isNotEmpty || scans.any((scan) => scan.warnings.isNotEmpty),
      skippedPaths: Map.unmodifiable(skipped),
      loadWarnings: List.unmodifiable(warnings));
}

Future<List<InitialMod>> _getInitialMods(
  List<(ModTypeEnum type, List<String>)> allPaths,
) async {
  List<InitialMod> allMods = [];
  int allPathsLength = 0;

  for (final paths in allPaths) {
    allPathsLength += paths.$2.length;
  }

  if (allPathsLength == 0) {
    return [];
  }

  final numberOfIsolates = max(Platform.numberOfProcessors - 2, 2);
  final chunkSize = (allPathsLength / numberOfIsolates).ceil();
  final totalChunks = (allPathsLength / chunkSize).ceil();

  debugPrint(
    'getInitialMods - Processing $allPathsLength files in $totalChunks chunks using $numberOfIsolates isolates',
  );

  // Process files in chunks across multiple isolates
  List<Future<List<InitialMod>>> futures = [];

  for (final paths in allPaths) {
    for (int i = 0; i < paths.$2.length; i += chunkSize) {
      final chunk = paths.$2.skip(i).take(chunkSize).toList();

      final isolateData = InitialModsIsolateData(
        jsonsPaths: chunk,
        modType: paths.$1,
      );

      futures.add(
        Isolate.run(() => processInitialModsInIsolate(isolateData)),
      );

      // Limit concurrent isolates to prevent overwhelming the system
      if (futures.length >= numberOfIsolates) {
        final results = await Future.wait(futures);
        for (final result in results) {
          allMods.addAll(result);
        }
        futures.clear();
      }
    }
  }

  // Process any remaining futures
  if (futures.isNotEmpty) {
    final results = await Future.wait(futures);
    for (final result in results) {
      allMods.addAll(result);
    }
  }

  debugPrint('getInitialMods - Completed processing ${allMods.length} files');
  return allMods;
}

/// Distributes batches evenly across the specified number of isolates
List<List<List<InitialMod>>> _distributeBatchesAcrossIsolates(
  List<List<InitialMod>> batches,
  int numberOfIsolates,
) {
  final List<List<List<InitialMod>>> batchesPerIsolate = [];

  // Initialize empty lists for each isolate
  for (int i = 0; i < numberOfIsolates; i++) {
    batchesPerIsolate.add(<List<InitialMod>>[]);
  }

  final baseBatchesPerIsolate = batches.length ~/ numberOfIsolates;
  final remainder = batches.length % numberOfIsolates;

  int batchIndex = 0;
  for (int isolateIndex = 0; isolateIndex < numberOfIsolates; isolateIndex++) {
    final batchesForThisIsolate =
        baseBatchesPerIsolate + (isolateIndex < remainder ? 1 : 0);

    for (int j = 0; j < batchesForThisIsolate; j++) {
      if (batchIndex < batches.length) {
        batchesPerIsolate[isolateIndex].add(batches[batchIndex++]);
      }
    }
  }

  // Remove empty isolate work (shouldn't happen, but just in case)
  return batchesPerIsolate.where((batches) => batches.isNotEmpty).toList();
}
