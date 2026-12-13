import 'package:tts_mod_vault/src/downloads/download.dart'
    show DownloadStatus;
import 'package:flutter/foundation.dart' show compute, debugPrint;
import 'package:hooks_riverpod/hooks_riverpod.dart' show Ref;
import 'package:hooks_riverpod/legacy.dart' show StateNotifier;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/backups/backup_state.dart'
    show BackupOutcome, BackupStatusEnum;
import 'package:tts_mod_vault/src/backups/backup_status.dart'
    show ExistingBackupStatusEnum;
import 'package:tts_mod_vault/src/backups/restore/import_backup.dart'
    show JsonConflictChoice, JsonImportConflict;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show
        BulkResult,
        BulkActionsState,
        BulkActionsStatusEnum,
        BulkBackupBehaviorEnum,
        PostBackupDeletionEnum;
import 'package:tts_mod_vault/src/bulk_actions/results/mod_update_result.dart'
    show ModUpdateResult;
import 'package:tts_mod_vault/src/bulk_actions/results/mod_url_check_result.dart'
    show ModUrlCheckResult;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;
import 'package:tts_mod_vault/src/downloads/validation/download_validation_result.dart'
    show DownloadValidationResult;
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart'
    show
        updateUrlPrefixesFilesIsolate,
        UpdateUrlPrefixesParams,
        extractUrlsFromJsonString;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show deleteAssetsProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupProvider, importBackupProvider;
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider, selectedModTypeProvider;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

class BulkActionsNotifier extends StateNotifier<BulkActionsState> {
  final Ref ref;

  BulkActionsNotifier(this.ref) : super(const BulkActionsState());

  void _resetState() {
    state = BulkActionsState(
      status: BulkActionsStatusEnum.idle,
      cancelledBulkAction: false,
      currentModNumber: 0,
      totalModNumber: 0,
      statusMessage: "",
    );
  }

  // MARK: Download
  Future<List<DownloadValidationResult>> downloadAllMods(List<Mod> mods) async {
    ref
        .read(logProvider.notifier)
        .addInfo('Starting bulk download for ${mods.length} mods');

    state = state.copyWith(
      status: BulkActionsStatusEnum.downloadAll,
      totalModNumber: mods.length,
    );

    final modsNotifier = ref.read(modsProvider.notifier);
    final downloadNotifier = ref.read(downloadProvider.notifier);
    final Set<String> allAffectedFilenames = {};
    final validationResults = <DownloadValidationResult>[];

    for (int i = 0; i < mods.length; i++) {
      final mod = mods[i];

      if (state.cancelledBulkAction) {
        break;
      }

      // Yield to UI thread on every iteration to keep app responsive
      await Future.delayed(Duration.zero);
      if (state.cancelledBulkAction) break;

      debugPrint('Downloading: ${mod.saveName}');

      state = state.copyWith(
        currentModNumber: i + 1,
        statusMessage:
            'Downloading "${mod.saveName}" (${i + 1}/${state.totalModNumber})',
      );

      modsNotifier.setSelectedMod(mod);
      final downloaded = await downloadNotifier.downloadAllFiles(
        mod,
        deferSharedRefresh: true,
      );
      allAffectedFilenames.addAll(downloaded.filenames);
      if (state.cancelledBulkAction ||
          downloaded.status != DownloadStatus.completed) {
        state = state.copyWith(cancelledBulkAction: true);
        break;
      }
      validationResults.add(downloaded.validation!);
    }

    // Refresh other mods that share any of the downloaded assets
    if (allAffectedFilenames.isNotEmpty) {
      await modsNotifier.refreshModsWithSharedAssets(allAffectedFilenames);
    }

    if (state.cancelledBulkAction) {
      ref.read(logProvider.notifier).addWarning(
            'Bulk download cancelled (${state.currentModNumber}/${mods.length} completed)',
          );
    } else {
      ref
          .read(logProvider.notifier)
          .addSuccess('Bulk download completed: ${mods.length} mods');
    }

    _resetState();
    return validationResults;
  }

