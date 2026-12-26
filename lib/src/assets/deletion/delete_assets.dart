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
    show libraryUrlsProvider, modsProvider;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/shared/formatting.dart' show countOf;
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

class DeleteAssetsNotifier extends Notifier<DeleteAssetsState> {
  DeleteAssetsNotifier();

  /// Files that could not be deleted, and entries without a safe answer, since
  /// the app started. A bulk action compares it with the number before.
  int get problems => _problems;
  var _problems = 0;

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
      statusMessage: 'Scanning for assets that can be safely deleted...',
    );
    final log = ref.read(logProvider.notifier);

    try {
      // Get all existing assets from the selected mod
      final existingModAssets =
          selectedMod.getAllAssets().where((a) => a.fileExists);

      if (existingModAssets.isEmpty) {
        log.info('No asset files to delete: ${selectedMod.saveName}',
            mod: selectedMod);
        state = state.copyWith(status: DeleteAssetsStatusEnum.completed);
        return;
      }

      final result = await _plan(selectedMod, existingModAssets.toList());
      if (result == null) {
        _logUnknownOwners(selectedMod);
        state = state.copyWith(
          status: DeleteAssetsStatusEnum.error,
          errorMessage: _ownershipWarning,
        );
        return;
      }

      if (result.filesToDelete.isEmpty && result.sharedFilesToDelete.isEmpty) {
        log.info('No asset files to delete: ${selectedMod.saveName}',
            mod: selectedMod);
        state = state.copyWith(status: DeleteAssetsStatusEnum.completed);
        return;
      }

      if (result.filesToDelete.isEmpty) {
        state = state.copyWith(
          status: DeleteAssetsStatusEnum.awaitingConfirmation,
          filesToDelete: result.filesToDelete,
          sharedFilesToDelete: result.sharedFilesToDelete,
          totalFiles: 0,
          sharedAssetInfo: result.sharedAssetInfo,
          statusMessage:
              'All ${result.sharedFilesToDelete.length} asset(s) are shared with other mods',
        );
        return;
      }

      state = state.copyWith(
        status: DeleteAssetsStatusEnum.awaitingConfirmation,
        filesToDelete: result.filesToDelete,
        sharedFilesToDelete: result.sharedFilesToDelete,
        totalFiles: result.filesToDelete.length,
        sharedAssetInfo: result.sharedAssetInfo,
        statusMessage:
            'Found ${result.filesToDelete.length} asset(s) that can be safely deleted',
      );
    } catch (e) {
      log.error(
          'Asset files not deleted: ${selectedMod.saveName}, ${failureReason(e)}',
          mod: selectedMod);
      state = state.copyWith(
        status: DeleteAssetsStatusEnum.error,
        errorMessage: 'Error scanning assets: $e',
      );
    }
  }

  void _logUnknownOwners(Mod mod) {
    _problems++;
    ref.read(logProvider.notifier).warning(
      'Asset files not deleted: ${mod.saveName}, it is not known which other '
      'mods use them',
      details: {'Reason': _ownershipWarning},
      mod: mod,
    );
  }

  void _logDeleted(Mod mod, int deleted, int failed) {
    final log = ref.read(logProvider.notifier);
    final result =
        'Asset files deleted: ${mod.saveName}, ${countOf(deleted, 'file')}';
    if (failed == 0) {
      log.success(result, mod: mod);
    } else {
      log.warning('$result, $failed failed', mod: mod);
    }
  }

  static const _ownershipWarning =
      'Deletion skipped. Duplicate library entries or missing references prevent '
      'checking which mods share these assets.';

  Future<ScanResult?> _plan(Mod selected, List<Asset> candidates) async {
    if (ref.read(modsProvider).asData?.value.scanIncomplete != false) {
      return null;
    }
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
    if (kinds.keys.any((name) => urls[name] == null)) {
      return null;
    }
    final name = selected.entryKey;
    return _planInWorker(name, candidates, urls, kinds);
  }

  Future<List<String>> executeDelete(Mod mod,
      {bool includeShared = false}) async {
    if (state.status != DeleteAssetsStatusEnum.awaitingConfirmation) {
      return [];
    }

    state = state.copyWith(
      status: DeleteAssetsStatusEnum.deleting,
      currentFile: 0,
      statusMessage: 'Deleting assets...',
    );
    ref
        .read(logProvider.notifier)
        .info('Deleting asset files: ${mod.saveName}', mod: mod);

    try {
      final filesToDelete = includeShared
          ? [...state.filesToDelete, ...state.sharedFilesToDelete]
          : state.filesToDelete;
      final (:deleted, :failed) = await _delete(filesToDelete, mod);
      _logDeleted(mod, deleted.length, failed);

      state = state.copyWith(
        status: DeleteAssetsStatusEnum.completed,
        currentFile: deleted.length,
        statusMessage: 'Successfully deleted ${deleted.length} asset(s)',
      );

      return deleted;
    } catch (e) {
      ref.read(logProvider.notifier).error(
          'Asset files not deleted: ${mod.saveName}, ${failureReason(e)}',
          mod: mod);
      state = state.copyWith(
        status: DeleteAssetsStatusEnum.error,
        errorMessage: 'Error deleting assets: $e',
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
        '${mod.saveName}: ${p.basename(path)} not deleted, $reason',
        details: {'File': path},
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
          'The list of asset files may be old, refresh the library: '
          '${failureReason(error)}');
    }
  }

  /// Whether [getModsSharingAsset] knows the assets of the whole library. If
  /// not, a file that no entry shares may still be in use.
  bool get canCheckSharing {
    if (ref.read(modsProvider).asData?.value.scanIncomplete != false) {
      return false;
    }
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
    final allMods = ref.read(modsProvider.notifier).getAllMods();
    final allModUrls = ref.read(libraryUrlsProvider).all;

    final modNameMap = {
      for (final mod in allMods)
        mod.entryKey: mod.saveName.isEmpty ? mod.jsonFileName : mod.saveName
    };
    final modTypeMap = {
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
          '${mod.saveName}: '
          '${filePath == null ? 'file' : p.basename(filePath)} not deleted, '
          '$reason',
          details: {'File': ?filePath},
          mod: mod,
        );
    if (filePath == null || filePath.isEmpty) {
      logFailure('its place is not known');
      return false;
    }

    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
        log.success('${mod.saveName}: ${p.basename(filePath)} deleted',
            details: {'File': filePath}, mod: mod);
        // Refresh the asset list for this type
        await _listAgain({type});
        return true;
      }
      logFailure('it no longer exists');
    } catch (e) {
      logFailure(failureReason(e));
    }
    return false;
  }

  Future<List<String>> deleteModAssetsAfterBackup(
    Mod mod,
    PostBackupDeletionEnum deletionOption, {
    required BackupOutcome backup,
  }) async {
    switch (backup.result) {
      case BackupResult.failed:
      case BackupResult.cancelled:
        return [];
      case BackupResult.skipped:
        // Bulk skip deliberately applies the user's existing deletion policy.
        return deleteModAssets(mod, deletionOption);
      case BackupResult.created:
        if (backup.archivedPaths.isEmpty) return [];
        return deleteModAssets(mod, deletionOption,
            archivedPaths: backup.archivedPaths);
    }
  }

  Future<List<String>> deleteModAssets(
    Mod mod,
    PostBackupDeletionEnum deletionOption, {
    Set<String>? archivedPaths,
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
          ...scanResult.sharedFilesToDelete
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
