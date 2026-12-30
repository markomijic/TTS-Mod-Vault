import 'dart:async' show unawaited;
import 'dart:io';
import 'dart:isolate';
import 'dart:math' show max;
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:tts_mod_vault/src/assets/asset_index.dart' show AssetFoldersScan;
import 'package:tts_mod_vault/src/assets/asset_lists.dart' show AssetLists;
import 'package:tts_mod_vault/src/assets/asset_urls.dart' show EntryUrls;
import 'package:tts_mod_vault/src/settings/directories/directories_state.dart';
import 'package:tts_mod_vault/src/settings/settings_state.dart';
import 'package:tts_mod_vault/src/storage/storage.dart';
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart';
import 'package:tts_mod_vault/src/library/library_state.dart';
import 'package:tts_mod_vault/src/library/library_urls.dart';
import 'package:tts_mod_vault/src/library/loading/url_cache.dart';
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

/// Builds one library snapshot. File-level omissions are recoverable.
/// Storage and worker failures propagate to the caller with the original stack.
Future<ModsState> loadLibrary({
  required DirectoriesState directories,
  required SettingsState settings,
  required AssetFoldersScan assetFolders,
  required Storage storage,
  required LibraryUrls urls,
  required UrlCache urlCache,
  required Mod Function(Mod) attachBackup,
  required void Function(String) reportProgress,
  required List<String> initialWarnings,
}) async {
  final started = urls.time;
  for (final root in [directories.modsDir, directories.savesDir]) {
    if (root.isEmpty || !await Directory(root).exists()) {
      throw FileSystemException(appText.libraryFolderUnavailable, root);
    }
  }
  reportProgress(appText.listingItemsToLoad);
  final workshopDir = directories.workshopDir;
  final savesDir = directories.savesDir;
  final savedObjectsDir = directories.savedObjectsDir;
  final ignoredSubfolders = settings.ignoredSubfolders;

  final showSavedObjects = settings.showSavedObjects;
  final jsonPathsFutures = [
    _listDefinitions(workshopDir, ignoredSubfolders,
        optional: true, recover: true),
    _listDefinitions(savesDir, ["Saved Objects", ...ignoredSubfolders],
        recover: true),
    if (showSavedObjects)
      _listDefinitions(savedObjectsDir, ignoredSubfolders,
          optional: true, recover: true),
  ];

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
      if (entry.sizeBytes == 0)
        entry.jsonFilePath: appText.emptyEntryDefinition,
    for (final paths in jsonPaths)
      for (final path in paths)
        if (!headers.contains(path)) path: appText.couldNotReadEntryMetadata,
  };
  final audioPreferences = storage.getAllModAudioPreferences();

  reportProgress(
    showSavedObjects
        ? appText.loadingAllCounts(
            jsonPaths[0].length,
            jsonPaths[1].length,
            jsonPaths[2].length,
          )
        : appText.loadingModsAndSaves(jsonPaths[0].length, jsonPaths[1].length),
  );

  final readable = [
    for (final entry in initialMods)
      if (entry.sizeBytes > 0) entry,
  ];
  // The header of each was read, so a definition that can't be opened isn't here.
  final entryUrls = await urlCache.unchanged(readable);
  // Where the counts for an entry are
  final positions = <String, int>{};
  var added = 0;
  void lookUpAssets(Map<String, EntryUrls> urls) {
    for (final key in urls.keys) {
      positions[key] = added++;
    }
    assetFolders.add(urls.values.toList());
  }

  if (entryUrls.isNotEmpty) lookUpAssets(entryUrls);
  final unknown = [
    for (final entry in readable)
      if (!entryUrls.containsKey(entry.entryKey)) entry,
  ];
  // In more parts than workers, so that the workers for the asset folders get
  // the first ones early.
  final parts = splitBySize(unknown, _workers * 4).iterator;
  Future<void> extract() async {
    while (parts.moveNext()) {
      final result = await _extractUrls(parts.current);
      skipped.addAll(result.skippedPaths);
      entryUrls.addAll(result.urls);
      lookUpAssets(result.urls);
      // The library doesn't wait for this.
      unawaited(urlCache.store(result.urls));
    }
  }

  await Future.wait([for (var i = 0; i < _workers; i++) extract()]);

  reportProgress(appText.loadingExistingAssetFiles);
  bool ignoreAudio(InitialMod entry) =>
      switch (audioPreferences[entry.entryKey]) {
        AudioAssetVisibility.alwaysShow => false,
        AudioAssetVisibility.alwaysHide => true,
        _ => settings.ignoreAudioAssets,
      };
  final loaded = [
    for (final entry in initialMods)
      if (entryUrls.containsKey(entry.entryKey)) entry,
  ];
  final assets = await assetFolders.finish();
  warnings.addAll(assets.failures.map(appText.assetFolderUnreadable));

  final allInvalidUrlResults = storage.getAllModInvalidUrlResults();
  final mods = <Mod>[];
  final saves = <Mod>[];
  final savedObjects = <Mod>[];

  for (final entry in loaded) {
    final summary = assets.of(positions[entry.entryKey]!,
        ignoreAudio: ignoreAudio(entry));
    final invalid = allInvalidUrlResults[entry.entryKey];
    final mod = attachBackup(Mod.fromInitial(
      entry,
      assetLists: AssetLists.onDemand(
        entryUrls[entry.entryKey]!,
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
      invalidUrls: invalid?.lastModifiedTimestamp ==
                  entry.lastModifiedTimestamp &&
              (invalid?.revision ?? entry.revision) == entry.revision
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
    final keys = loaded.map((entry) => entry.entryKey).toSet();
    await storage.pruneOrphanedModData(keys);
    unawaited(urlCache.keepOnly(keys));
  }
  urls.replaceAll(entryUrls, since: started);
  return ModsState(
      mods: mods,
      saves: saves,
      savedObjects: savedObjects,
      scanIncomplete:
          skipped.isNotEmpty ||
              assets.failures.isNotEmpty ||
              scans.any((scan) => scan.warnings.isNotEmpty),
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

// These are on their own, so that the closures carry nothing but the arguments
// along. The rest of a load can't be sent to a worker.
Future<JsonScan> _listDefinitions(
  String folder,
  List<String> ignoredSubfolders, {
  bool optional = false,
  bool recover = false,
}) =>
    Isolate.run(() => getJsonFilesInDirectory(
          directoryPath: folder,
          recover: recover,
          optional: optional,
          ignoredSubfolders: ignoredSubfolders,
        ));

Future<ExtractedUrls> _extractUrls(List<InitialMod> mods) =>
    Isolate.run(() => extractUrlsInIsolate(mods));