  // MARK: Backup
  Future<void> backupAllMods(
    List<Mod> mods,
    BulkBackupBehaviorEnum backupBehavior,
    String selectedBackupFolder,
    PostBackupDeletionEnum postBackupDeletion,
    bool setAsDefaultBackupFolder,
  ) async {
    ref
        .read(logProvider.notifier)
        .addInfo('Starting bulk backup for ${mods.length} mods');

    state = state.copyWith(
      status: BulkActionsStatusEnum.backupAll,
      totalModNumber: mods.length,
      statusMessage:
          "Preparing backups for all ${ref.read(selectedModTypeProvider).label}s",
    );

    if (selectedBackupFolder.isEmpty) {
      _resetState();
      return;
    }

    final modsNotifier = ref.read(modsProvider.notifier);
    final backupNotifier = ref.read(backupProvider.notifier);
    final Set<String> allDeletedFilenames = {};
    var completed = 0;
    var failed = 0;

    for (int i = 0; i < mods.length; i++) {
      Mod currentMod = mods[i];

      if (state.cancelledBulkAction) {
        break;
      }

      // Yield to UI thread on every iteration to keep app responsive
      await Future.delayed(Duration.zero);

      String modBackupFolder = selectedBackupFolder;
      bool performBackup = true;

      if (currentMod.backupStatus != ExistingBackupStatusEnum.noBackup) {
        switch (backupBehavior) {
          case BulkBackupBehaviorEnum.skip:
            performBackup = false;
            break;

          case BulkBackupBehaviorEnum.replace:
            if (currentMod.backup != null) {
              modBackupFolder = p.dirname(currentMod.backup!.filepath);
            }
            break;

          case BulkBackupBehaviorEnum.replaceIfOutOfDate:
            if (currentMod.backupStatus != ExistingBackupStatusEnum.outOfDate) {
              performBackup = false;
              break;
            }
            if (currentMod.backup != null) {
              modBackupFolder = p.dirname(currentMod.backup!.filepath);
            }
            break;
        }
      }

      // Nothing to do for this mod if we're neither backing up nor deleting.
      if (!performBackup && postBackupDeletion == PostBackupDeletionEnum.none) {
        continue;
      }

      debugPrint(
        performBackup
            ? 'Backing up: ${currentMod.saveName}'
            : 'Deleting assets for: ${currentMod.saveName}',
      );

      state = state.copyWith(
        currentModNumber: i + 1,
        statusMessage: performBackup
            ? 'Backing up "${currentMod.saveName}" (${i + 1}/${state.totalModNumber})'
            : 'Deleting assets for "${currentMod.saveName}" (${i + 1}/${state.totalModNumber})',
      );

      modsNotifier.setSelectedMod(currentMod);
      var backup = const BackupOutcome.skipped();
      if (performBackup) {
        backup = await backupNotifier.createBackup(
          currentMod,
          modBackupFolder,
        );
        if (!backup.created) {
          failed++;
          continue;
        }
        completed++;
        currentMod = await modsNotifier.updateModBackup(currentMod);
      }

      // Delete assets after backup if configured
      if (postBackupDeletion != PostBackupDeletionEnum.none) {
        if (state.cancelledBulkAction) {
          break;
        }

        state = state.copyWith(
          statusMessage:
              'Deleting assets for "${currentMod.saveName}" (${i + 1}/${state.totalModNumber})',
        );

        final deletedFilenames = await ref
            .read(deleteAssetsProvider.notifier)
            .deleteModAssetsAfterBackup(
              currentMod,
              postBackupDeletion,
              backup: backup,
            );
        allDeletedFilenames.addAll(deletedFilenames);

        if (deletedFilenames.isNotEmpty) {
          await modsNotifier.updateSelectedMod(currentMod);
        }
      }
    }

    // Refresh other mods that share any of the deleted assets
    if (allDeletedFilenames.isNotEmpty) {
      await modsNotifier.refreshModsWithSharedAssets(allDeletedFilenames);
    }

    if (state.cancelledBulkAction) {
      ref.read(logProvider.notifier).addWarning(
            'Bulk backup cancelled ($completed/${mods.length} completed)',
          );
    } else if (failed > 0) {
      ref.read(logProvider.notifier).addWarning(
            'Bulk backup finished: $completed backed up, $failed failed',
          );
    } else {
      ref.read(logProvider.notifier).addSuccess(
            'Bulk backup completed: $completed mods backed up',
          );
    }

    final wasCancelled = state.cancelledBulkAction;

    _resetState();

    // Save the chosen folder as default and reload only after all backups are
    // done, so the reload doesn't disrupt the in-progress backup.
    if (setAsDefaultBackupFolder && !wasCancelled) {
      await ref
          .read(directoriesProvider.notifier)
          .setAsDefaultBackupDirAndReload(selectedBackupFolder);
    }
  }

