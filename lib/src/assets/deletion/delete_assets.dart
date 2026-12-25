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
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/assets/asset_name.dart';
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show PostBackupDeletionEnum;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;

class DeleteAssetsNotifier extends Notifier<DeleteAssetsState> {
  DeleteAssetsNotifier();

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

    try {
      // Get all existing assets from the selected mod
      final existingModAssets =
          selectedMod.getAllAssets().where((a) => a.fileExists);

      if (existingModAssets.isEmpty) {
        state = state.copyWith(
          status: DeleteAssetsStatusEnum.completed,
          statusMessage: 'No asset files found for ${selectedMod.saveName}',
        );
        return;
      }

      final result = await _plan(selectedMod, existingModAssets.toList());
      if (result == null) {
        state = state.copyWith(
          status: DeleteAssetsStatusEnum.error,
          errorMessage: _ownershipWarning,
        );
        return;
      }

      if (result.filesToDelete.isEmpty && result.sharedFilesToDelete.isEmpty) {
        state = state.copyWith(
          status: DeleteAssetsStatusEnum.completed,
          statusMessage: 'No asset files found for ${selectedMod.saveName}',
        );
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
      state = state.copyWith(
        status: DeleteAssetsStatusEnum.error,
        errorMessage: 'Error scanning assets: $e',
      );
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

  Future<List<String>> executeDelete({bool includeShared = false}) async {
    if (state.status != DeleteAssetsStatusEnum.awaitingConfirmation) {
      return [];
    }

    state = state.copyWith(
      status: DeleteAssetsStatusEnum.deleting,
      currentFile: 0,
      statusMessage: 'Deleting assets...',
    );

    try {
      final filesToDelete = includeShared
          ? [...state.filesToDelete, ...state.sharedFilesToDelete]
          : state.filesToDelete;
      final deleted = await _delete(filesToDelete);

      state = state.copyWith(
        status: DeleteAssetsStatusEnum.completed,
        currentFile: deleted.length,
        statusMessage: 'Successfully deleted ${deleted.length} asset(s)',
      );

      return deleted;
    } catch (e) {
      state = state.copyWith(
        status: DeleteAssetsStatusEnum.error,
        errorMessage: 'Error deleting assets: $e',
      );
      return [];
    }
  }

  Future<List<String>> _delete(List<Asset> assets,
      {Set<String>? archivedPaths}) async {
    final directories = ref.read(directoriesProvider.notifier);
    final types = assets.map((asset) => asset.type).toSet();
    final roots = {
      for (final type in types) type: directories.getDirectoryByType(type)
    };
    final deleted = await Isolate.run(() => deletePlannedAssets(
          assets,
          roots,
          archivedPaths: archivedPaths,
        ));
    for (final type in types) {
      await ref
          .read(existingAssetListsProvider.notifier)
          .setExistingAssetsListByType(type);
    }
    return deleted;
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
  Future<bool> deleteSingleAsset(String? filePath, AssetTypeEnum type) async {
    if (filePath == null || filePath.isEmpty) return false;

    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
        // Refresh the asset list for this type
        await ref
            .read(existingAssetListsProvider.notifier)
            .setExistingAssetsListByType(type);
        return true;
      }
    } catch (e) {
      return false;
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
        ref.read(logProvider.notifier).addWarning(_ownershipWarning);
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

      return await _delete(filesToDelete, archivedPaths: archivedPaths);
    } finally {
      state = state.copyWith(status: DeleteAssetsStatusEnum.idle);
    }
  }
}

// On its own, so that the closure doesn't carry the selected entry along. That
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
