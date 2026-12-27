import 'package:tts_mod_vault/src/backups/backup_state.dart'
    show BackupOutcome, BackupResult;

import 'dart:io' show File;
import 'dart:isolate' show Isolate;

import 'package:hooks_riverpod/hooks_riverpod.dart' show AsyncValueExtensions, Notifier;
import 'package:tts_mod_vault/src/assets/deletion/asset_deletion.dart';
import 'package:tts_mod_vault/src/assets/asset.dart';
import 'package:tts_mod_vault/src/assets/asset_urls.dart' show EntryUrls;
import 'package:tts_mod_vault/src/assets/deletion/delete_assets_state.dart'
    show DeleteAssetsState, DeleteAssetsStatusEnum, ScanResult;
import 'package:tts_mod_vault/src/library/mod.dart'
    show Mod, ModTypeEnum;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show existingAssetListsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show hiddenEntriesProvider, libraryUrlsProvider, modsProvider;
import 'package:tts_mod_vault/src/library/hidden_entries.dart'
    show HiddenScan;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/assets/asset_name.dart';
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show BulkActionsStatusEnum, PostBackupDeletionEnum;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class DeleteAssetsNotifier extends Notifier<DeleteAssetsState> {
  DeleteAssetsNotifier();

  /// Files that could not be deleted, and entries without a safe answer, since
  /// the app started. A bulk action compares it with the number before.
  int get problems => _problems;
  var _problems = 0;

  /// Entries that the library doesn't show, from the last check.
  HiddenScan _hidden = const HiddenScan();

  /// Names for entry keys that the library doesn't have.
  Map<String, String> get hiddenNames => _hidden.names;

  void resetState() {
    state = const DeleteAssetsState();
  }

  @override
  DeleteAssetsState build() {
    return const DeleteAssetsState();
  }

  Future<void> scanModAssets(Mod selectedMod) async {
    state = state.copyWith(
      status: DeleteAssetsStatusEnum.scanning,
    );
    final log = ref.read(logProvider.notifier);

    try {
      // Get all existing assets from the selected mod
      final existingModAssets =
          selectedMod.getAllAssets().where((a) => a.fileExists);

      if (existingModAssets.isEmpty) {
        log.info(appText.noAssetFilesToDelete(selectedMod.saveName),
            mod: selectedMod);
        state = state.copyWith(status: DeleteAssetsStatusEnum.completed);
        return;
      }

      final result = await _plan(selectedMod, existingModAssets.toList());
      if (result == null) {
        _logUnknownOwners(selectedMod);
        state = state.copyWith(
          status: DeleteAssetsStatusEnum.error,
        );
        return;
      }

      if (result.filesToDelete.isEmpty && result.sharedFilesToDelete.isEmpty) {
        log.info(appText.noAssetFilesToDelete(selectedMod.saveName),
            mod: selectedMod);
        state = state.copyWith(status: DeleteAssetsStatusEnum.completed);
        return;
      }

      state = state.copyWith(
        status: DeleteAssetsStatusEnum.awaitingConfirmation,
        filesToDelete: result.filesToDelete,
        sharedFilesToDelete: result.sharedFilesToDelete,
        sharedAssetInfo: result.sharedAssetInfo,
      );
    } catch (e) {
      log.error(
          appText.assetFilesNotDeleted(selectedMod.saveName, failureReason(e)),
          mod: selectedMod);
      state = state.copyWith(
        status: DeleteAssetsStatusEnum.error,
      );
    }
  }

  void _logUnknownOwners(Mod mod) {
    _problems++;
    ref.read(logProvider.notifier).warning(
      appText.assetsNotDeletedUnknownUse(mod.saveName),
      details: {
        appText.detailReason: _ownershipWarning,
        if (_hidden.unreadable.isNotEmpty)
          appText.detailSkipped: [
            for (final MapEntry(key: path, value: reason)
                in _hidden.unreadable.entries)
              '$path ($reason)',
          ].join('\n'),
      },
      mod: mod,
    );
  }

  void _logDeleted(Mod mod, int deleted, int failed) {
    final log = ref.read(logProvider.notifier);
    final result =
        appText.assetFilesDeleted(mod.saveName, appText.fileCount(deleted));
    if (failed == 0) {
      log.success(result, mod: mod);
    } else {
      log.warning(appText.resultWithFailed(result, failed), mod: mod);
    }
  }

  static String get _ownershipWarning => appText.deletionSkippedUnknownUse;

  Future<ScanResult?> _plan(Mod selected, List<Asset> candidates) async {
    if (ref.read(modsProvider).asData?.value.scanIncomplete != false) {
      return null;
    }
    _hidden = await ref.read(hiddenEntriesProvider).scan();
    if (_hidden.unreadable.isNotEmpty) return null;
    final mods = ref.read(modsProvider.notifier).getAllMods();
    final kinds = {for (final mod in mods) mod.entryKey: mod.modType};
    if (kinds.length != mods.length ||
        !mods.any((mod) => mod.jsonFilePath == selected.jsonFilePath)) {
      return null;
    }
    final urls = {
      for (final MapEntry(:key, value: urls)
          in ref.read(libraryUrlsProvider).all.entries)
        if (kinds.containsKey(key)) key: urls,
    };
    // Also while the Vault changes the URLs of an entry.
    if (kinds.keys.any((name) => urls[name] == null)) {
      return null;
    }
    _hidden.urls.forEach((key, found) => urls[key] = _both(urls[key], found));
    final name = selected.entryKey;
    return _planInWorker(
        name, candidates, urls, {..._hidden.kinds, ...kinds});
  }

  Future<List<String>> executeDelete(Mod mod,
      {bool includeShared = false}) async {
    if (state.status != DeleteAssetsStatusEnum.awaitingConfirmation) {
      return [];
    }

    state = state.copyWith(
      status: DeleteAssetsStatusEnum.deleting,
    );
    ref
        .read(logProvider.notifier)
        .info(appText.deletingAssetFiles(mod.saveName), mod: mod);

    try {
      final filesToDelete = includeShared
          ? [...state.filesToDelete, ...state.sharedFilesToDelete]
          : state.filesToDelete;
      final (:deleted, :failed) = await _delete(filesToDelete, mod);
      _logDeleted(mod, deleted.length, failed);

      state = state.copyWith(
        status: DeleteAssetsStatusEnum.completed,
      );

      return deleted;
    } catch (e) {
      ref.read(logProvider.notifier).error(
          appText.assetFilesNotDeleted(mod.saveName, failureReason(e)),
          mod: mod);
      state = state.copyWith(
        status: DeleteAssetsStatusEnum.error,
      );
      return [];
    }
  }

  Future<({List<String> deleted, int failed})> _delete(
      List<Asset> assets, Mod mod,
      {Set<String>? archivedPaths}) async {
    final directories = ref.read(directoriesProvider.notifier);
    final types = assets.map((asset) => asset.type).toSet();
    final roots = {
      for (final type in types) type: directories.getDirectoryByType(type)
    };
    final (deleted, failures) = await _deleteInWorker(
        assets, roots, archivedPaths);
    _problems += failures.length;
    for (final MapEntry(key: path, value: reason) in failures.entries) {
      ref.read(logProvider.notifier).error(
        appText.fileNotDeleted(mod.saveName, p.basename(path), reason),
        details: {appText.detailFile: path},
        mod: mod,
      );
    }
    await _listAgain(types);
    return (deleted: deleted, failed: failures.length);
  }

  /// Doesn't throw, because the files are gone all the same and the caller has to
  /// know them.
  Future<void> _listAgain(Set<AssetTypeEnum> types) async {
    try {
      for (final type in types) {
        await ref
            .read(existingAssetListsProvider.notifier)
            .setExistingAssetsListByType(type);
      }
    } catch (error) {
      _problems++;
      ref.read(logProvider.notifier).error(
          appText.assetListMayBeOld(failureReason(error)));
    }
  }

  /// Whether [getModsSharingAsset], which has to come first, knows the assets of
  /// all entries. If not, a file that no entry shares may still be in use.
  bool get canCheckSharing {
    if (ref.read(modsProvider).asData?.value.scanIncomplete != false) {
      return false;
    }
    if (_hidden.unreadable.isNotEmpty) return false;
    final urls = ref.read(libraryUrlsProvider);
    return ref
        .read(modsProvider.notifier)
        .getAllMods()
        .every((mod) => urls[mod.entryKey] != null);
  }

  /// Returns a map of mod type to list of display names that share this asset.
  /// The currentEntryKey is excluded from the result.
  Future<Map<ModTypeEnum, List<String>>> getModsSharingAsset(
      String assetUrl, String currentEntryKey) async {
    _hidden = await ref.read(hiddenEntriesProvider).scan();
    final allMods = ref.read(modsProvider.notifier).getAllMods();
    final allModUrls = ref.read(libraryUrlsProvider).all;
    _hidden.urls.forEach(
        (key, found) => allModUrls[key] = _both(allModUrls[key], found));

    final modNameMap = {
      ..._hidden.names,
      for (final mod in allMods)
        mod.entryKey: mod.saveName.isEmpty ? mod.jsonFileName : mod.saveName
    };
    final modTypeMap = {
      ..._hidden.kinds,
      for (final mod in allMods) mod.entryKey: mod.modType
    };

    return await Isolate.run(() => getModsSharingAssetStatic(
          assetUrl: assetUrl,
          currentEntryKey: currentEntryKey,
          allModUrls:
              allModUrls.map((key, urls) => MapEntry(key, urls.toMap())),
          modNameMap: modNameMap,
          modTypeMap: modTypeMap,
        ));
  }

  static Map<ModTypeEnum, List<String>> getModsSharingAssetStatic({
    required String assetUrl,
    required String currentEntryKey,
    required Map<String, Map<String, String>?> allModUrls,
    required Map<String, String> modNameMap,
    required Map<String, ModTypeEnum> modTypeMap,
  }) {
    final key = assetUrlKey(assetUrl);
    final sharingMods = <ModTypeEnum, List<String>>{};

    for (final modEntry in allModUrls.entries) {
      final ownerKey = modEntry.key;
      if (ownerKey == currentEntryKey) continue;

      final urls = modEntry.value;
      if (urls == null) continue;

      for (final url in urls.keys) {
        if (assetUrlKey(url) == key) {
          final type = modTypeMap[ownerKey] ?? ModTypeEnum.mod;
          final name = modNameMap[ownerKey] ?? ownerKey;
          sharingMods.putIfAbsent(type, () => []).add(name);
          break;
        }
      }
    }

    return sharingMods;
  }

  /// Deletes a single asset file by its file path.
  /// Returns true if deleted successfully.
  Future<bool> deleteSingleAsset(
      String? filePath, AssetTypeEnum type, Mod mod) async {
    final log = ref.read(logProvider.notifier);
    void logFailure(String reason) => log.error(
      appText.fileNotDeleted(
        mod.saveName,
        filePath == null ? appText.fileWord : p.basename(filePath),
        reason,
      ),
      details: {appText.detailFile: ?filePath},
      mod: mod,
    );
    if (filePath == null || filePath.isEmpty) {
      logFailure(appText.itsPlaceIsNotKnown);
      return false;
    }

    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
        log.success(appText.fileDeletedFor(mod.saveName, p.basename(filePath)),
            details: {appText.detailFile: filePath}, mod: mod);
        // Refresh the asset list for this type
        await _listAgain({type});
        return true;
      }
      logFailure(appText.itNoLongerExists);
    } catch (e) {
      logFailure(failureReason(e));
    }
    return false;
  }

  /// Leaves files that entries in [neededLater] use, because a bulk action still
  /// has to back those up, or couldn't.
  Future<List<String>> deleteModAssetsAfterBackup(
    Mod mod,
    PostBackupDeletionEnum deletionOption, {
    required BackupOutcome backup,
    Set<String> neededLater = const {},
  }) async {
    switch (backup.result) {
      case BackupResult.failed:
      case BackupResult.cancelled:
        return [];
      case BackupResult.skipped:
        // Bulk skip deliberately applies the user's existing deletion policy.
        return deleteModAssets(mod, deletionOption, neededLater: neededLater);
      case BackupResult.created:
        if (backup.archivedPaths.isEmpty) return [];
        return deleteModAssets(mod, deletionOption,
            archivedPaths: backup.archivedPaths, neededLater: neededLater);
    }
  }

  Future<List<String>> deleteModAssets(
    Mod mod,
    PostBackupDeletionEnum deletionOption, {
    Set<String>? archivedPaths,
    Set<String> neededLater = const {},
  }) async {
    if (deletionOption == PostBackupDeletionEnum.none) {
      return [];
    }

    // Get existing assets that can be deleted
    final existingModAssets = mod.getAllAssets().where((a) => a.fileExists);
    if (existingModAssets.isEmpty) {
      return [];
    }

    state = state.copyWith(status: DeleteAssetsStatusEnum.scanning);

    try {
      final scanResult = await _plan(mod, existingModAssets.toList());
      if (scanResult == null) {
        _logUnknownOwners(mod);
        return [];
      }

      // Determine which files to delete based on deletion option
      final List<Asset> filesToDelete;
      if (deletionOption == PostBackupDeletionEnum.deleteAllAssets) {
        filesToDelete = [
          ...scanResult.filesToDelete,
          for (final asset in scanResult.sharedFilesToDelete)
            if (!scanResult.sharedAssetInfo.sharedAssetDetails[asset.url]!
                .any(neededLater.contains))
              asset,
        ];
      } else {
        // deleteNonSharedAssets
        filesToDelete = scanResult.filesToDelete;
      }

      if (filesToDelete.isEmpty) {
        return [];
      }

      final result =
          await _delete(filesToDelete, mod, archivedPaths: archivedPaths);
      // A bulk action adds them up in its last line.
      if (ref.read(bulkActionsProvider).status == BulkActionsStatusEnum.idle) {
        _logDeleted(mod, result.deleted.length, result.failed);
      }
      return result.deleted;
    } finally {
      state = state.copyWith(status: DeleteAssetsStatusEnum.idle);
    }
  }
}

/// An entry whose file changed counts with the files that it used before, too.
/// At worst, one of them stays.
EntryUrls _both(EntryUrls? loaded, EntryUrls found) => loaded == null
    ? found
    : EntryUrls.of('', {...found.toMap(), ...loaded.toMap()});

// These are on their own, so that the closures don't carry the entry along. That
// can hold the files of the whole library.
Future<ScanResult> _planInWorker(
  String name,
  List<Asset> candidates,
  Map<String, EntryUrls> urls,
  Map<String, ModTypeEnum> kinds,
) =>
    Isolate.run(() => planAssetDeletion(
          name,
          candidates,
          urls.map((key, urls) => MapEntry(key, urls.toMap())),
          kinds,
        ));

Future<(List<String>, Map<String, String>)> _deleteInWorker(
  List<Asset> assets,
  Map<AssetTypeEnum, String> roots,
  Set<String>? archivedPaths,
) =>
    Isolate.run(() async {
      final failures = <String, String>{};
      final deleted = await deletePlannedAssets(
        assets,
        roots,
        archivedPaths: archivedPaths,
        failures: failures,
      );
      return (deleted, failures);
    });