  // MARK: DL & Backup
  Future<List<DownloadValidationResult>> downloadAndBackupAllMods(
    List<Mod> mods,
    BulkBackupBehaviorEnum backupBehavior,
    String selectedBackupFolder,
    PostBackupDeletionEnum postBackupDeletion,
    bool setAsDefaultBackupFolder,
  ) async {
    state = state.copyWith(
      status: BulkActionsStatusEnum.downloadAndBackupAll,
      totalModNumber: mods.length,
      statusMessage:
          "Preparing backups for all ${ref.read(selectedModTypeProvider).label}s",
    );

    if (selectedBackupFolder.isEmpty) {
      _resetState();
      return [];
    }

    final modsNotifier = ref.read(modsProvider.notifier);
    final downloadNotifier = ref.read(downloadProvider.notifier);
    final backupNotifier = ref.read(backupProvider.notifier);
    final Set<String> allAffectedFilenames = {};
    final validationResults = <DownloadValidationResult>[];

    for (int i = 0; i < mods.length; i++) {
      Mod currentMod = mods[i];

      if (state.cancelledBulkAction) {
        break;
      }

      // Yield to UI thread on every iteration to keep app responsive
      await Future.delayed(Duration.zero);
      if (state.cancelledBulkAction) break;

      debugPrint('Downloading & backing up: ${currentMod.saveName}');

      state = state.copyWith(
        currentModNumber: i + 1,
        statusMessage:
            'Downloading & backing up "${currentMod.saveName}" (${i + 1}/${state.totalModNumber})',
      );

      modsNotifier.setSelectedMod(currentMod);
      final downloaded = await downloadNotifier.downloadAllFiles(
        currentMod,
        deferSharedRefresh: true,
      );
      allAffectedFilenames.addAll(downloaded.filenames);
      if (state.cancelledBulkAction ||
          downloaded.status != DownloadStatus.completed) {
        state = state.copyWith(cancelledBulkAction: true);
        break;
      }
      validationResults.add(downloaded.validation!);
      currentMod = downloaded.mod!;

      String modBackupFolder = selectedBackupFolder;
      bool performBackup = true;

      if (currentMod.backupStatus != ExistingBackupStatusEnum.noBackup) {
        switch (backupBehavior) {
          case BulkBackupBehaviorEnum.skip:
            performBackup = false;
            break;

          case BulkBackupBehaviorEnum.replace:
            if (currentMod.backup != null) {
              modBackupFolder = p.dirname(currentMod.backup!.filepath);
            }
            break;

          case BulkBackupBehaviorEnum.replaceIfOutOfDate:
            if (currentMod.backupStatus != ExistingBackupStatusEnum.outOfDate) {
              performBackup = false;
              break;
            }
            if (currentMod.backup != null) {
              modBackupFolder = p.dirname(currentMod.backup!.filepath);
            }
            break;
        }
      }

      var backup = const BackupOutcome.skipped();
      if (performBackup) {
        backup = await backupNotifier.createBackup(
          currentMod,
          modBackupFolder,
        );
        if (!backup.created) continue;
        currentMod = await modsNotifier.updateModBackup(currentMod);
      }

      // Delete assets after backup if configured
      if (postBackupDeletion != PostBackupDeletionEnum.none) {
        if (state.cancelledBulkAction) {
          break;
        }

        state = state.copyWith(
          statusMessage:
              'Deleting assets for "${currentMod.saveName}" (${i + 1}/${state.totalModNumber})',
        );

        final deletedFilenames = await ref
            .read(deleteAssetsProvider.notifier)
            .deleteModAssetsAfterBackup(
              currentMod,
              postBackupDeletion,
              backup: backup,
            );
        allAffectedFilenames.addAll(deletedFilenames);

        if (deletedFilenames.isNotEmpty) {
          await modsNotifier.updateSelectedMod(currentMod);
        }
      }
    }

    // Refresh other mods that share any of the affected assets
    if (allAffectedFilenames.isNotEmpty) {
      await modsNotifier.refreshModsWithSharedAssets(allAffectedFilenames);
    }

    final wasCancelled = state.cancelledBulkAction;

    _resetState();

    // Save the chosen folder as default and reload only after all backups are
    // done, so the reload doesn't disrupt the in-progress backup.
    if (setAsDefaultBackupFolder && !wasCancelled) {
      await ref
          .read(directoriesProvider.notifier)
          .setAsDefaultBackupDirAndReload(selectedBackupFolder);
    }
    return validationResults;
  }

