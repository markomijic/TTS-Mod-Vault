import 'dart:io';
import 'dart:isolate';
import 'dart:math' show max;
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:tts_mod_vault/src/assets/asset_index.dart' show AssetSummary;
import 'package:tts_mod_vault/src/assets/asset_lists.dart' show AssetLists;
import 'package:tts_mod_vault/src/assets/asset_urls.dart' show CachedUrls;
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
  required Future<AssetSummary> Function(List<CachedUrls> entries) findAssets,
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
  final withPreview = {for (final scan in scans) ...scan.withPreview};

  debugPrint('loadModsData - getting initial mods ${DateTime.now()}');

  List<(ModTypeEnum type, List<String>)> allPaths = [
    (ModTypeEnum.mod, jsonPaths[0]),
    (ModTypeEnum.save, jsonPaths[1]),
  ];

  if (showSavedObjects) {
    allPaths.add((ModTypeEnum.savedObject, jsonPaths[2]));
  }

  final initialMods = await _getInitialMods(allPaths, withPreview);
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

  reportProgress(showSavedObjects
      ? 'Loading ${jsonPaths[0].length} mods, ${jsonPaths[1].length} saves and ${jsonPaths[2].length} saved objects'
      : 'Loading ${jsonPaths[0].length} mods and ${jsonPaths[1].length} saves');

  Future<void>? saved;
  final changed = [
    for (final entry in initialMods)
      if (entry.sizeBytes > 0 && !cachedUrls.containsKey(entry.entryKey)) entry,
  ];
  if (changed.isNotEmpty) {
    debugPrint('Reading ${changed.length} entries');
    final updates = <ModStorageUpdate>[];
    for (final result in await Future.wait(
        splitBySize(changed, _workers).map(_extractUrls))) {
      skipped.addAll(result.skippedPaths);
      updates.addAll(result.updates);
    }
    for (final update in updates) {
      cachedUrls[update.entryKey] = update.urls;
    }
    if (updates.isNotEmpty) {
      debugPrint('Applying ${updates.length} storage updates...');
      reportProgress('Updating cached data');
      // The workers look for the assets meanwhile. Awaited below.
      saved = storage.saveModCache(updates)..ignore();
    }
  }

  reportProgress('Loading existing asset files');
  bool ignoreAudio(InitialMod entry) =>
      switch (audioPreferences[entry.entryKey]) {
        AudioAssetVisibility.alwaysShow => false,
        AudioAssetVisibility.alwaysHide => true,
        _ => settings.ignoreAudioAssets,
      };
  final loaded = [
    for (final entry in initialMods)
      if (entry.sizeBytes > 0 && cachedUrls.containsKey(entry.entryKey)) entry,
  ];
  final assets = await findAssets(
      [for (final entry in loaded) cachedUrls[entry.entryKey]!]);
  await saved;

  final allInvalidUrlResults = storage.getAllModInvalidUrlResults();
  final mods = <Mod>[];
  final saves = <Mod>[];
  final savedObjects = <Mod>[];

  for (final (index, entry) in loaded.indexed) {
    final summary = assets.of(index, ignoreAudio: ignoreAudio(entry));
    final invalid = allInvalidUrlResults[entry.entryKey];
    final mod = attachBackup(Mod.fromInitial(
      entry,
      assetLists: AssetLists.onDemand(
        cachedUrls[entry.entryKey]!,
        assets.files,
        ignoreAudio: ignoreAudio(entry),
        filledTypes: summary.filledTypes,
      ),
      assetCount: summary.count,
      existingAssetCount: summary.existing,
      missingAssetCount: summary.count - summary.existing,
      hasAudioAssets: summary.hasAudio,
      audioVisibility: audioPreferences[entry.entryKey] ??
          AudioAssetVisibility.useGlobalSetting,
      invalidUrls: invalid?.lastModifiedTimestamp == entry.lastModifiedTimestamp
          ? invalid?.invalidUrls
          : null,
    ));

    switch (entry.modType) {
      case ModTypeEnum.mod:
        mods.add(mod);
      case ModTypeEnum.save:
        saves.add(mod);
      case ModTypeEnum.savedObject:
        savedObjects.add(mod);
    }
  }

  // A partial scan cannot establish that an absent entry was removed.
  if (skipped.isEmpty &&
      warnings.isEmpty &&
      await Directory(workshopDir).exists()) {
    await storage
        .pruneOrphanedModData(loaded.map((entry) => entry.entryKey).toSet());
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
  Set<String> withPreview,
) async {
  List<InitialMod> allMods = [];
  int allPathsLength = 0;

  for (final paths in allPaths) {
    allPathsLength += paths.$2.length;
  }

  if (allPathsLength == 0) {
    return [];
  }

  final numberOfIsolates = _workers;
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
        withPreview: {
          for (final path in chunk)
            if (withPreview.contains(path)) path,
        },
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

final _workers = max(Platform.numberOfProcessors, 2);

// On its own, so that the closure carries nothing but [mods] along.
Future<ExtractedUrls> _extractUrls(List<InitialMod> mods) =>
    Isolate.run(() => extractUrlsInIsolate(mods));