  // MARK: Delete Assets
  Future<void> deleteAssetsAllMods(
    List<Mod> mods,
    PostBackupDeletionEnum deletionOption,
  ) async {
    if (mods.isEmpty) return;

    ref
        .read(logProvider.notifier)
        .addInfo('Starting bulk asset deletion for ${mods.length} mods');

    state = state.copyWith(
      status: BulkActionsStatusEnum.deleteAssetsAll,
      totalModNumber: mods.length,
      statusMessage: 'Deleting assets...',
    );

    final modsNotifier = ref.read(modsProvider.notifier);
    final Set<String> allDeletedFilenames = {};

    for (int i = 0; i < mods.length; i++) {
      final currentMod = mods[i];

      if (state.cancelledBulkAction) {
        break;
      }

      // Yield to UI thread on every iteration to keep app responsive
      await Future.delayed(Duration.zero);

      debugPrint('Deleting assets for: ${currentMod.saveName}');

      state = state.copyWith(
        currentModNumber: i + 1,
        statusMessage:
            'Deleting assets for "${currentMod.saveName}" (${i + 1}/${state.totalModNumber})',
      );

      modsNotifier.setSelectedMod(currentMod);

      final deletedFilenames = await ref
          .read(deleteAssetsProvider.notifier)
          .deleteModAssets(currentMod, deletionOption);
      allDeletedFilenames.addAll(deletedFilenames);

      if (deletedFilenames.isNotEmpty) {
        await modsNotifier.updateSelectedMod(currentMod);
      }
    }

    // Refresh other mods that share any of the deleted assets
    if (allDeletedFilenames.isNotEmpty) {
      await modsNotifier.refreshModsWithSharedAssets(allDeletedFilenames);
    }

    if (state.cancelledBulkAction) {
      ref.read(logProvider.notifier).addWarning(
            'Bulk asset deletion cancelled (${state.currentModNumber}/${mods.length} completed)',
          );
    } else {
      ref.read(logProvider.notifier).addSuccess(
            'Bulk asset deletion completed: ${mods.length} mods processed',
          );
    }

    _resetState();
  }

  // MARK: Check URLs
  Future<BulkResult<ModUrlCheckResult>> checkUrlsAllMods(List<Mod> mods) async {
    if (mods.isEmpty) {
      return (results: const <ModUrlCheckResult>[], wasCancelled: false);
    }
    try {
      ref
          .read(logProvider.notifier)
          .addInfo('Starting bulk URL check for ${mods.length} mods');

      state = state.copyWith(
        status: BulkActionsStatusEnum.checkUrlsAll,
        totalModNumber: mods.length,
        statusMessage: 'Checking URLs...',
      );

      final modsNotifier = ref.read(modsProvider.notifier);
      final downloadNotifier = ref.read(downloadProvider.notifier);
      final results = <ModUrlCheckResult>[];

      for (int i = 0; i < mods.length; i++) {
        final mod = mods[i];

        if (state.cancelledBulkAction) {
          break;
        }

        // Yield to UI thread on every iteration to keep app responsive
        await Future.delayed(Duration.zero);

        if (state.cancelledBulkAction) break;
        debugPrint('Checking URLs: ${mod.saveName}');

        state = state.copyWith(
          currentModNumber: i + 1,
          statusMessage:
              'Checking URLs for "${mod.saveName}" (${i + 1}/${state.totalModNumber})',
        );

        modsNotifier.setSelectedMod(mod);

        final r = await downloadNotifier.checkModUrlsLive(
          mod,
          forceDomainRefresh: false,
        );

        results.add(
          ModUrlCheckResult(
            modName: mod.saveName,
            invalidUrls: r.cancelled ? const [] : r.invalidUrls,
            unreachableDomains: r.cancelled ? const [] : r.unreachableDomains,
            cancelled: r.cancelled,
          ),
        );
        if (r.cancelled) break;
      }

      final wasCancelled =
          state.cancelledBulkAction || results.any((r) => r.cancelled);

      if (wasCancelled) {
        ref.read(logProvider.notifier).addWarning(
              'Bulk URL check cancelled (${results.where((r) => !r.cancelled).length}/${mods.length} completed)',
            );
      } else {
        ref.read(logProvider.notifier).addSuccess(
            'Bulk URL check completed: ${mods.length} mods checked');
      }

      return (results: results, wasCancelled: wasCancelled);
    } finally {
      _resetState();
    }
  }

  // MARK: Update URLs
  Future<void> updateUrlPrefixesAllMods(
    List<Mod> mods,
    List<String> oldPrefixes,
    String newPrefix,
    bool renameFile,
  ) async {
    state = state.copyWith(
      status: BulkActionsStatusEnum.updateUrls,
      totalModNumber: mods.length,
    );

    Map<String, Map<String, String>> allModUrlsData = {};

    for (int i = 0; i < mods.length; i++) {
      final mod = mods[i];

      if (state.cancelledBulkAction) {
        break;
      }

      // Yield to UI thread on every iteration to keep app responsive
      await Future.delayed(Duration.zero);

      debugPrint('Updating URLs: ${mod.saveName}');

      state = state.copyWith(
        currentModNumber: i + 1,
        statusMessage:
            'Updating URLs for "${mod.saveName}" (${i + 1}/${state.totalModNumber})',
      );

      final assets = Map.fromEntries(
        mod.getAllAssets().map((a) => MapEntry(a.url, a.filePath)),
      );
      final modJsonFilePath = mod.jsonFilePath;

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

      if (result.updated) {
        final jsonURLs = extractUrlsFromJsonString(result.jsonString);
        allModUrlsData[mod.entryKey] = jsonURLs;
      }
    }

    if (allModUrlsData.isNotEmpty) {
      await ref.read(storageProvider).saveAllModUrlsData(allModUrlsData);
    }

    _resetState();
    await ref.read(modsProvider.notifier).loadModsData();
  }

  // MARK: Update mods
  Future<BulkResult<ModUpdateResult>> updateModsAll(
      List<Mod> mods, bool forceUpdate) async {
    try {
      state = state.copyWith(
        status: BulkActionsStatusEnum.updateModsAll,
        totalModNumber: mods.length,
        statusMessage: 'Checking for mod updates...',
      );

      final downloadNotifier = ref.read(downloadProvider.notifier);
      final allResults = <ModUpdateResult>[];

      debugPrint('Updating ${mods.length} mods');

      for (int i = 0; i < mods.length; i++) {
        final mod = mods[i];

        // Only report attempted updates. Unstarted entries are not failures.
        await Future.delayed(Duration.zero);
        if (state.cancelledBulkAction) break;

        debugPrint('Updating mod: ${mod.saveName}');

        state = state.copyWith(
          currentModNumber: i + 1,
          statusMessage:
              'Updating "${mod.saveName}" (${i + 1}/${state.totalModNumber})',
        );

        ref.read(modsProvider.notifier).setSelectedMod(mod);

        final result = await downloadNotifier.downloadModUpdates(
          mods: [mod],
          forceUpdate: forceUpdate,
        );

        // Accumulate results
        allResults.addAll(result.results);

        debugPrint('Update result: ${result.summaryMessage}');
      }

      return (results: allResults, wasCancelled: state.cancelledBulkAction);
    } finally {
      _resetState();
    }
  }

  // MARK: Import
  Future<void> importBackups({
    required List<String> filePaths,
    Future<JsonConflictChoice> Function(JsonImportConflict conflict)?
        onJsonConflict,
    String? targetJsonDir,
  }) async {
    state = state.copyWith(
      status: BulkActionsStatusEnum.importingBackups,
      statusMessage: 'Importing backups',
    );

    try {
      final Set<String> allImportedFilenames = {};

      for (int i = 0; i < filePaths.length; i++) {
        final path = filePaths[i];

        if (state.cancelledBulkAction) {
          break;
        }

        // Yield to UI thread on every iteration to keep app responsive
        await Future.delayed(Duration.zero);

        if (state.cancelledBulkAction) break;
        final fileName = p.basenameWithoutExtension(path);
        debugPrint('Importing: $fileName');

        state = state.copyWith(
          currentModNumber: i + 1,
          totalModNumber: filePaths.length,
          statusMessage: 'Importing "$fileName" (${i + 1}/${filePaths.length})',
        );

        final importedFilenames =
            await ref.read(importBackupProvider.notifier).importBackupFromPath(
                  path,
                  onJsonConflict: onJsonConflict,
                  targetJsonDir: targetJsonDir,
                );
        allImportedFilenames.addAll(importedFilenames);
      }

      // Refresh other mods that share any of the imported assets
      if (allImportedFilenames.isNotEmpty) {
        await ref
            .read(modsProvider.notifier)
            .refreshModsWithSharedAssets(allImportedFilenames);
      }
    } finally {
      _resetState();
    }
  }

  // MARK: Cancel
  Future<void> cancelBulkAction() async {
    switch (state.status) {
      case BulkActionsStatusEnum.idle:
        break;

      case BulkActionsStatusEnum.updateUrls:
        _cancelUpdateUrls();
        break;

      case BulkActionsStatusEnum.downloadAll:
        _cancelDownloadAll();
        break;

      case BulkActionsStatusEnum.backupAll:
        _cancelAllBackups();
        break;

      case BulkActionsStatusEnum.downloadAndBackupAll:
        _cancelDownloadAndBackupAll();
        break;

      case BulkActionsStatusEnum.updateModsAll:
        _cancelUpdateModsAll();
        break;

      case BulkActionsStatusEnum.importingBackups:
        _cancelImportingBackups();
        break;

      case BulkActionsStatusEnum.deleteAssetsAll:
        _cancelDeleteAssetsAll();
        break;

      case BulkActionsStatusEnum.checkUrlsAll:
        _cancelCheckUrlsAll();
        break;
    }
  }

  void _cancelCheckUrlsAll() {
    ref.read(downloadProvider.notifier).cancelAllDownloads();

    state = state.copyWith(
      cancelledBulkAction: true,
      statusMessage:
          "Cancelling URL check for all ${ref.read(selectedModTypeProvider).label}s",
    );
  }

  void _cancelDownloadAll() {
    ref.read(downloadProvider.notifier).cancelAllDownloads();

    state = state.copyWith(
      cancelledBulkAction: true,
      statusMessage:
          "Cancelling download of all ${ref.read(selectedModTypeProvider).label}s",
    );
  }

  void _cancelImportingBackups() {
    state = state.copyWith(
      cancelledBulkAction: true,
      statusMessage: "Cancelling importing backups",
    );
  }

  Future<void> _cancelAllBackups() async {
    state = state.copyWith(
      cancelledBulkAction: true,
      statusMessage:
          "Cancelling backup of all ${ref.read(selectedModTypeProvider).label}s",
    );
  }

  Future<void> _cancelUpdateUrls() async {
    state = state.copyWith(
      cancelledBulkAction: true,
      statusMessage:
          "Cancelling URL update for all ${ref.read(selectedModTypeProvider).label}s",
    );
  }

  Future<void> _cancelDownloadAndBackupAll() async {
    if (ref.read(backupProvider).status == BackupStatusEnum.idle) {
      ref.read(downloadProvider.notifier).cancelAllDownloads();
    }

    state = state.copyWith(
      cancelledBulkAction: true,
      statusMessage:
          "Cancelling download & backup of all ${ref.read(selectedModTypeProvider).label}s",
    );
  }

  Future<void> _cancelUpdateModsAll() async {
    state = state.copyWith(
      cancelledBulkAction: true,
      statusMessage: "Cancelling updating mods",
    );
  }

  void _cancelDeleteAssetsAll() {
    state = state.copyWith(
      cancelledBulkAction: true,
      statusMessage:
          "Cancelling asset deletion for all ${ref.read(selectedModTypeProvider).label}s",
    );
  }
}
