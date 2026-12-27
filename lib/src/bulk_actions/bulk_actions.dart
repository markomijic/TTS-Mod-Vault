import 'dart:io' show FileStat;

import 'package:tts_mod_vault/src/downloads/download.dart'
    show DownloadStatus;
import 'package:flutter/foundation.dart' show compute, debugPrint;
import 'package:hooks_riverpod/hooks_riverpod.dart' show Ref;
import 'package:hooks_riverpod/legacy.dart' show StateNotifier;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/backups/backup_filename.dart'
    show getBackupFilenameByMod;
import 'package:tts_mod_vault/src/backups/backup_state.dart'
    show BackupOutcome, BackupStatusEnum;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:tts_mod_vault/src/backups/creation/backup_target.dart'
    show
        BulkBackupPlan,
        KeepBackup,
        SharedBackups,
        WriteBackup,
        WrittenBackups,
        isPathTaken,
        planBulkBackup;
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
    show ModUpdateResult, ModUpdateStatus;
import 'package:tts_mod_vault/src/bulk_actions/results/mod_url_check_result.dart'
    show ModUrlCheckResult;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod, ModTypeEnum;
import 'package:tts_mod_vault/src/downloads/validation/download_validation_result.dart'
    show DownloadValidationResult;
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart'
    show
        filesToRename,
        isUsableUrl,
        updateUrlPrefixesFilesIsolate,
        UpdateUrlPrefixesParams;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show deleteAssetsProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupProvider, importBackupProvider, existingBackupsProvider;
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show
        hiddenEntriesProvider,
        libraryUrlsProvider,
        modsProvider,
        selectedModTypeProvider;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class BulkActionsNotifier extends StateNotifier<BulkActionsState> {
  final Ref ref;

  BulkActionsNotifier(this.ref) : super(const BulkActionsState());

  void _resetState() {
    ref.read(hiddenEntriesProvider).forget();
    state = BulkActionsState(
      status: BulkActionsStatusEnum.idle,
      cancelledBulkAction: false,
      currentModNumber: 0,
      totalModNumber: 0,
      statusMessage: "",
    );
  }

  int get _deletionProblems =>
      ref.read(deleteAssetsProvider.notifier).problems;

  /// The last line of an action. Each failure already has its own.
  void _logEnd(String action, List<String> results,
      {bool failed = false, bool? cancelled}) {
    final log = ref.read(logProvider.notifier);
    final result = results.join(', ');
    if (cancelled ?? state.cancelledBulkAction) {
      log.warning(appText.actionCancelled(action, result));
    } else if (failed) {
      log.warning(appText.actionFinished(action, result));
    } else {
      log.success(appText.actionFinished(action, result));
    }
  }

  static Map<String, String?> _filesByUrl(Mod mod) =>
      {for (final asset in mod.getAllAssets()) asset.url: asset.filePath};

  /// Runs [action] for each entry until the user cancels. One that fails in an
  /// unexpected way gets a line, and the next one still has its turn. Returns how
  /// many failed.
  Future<int> _forEach(
    String title,
    List<Mod> mods,
    Future<void> Function(int index, Mod mod) action,
  ) async {
    var failed = 0;
    for (final (index, mod) in mods.indexed) {
      if (state.cancelledBulkAction) break;
      // Yield to UI thread on every iteration to keep app responsive
      await Future.delayed(Duration.zero);
      if (state.cancelledBulkAction) break;
      try {
        await action(index, mod);
      } catch (error) {
        failed++;
        ref.read(logProvider.notifier).error(
            appText.actionFailedFor(title, mod.saveName, failureReason(error)),
            mod: mod);
      }
    }
    return failed;
  }

  /// Other entries can share the files that an action added or deleted.
  Future<void> _refreshShared(Set<String> filenames) async {
    if (filenames.isEmpty) return;
    try {
      await ref
          .read(modsProvider.notifier)
          .refreshModsWithSharedAssets(filenames);
    } catch (error) {
      ref.read(logProvider.notifier).error(
          appText.fileCountsMayBeOld(failureReason(error)));
    }
  }

  // MARK: Download
  Future<List<DownloadValidationResult>> downloadAllMods(List<Mod> mods) async {
    ref
        .read(logProvider.notifier)
        .info(appText.bulkDownloadStarted(appText.modCount(mods.length)));

    state = state.copyWith(
      status: BulkActionsStatusEnum.downloadAll,
      totalModNumber: mods.length,
    );

    final modsNotifier = ref.read(modsProvider.notifier);
    final downloadNotifier = ref.read(downloadProvider.notifier);
    final Set<String> allAffectedFilenames = {};
    final validationResults = <DownloadValidationResult>[];
    var files = 0;
    var failed = 0;

    final modsFailed = await _forEach(appText.bulkDownload, mods, (
      i,
      mod,
    ) async {
      debugPrint('Downloading: ${mod.saveName}');

      state = state.copyWith(
        currentModNumber: i + 1,
        statusMessage:
            appText.downloadingEntry(mod.saveName, i + 1, state.totalModNumber),
      );

      modsNotifier.setSelectedMod(mod);
      final downloaded = await downloadNotifier.downloadAllFiles(
        mod,
        deferSharedRefresh: true,
      );
      files += downloaded.filenames.length;
      failed += downloaded.failed;
      allAffectedFilenames.addAll(downloaded.filenames);
      if (state.cancelledBulkAction ||
          downloaded.status != DownloadStatus.completed) {
        state = state.copyWith(cancelledBulkAction: true);
        return;
      }
      validationResults.add(downloaded.validation!);
    });

    // Refresh other mods that share any of the downloaded assets
    await _refreshShared(allAffectedFilenames);

    _logEnd(appText.bulkDownload, [
      appText.doneOf(validationResults.length, appText.modCount(mods.length)),
      appText.countDownloaded(appText.fileCount(files)),
      if (failed > 0) appText.countFailed(appText.fileCount(failed)),
      if (modsFailed > 0) appText.countFailed(appText.modCount(modsFailed)),
    ], failed: failed > 0 || modsFailed > 0);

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
    state = state.copyWith(
      status: BulkActionsStatusEnum.backupAll,
      totalModNumber: mods.length,
      statusMessage: appText.preparingBackupsForAll(
        ref.read(selectedModTypeProvider).pluralLabel,
      ),
    );

    if (selectedBackupFolder.isEmpty) {
      _resetState();
      return;
    }

    ref
        .read(logProvider.notifier)
        .info(appText.bulkBackupStarted(appText.modCount(mods.length)));

    final modsNotifier = ref.read(modsProvider.notifier);
    final backupNotifier = ref.read(backupProvider.notifier);
    final Set<String> allDeletedFilenames = {};
    final written = WrittenBackups();
    // Their files stay, also those that other entries share.
    final withoutBackup = {for (final mod in mods) mod.entryKey};
    final shared = backupNotifier.sharedBackups();
    final problemsBefore = _deletionProblems;
    var completed = 0;
    var failed = 0;
    var kept = 0;

    final modsFailed = await _forEach(appText.bulkBackup, mods, (i, mod) async {
      var currentMod = mod;
      final plan = await _planBackup(
        mod,
        backupBehavior,
        selectedBackupFolder,
        written,
        shared,
      );

      if (plan is KeepBackup) kept++;
      // Nothing to do for this mod if we're neither backing up nor deleting.
      // Local files stay if the backup that was kept isn't the known one.
      if (plan is KeepBackup &&
          (!plan.isKnown || postBackupDeletion == PostBackupDeletionEnum.none)) {
        return;
      }
      final performBackup = plan is WriteBackup;

      debugPrint(
        performBackup
            ? 'Backing up: ${currentMod.saveName}'
            : 'Deleting assets for: ${currentMod.saveName}',
      );

      state = state.copyWith(
        currentModNumber: i + 1,
        statusMessage: performBackup
            ? appText.backingUpEntry(
                currentMod.saveName,
                i + 1,
                state.totalModNumber,
              )
            : appText.deletingAssetsOfEntry(
                currentMod.saveName,
                i + 1,
                state.totalModNumber,
              ),
      );

      modsNotifier.setSelectedMod(currentMod);
      var backup = const BackupOutcome.skipped();
      if (plan is WriteBackup) {
        backup = await backupNotifier.createBackup(
          currentMod,
          backupDirectory: plan.folder,
          replaceExisting: plan.replaceExisting,
          replaceOnly: plan.replaceOnly,
        );
        if (!backup.created) {
          failed++;
          return;
        }
        completed++;
        await written.add(p.join(plan.folder, _backupFilename(mod)), mod);
        currentMod = await modsNotifier.updateModBackup(currentMod);
      }

      withoutBackup.remove(mod.entryKey);

      // Delete assets after backup if configured
      if (postBackupDeletion != PostBackupDeletionEnum.none) {
        if (state.cancelledBulkAction) {
          return;
        }

        state = state.copyWith(
          statusMessage: appText.deletingAssetsOfEntry(
            currentMod.saveName,
            i + 1,
            state.totalModNumber,
          ),
        );

        final deletedFilenames = await ref
            .read(deleteAssetsProvider.notifier)
            .deleteModAssetsAfterBackup(
              currentMod,
              postBackupDeletion,
              backup: backup,
              neededLater: withoutBackup,
            );
        allDeletedFilenames.addAll(deletedFilenames);

        if (deletedFilenames.isNotEmpty) {
          await modsNotifier.updateSelectedMod(currentMod);
        }
      }
    });

    // Refresh other mods that share any of the deleted assets
    await _refreshShared(allDeletedFilenames);

    final problems = _deletionProblems - problemsBefore;
    _logEnd(appText.bulkBackup, [
      appText.backedUpOf(completed, appText.modCount(mods.length)),
      if (kept > 0) appText.countKept(appText.existingBackupCount(kept)),
      if (failed > 0) appText.countFailed(failed),
      if (allDeletedFilenames.isNotEmpty)
        appText.countDeleted(
          appText.assetFileCount(allDeletedFilenames.length),
        ),
      if (problems > 0) appText.deletionProblemCount(problems),
      if (modsFailed > 0) appText.countFailed(appText.modCount(modsFailed)),
    ], failed: failed > 0 || problems > 0 || modsFailed > 0);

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

  String _backupFilename(Mod mod) => getBackupFilenameByMod(
        mod,
        ref.read(settingsProvider).forceBackupJsonFilename,
      );

  /// Whatever the [behavior], keeps each of the [written] backups and those that
  /// could belong to another entry.
  Future<BulkBackupPlan> _planBackup(
    Mod mod,
    BulkBackupBehaviorEnum behavior,
    String selectedFolder,
    WrittenBackups written,
    SharedBackups shared,
  ) async {
    final filename = _backupFilename(mod);
    final plan = await planBulkBackup(
      mod,
      behavior: behavior,
      selectedFolder: selectedFolder,
      filename: filename,
    );
    final path = switch (plan) {
      WriteBackup() => p.join(plan.folder, filename),
      KeepBackup() => plan.path,
    };
    final justWritten = await written.entryOf(path);
    final other = justWritten ??
        (await isPathTaken(path) ? await shared.otherOwner(path, mod) : null);
    if (other != null) {
      final name = mod.nameAndFile;
      final otherName = other.nameAndFile;
      // Saved objects are named after their file.
      final advice = mod.modType == ModTypeEnum.savedObject
          ? appText.renameJsonToBackUp
          : appText.renameEntryToBackUp;
      ref.read(logProvider.notifier).warning(
            justWritten != null
                ? appText.sameBackupFilename(name, otherName, advice)
                : appText.backupCouldBelongTo(name, otherName, advice),
            details: {
              appText.detailBackup: path,
              if (justWritten != null)
                appText.detailBackupOf: other.jsonFilePath
              else
                appText.detailOtherJson: other.jsonFilePath,
            },
            mod: mod,
          );
      return KeepBackup(path, isKnown: false);
    }
    if (plan is KeepBackup && !plan.isKnown) {
      ref.read(logProvider.notifier).warning(
            appText.keptFoundBackup(mod.saveName),
            details: {appText.detailBackup: plan.path},
            mod: mod,
          );
    }
    return plan;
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
      statusMessage: appText.preparingBackupsForAll(
        ref.read(selectedModTypeProvider).pluralLabel,
      ),
    );

    if (selectedBackupFolder.isEmpty) {
      _resetState();
      return [];
    }

    ref.read(logProvider.notifier).info(
        appText.bulkDownloadAndBackupStarted(appText.modCount(mods.length)));

    final modsNotifier = ref.read(modsProvider.notifier);
    final downloadNotifier = ref.read(downloadProvider.notifier);
    final backupNotifier = ref.read(backupProvider.notifier);
    final Set<String> allAffectedFilenames = {};
    final validationResults = <DownloadValidationResult>[];
    var files = 0;
    var failedFiles = 0;
    final written = WrittenBackups();
    // Their files stay, also those that other entries share.
    final withoutBackup = {for (final mod in mods) mod.entryKey};
    final shared = backupNotifier.sharedBackups();
    final problemsBefore = _deletionProblems;
    var completed = 0;
    var kept = 0;
    var failed = 0;
    var deletedFiles = 0;

    final modsFailed = await _forEach(appText.bulkDownloadAndBackup, mods,
        (i, mod) async {
      var currentMod = mod;
      debugPrint('Downloading & backing up: ${currentMod.saveName}');

      state = state.copyWith(
        currentModNumber: i + 1,
        statusMessage: appText.downloadAndBackupEntry(
          currentMod.saveName,
          i + 1,
          state.totalModNumber,
        ),
      );

      modsNotifier.setSelectedMod(currentMod);
      final downloaded = await downloadNotifier.downloadAllFiles(
        currentMod,
        deferSharedRefresh: true,
      );
      files += downloaded.filenames.length;
      failedFiles += downloaded.failed;
      allAffectedFilenames.addAll(downloaded.filenames);
      if (state.cancelledBulkAction ||
          downloaded.status != DownloadStatus.completed) {
        state = state.copyWith(cancelledBulkAction: true);
        return;
      }
      validationResults.add(downloaded.validation!);
      currentMod = downloaded.mod!;

      final plan = await _planBackup(
        mod,
        backupBehavior,
        selectedBackupFolder,
        written,
        shared,
      );
      if (plan is KeepBackup) kept++;
      // Local files stay if the backup that was kept isn't the known one.
      if (plan is KeepBackup && !plan.isKnown) return;

      var backup = const BackupOutcome.skipped();
      if (plan is WriteBackup) {
        backup = await backupNotifier.createBackup(
          currentMod,
          backupDirectory: plan.folder,
          replaceExisting: plan.replaceExisting,
          replaceOnly: plan.replaceOnly,
        );
        if (!backup.created) {
          failed++;
          return;
        }
        completed++;
        await written.add(p.join(plan.folder, _backupFilename(mod)), mod);
        currentMod = await modsNotifier.updateModBackup(currentMod);
      }

      withoutBackup.remove(mod.entryKey);

      // Delete assets after backup if configured
      if (postBackupDeletion != PostBackupDeletionEnum.none) {
        if (state.cancelledBulkAction) {
          return;
        }

        state = state.copyWith(
          statusMessage: appText.deletingAssetsOfEntry(
            currentMod.saveName,
            i + 1,
            state.totalModNumber,
          ),
        );

        final deletedFilenames = await ref
            .read(deleteAssetsProvider.notifier)
            .deleteModAssetsAfterBackup(
              currentMod,
              postBackupDeletion,
              backup: backup,
              neededLater: withoutBackup,
            );
        allAffectedFilenames.addAll(deletedFilenames);
        deletedFiles += deletedFilenames.length;

        if (deletedFilenames.isNotEmpty) {
          await modsNotifier.updateSelectedMod(currentMod);
        }
      }
    });

    // Refresh other mods that share any of the affected assets
    await _refreshShared(allAffectedFilenames);

    final problems = _deletionProblems - problemsBefore;
    _logEnd(appText.bulkDownloadAndBackup, [
      appText.countDownloaded(appText.fileCount(files)),
      if (failedFiles > 0) appText.countFailed(appText.fileCount(failedFiles)),
      appText.backedUpOf(completed, appText.modCount(mods.length)),
      if (kept > 0) appText.countKept(appText.existingBackupCount(kept)),
      if (failed > 0) appText.countFailed(appText.backupCount(failed)),
      if (deletedFiles > 0)
        appText.countDeleted(appText.assetFileCount(deletedFiles)),
      if (problems > 0) appText.deletionProblemCount(problems),
      if (modsFailed > 0) appText.countFailed(appText.modCount(modsFailed)),
    ], failed: failedFiles > 0 || failed > 0 || problems > 0 || modsFailed > 0);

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

    ref.read(logProvider.notifier).info(
        appText.bulkAssetDeletionStarted(appText.modCount(mods.length)));
    final problemsBefore = _deletionProblems;

    state = state.copyWith(
      status: BulkActionsStatusEnum.deleteAssetsAll,
      totalModNumber: mods.length,
      statusMessage: appText.deletingAssets,
    );

    final modsNotifier = ref.read(modsProvider.notifier);
    final Set<String> allDeletedFilenames = {};

    final modsFailed = await _forEach(appText.bulkAssetDeletion, mods,
        (i, mod) async {
      debugPrint('Deleting assets for: ${mod.saveName}');

      state = state.copyWith(
        currentModNumber: i + 1,
        statusMessage: appText.deletingAssetsOfEntry(
          mod.saveName,
          i + 1,
          state.totalModNumber,
        ),
      );

      modsNotifier.setSelectedMod(mod);

      final deletedFilenames = await ref
          .read(deleteAssetsProvider.notifier)
          .deleteModAssets(mod, deletionOption);
      allDeletedFilenames.addAll(deletedFilenames);

      if (deletedFilenames.isNotEmpty) {
        await modsNotifier.updateSelectedMod(mod);
      }
    });

    // Refresh other mods that share any of the deleted assets
    await _refreshShared(allDeletedFilenames);

    final problems = _deletionProblems - problemsBefore;
    _logEnd(appText.bulkAssetDeletion, [
      appText.deletedOf(
        appText.fileCount(allDeletedFilenames.length),
        appText.modCount(state.currentModNumber),
      ),
      if (problems > 0) appText.problemCount(problems),
      if (modsFailed > 0) appText.countFailed(appText.modCount(modsFailed)),
    ], failed: problems > 0 || modsFailed > 0);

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
          .info(appText.bulkUrlCheckStarted(appText.modCount(mods.length)));

      state = state.copyWith(
        status: BulkActionsStatusEnum.checkUrlsAll,
        totalModNumber: mods.length,
        statusMessage: appText.checkingUrls,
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
          statusMessage: appText.checkingUrlsOfEntry(
            mod.saveName,
            i + 1,
            state.totalModNumber,
          ),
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
            uncheckedUrls: r.cancelled ? const [] : r.uncheckedUrls,
            cancelled: r.cancelled,
          ),
        );
        if (r.cancelled) break;
      }

      final wasCancelled =
          state.cancelledBulkAction || results.any((r) => r.cancelled);

      final checked = results.where((result) => !result.cancelled);
      final withProblems = checked
          .where((result) =>
              result.invalidUrls.isNotEmpty ||
              result.unreachableDomains.isNotEmpty ||
              result.uncheckedUrls.isNotEmpty)
          .length;
      _logEnd(appText.bulkUrlCheck, [
        appText.checkedOf(checked.length, appText.modCount(mods.length)),
        appText.countWithProblems(withProblems),
      ], failed: withProblems > 0, cancelled: wasCancelled);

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
    final log = ref.read(logProvider.notifier);
    log.info(appText.bulkUrlUpdateStarted(appText.modCount(mods.length)));
    var updated = 0;
    var notRenamed = 0;
    Mod? current;

    try {
      if (!isUsableUrl(newPrefix)) throw FormatException(appText.urlNotUsable);
      final users = await ref.read(modsProvider.notifier).findAssetUsers({
        if (renameFile)
          for (final mod in mods)
            ...filesToRename(_filesByUrl(mod), oldPrefixes),
      });
      for (int i = 0; i < mods.length; i++) {
        final mod = mods[i];

        if (state.cancelledBulkAction) {
          break;
        }

        // Yield to UI thread on every iteration to keep app responsive
        await Future.delayed(Duration.zero);

        current = mod;

        state = state.copyWith(
          currentModNumber: i + 1,
          statusMessage: appText.updatingUrlsOfEntry(
            mod.saveName,
            i + 1,
            state.totalModNumber,
          ),
        );

        final assets = _filesByUrl(mod);
        final modJsonFilePath = mod.jsonFilePath;

        // Unknown until the next load, so that cleanup doesn't take the files
        // for unused.
        ref.read(libraryUrlsProvider).remove(mod.entryKey);
        final result = await compute(
          updateUrlPrefixesFilesIsolate,
          UpdateUrlPrefixesParams(
            modJsonFilePath,
            oldPrefixes,
            newPrefix,
            renameFile,
            assets,
            usedByOthers: users.usedByOthers(
                mod.entryKey, filesToRename(assets, oldPrefixes)),
          ),
        );
        if (result.updated) users.update(mod.entryKey, result.urls);
        if (result.updated) updated++;
        notRenamed += result.failedRenames.length;
        ref
            .read(modsProvider.notifier)
            .logFailedRenames(mod, result.failedRenames);
      }
      _logEnd(appText.bulkUrlUpdate, [
        appText.changedOf(updated, appText.modCount(mods.length)),
        if (notRenamed > 0)
          appText.countNotRenamed(appText.fileCount(notRenamed)),
      ], failed: notRenamed > 0);
    } catch (error) {
      log.error(
        appText.bulkUrlUpdateStopped(
          current?.saveName ?? '',
          failureReason(error),
          appText.modCount(updated),
        ),
        mod: current,
      );
    } finally {
      _resetState();
      // Reads the changed definitions again.
      await ref.read(modsProvider.notifier).loadModsData();
    }
  }

  // MARK: Update mods
  Future<BulkResult<ModUpdateResult>> updateModsAll(
      List<Mod> mods, bool forceUpdate) async {
    try {
      state = state.copyWith(
        status: BulkActionsStatusEnum.updateModsAll,
        totalModNumber: mods.length,
        statusMessage: appText.checkingForModUpdates,
      );
      ref
          .read(logProvider.notifier)
          .info(appText.bulkModUpdateStarted(appText.modCount(mods.length)));

      final downloadNotifier = ref.read(downloadProvider.notifier);
      final allResults = <ModUpdateResult>[];

      for (int i = 0; i < mods.length; i++) {
        final mod = mods[i];

        // Only report attempted updates. Unstarted entries are not failures.
        await Future.delayed(Duration.zero);
        if (state.cancelledBulkAction) break;

        debugPrint('Updating mod: ${mod.saveName}');

        state = state.copyWith(
          currentModNumber: i + 1,
          statusMessage:
              appText.updatingEntry(mod.saveName, i + 1, state.totalModNumber),
        );

        ref.read(modsProvider.notifier).setSelectedMod(mod);

        final result = await downloadNotifier.downloadModUpdates(
          mods: [mod],
          forceUpdate: forceUpdate,
        );

        // Accumulate results
        allResults.addAll(result.results);

      }

      int count(ModUpdateStatus status) =>
          allResults.where((result) => result.status == status).length;
      final failed = count(ModUpdateStatus.failed);
      _logEnd(appText.bulkModUpdate, [
        appText.countUpdated(appText.modCount(count(ModUpdateStatus.updated))),
        appText.countUpToDate(count(ModUpdateStatus.upToDate)),
        if (failed > 0) appText.countFailed(failed),
      ], failed: failed > 0);

      return (results: allResults, wasCancelled: state.cancelledBulkAction);
    } finally {
      _resetState();
    }
  }

  // MARK: Import
  /// [targetJsonDirs] has the folder for the JSON file by backup, where it isn't
  /// the usual one.
  Future<void> importBackups({
    required List<String> filePaths,
    Future<JsonConflictChoice> Function(JsonImportConflict conflict)?
        onJsonConflict,
    Map<String, String> targetJsonDirs = const {},
  }) async {
    state = state.copyWith(
      status: BulkActionsStatusEnum.importingBackups,
      statusMessage: appText.importingBackups,
    );
    final log = ref.read(logProvider.notifier);
    final title = filePaths.length == 1
        ? appText.importStartedTitle(p.basename(filePaths.single))
        : appText.importSeveralTitle(filePaths.length);
    log.info(appText.actionStarted(title));

    try {
      final Set<String> allImportedFilenames = {};
      var imported = 0;
      var failed = 0;
      var skipped = 0;
      final paths = await _oldestFirst(filePaths);

      for (int i = 0; i < paths.length; i++) {
        final path = paths[i];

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
          statusMessage: appText.importingEntry(
            fileName,
            i + 1,
            filePaths.length,
          ),
        );

        final importedFilenames =
            await ref.read(importBackupProvider.notifier).importBackupFromPath(
                  path,
                  onJsonConflict: onJsonConflict,
                  targetJsonDir: targetJsonDirs[path],
                );
        allImportedFilenames.addAll(importedFilenames);
        final outcome = ref.read(importBackupProvider);
        if (outcome.failedPaths.isNotEmpty) {
          failed++;
        } else if (outcome.cancelled) {
          skipped++;
        } else {
          imported++;
        }
      }

      // Refresh other mods that share any of the imported assets
      if (allImportedFilenames.isNotEmpty) {
        await ref
            .read(modsProvider.notifier)
            .refreshModsWithSharedAssets(allImportedFilenames);
      }

      if (filePaths.length == 1 && imported == 0 && failed == 0) {
        log.warning(appText.countCancelled(title));
      } else {
        _logEnd(title, [
          if (filePaths.length > 1) appText.countComplete(imported),
          appText.countRestored(
            appText.assetFileCount(allImportedFilenames.length),
          ),
          if (failed > 0)
            filePaths.length == 1
                ? appText.withFailures
                : appText.countWithFailures(failed),
          if (skipped > 0) appText.countCancelled(skipped),
        ], failed: failed > 0 || skipped > 0);
      }
    } finally {
      _resetState();
    }
  }

  /// So that the newest of several backups of the same entry has the last word.
  Future<List<String>> _oldestFirst(List<String> paths) async {
    if (paths.length < 2) return paths;
    final modified = {
      for (final path in paths) path: (await FileStat.stat(path)).modified,
    };
    return [...paths]
      ..sort((a, b) => modified[a]!.compareTo(modified[b]!));
  }

  // MARK: Delete backups
  Future<void> deleteBackups(List<ExistingBackup> backups) async {
    if (backups.isEmpty) return;
    final title = appText.deletionTitle(appText.backupCount(backups.length));
    ref.read(logProvider.notifier).info(appText.actionStarted(title));
    state = state.copyWith(
      status: BulkActionsStatusEnum.deletingBackups,
      totalModNumber: backups.length,
      statusMessage: appText.deletingBackups,
    );

    var deleted = 0;
    var failed = 0;
    try {
      for (final (index, backup) in backups.indexed) {
        // Lets the window draw and the user cancel.
        await Future.delayed(Duration.zero);
        if (state.cancelledBulkAction) break;
        state = state.copyWith(
          currentModNumber: index + 1,
          statusMessage: appText.deletingEntry(
            backup.filename,
            index + 1,
            backups.length,
          ),
        );
        final isDeleted = await ref
            .read(existingBackupsProvider.notifier)
            .deleteBackup(backup);
        isDeleted ? deleted++ : failed++;
      }
      _logEnd(title, [
        appText.countDeleted(deleted),
        if (failed > 0) appText.countFailed(failed),
      ], failed: failed > 0);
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

      case BulkActionsStatusEnum.deletingBackups:
        state = state.copyWith(
          cancelledBulkAction: true,
          statusMessage: appText.cancellingDeletionOfBackups,
        );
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
      statusMessage: appText.cancellingUrlCheckForAll(
        ref.read(selectedModTypeProvider).pluralLabel,
      ),
    );
  }

  void _cancelDownloadAll() {
    ref.read(downloadProvider.notifier).cancelAllDownloads();

    state = state.copyWith(
      cancelledBulkAction: true,
      statusMessage: appText.cancellingDownloadOfAll(
        ref.read(selectedModTypeProvider).pluralLabel,
      ),
    );
  }

  void _cancelImportingBackups() {
    state = state.copyWith(
      cancelledBulkAction: true,
      statusMessage: appText.cancellingImportingBackups,
    );
  }

  Future<void> _cancelAllBackups() async {
    state = state.copyWith(
      cancelledBulkAction: true,
      statusMessage: appText.cancellingBackupOfAll(
        ref.read(selectedModTypeProvider).pluralLabel,
      ),
    );
  }

  Future<void> _cancelUpdateUrls() async {
    state = state.copyWith(
      cancelledBulkAction: true,
      statusMessage: appText.cancellingUrlUpdateForAll(
        ref.read(selectedModTypeProvider).pluralLabel,
      ),
    );
  }

  Future<void> _cancelDownloadAndBackupAll() async {
    if (ref.read(backupProvider).status == BackupStatusEnum.idle) {
      ref.read(downloadProvider.notifier).cancelAllDownloads();
    }

    state = state.copyWith(
      cancelledBulkAction: true,
      statusMessage: appText.cancellingDownloadBackupOfAll(
        ref.read(selectedModTypeProvider).pluralLabel,
      ),
    );
  }

  Future<void> _cancelUpdateModsAll() async {
    ref.read(downloadProvider.notifier).cancelAllDownloads();

    state = state.copyWith(
      cancelledBulkAction: true,
      statusMessage: appText.cancellingUpdatingMods,
    );
  }

  void _cancelDeleteAssetsAll() {
    state = state.copyWith(
      cancelledBulkAction: true,
      statusMessage: appText.cancellingAssetDeletionForAll(
        ref.read(selectedModTypeProvider).pluralLabel,
      ),
    );
  }
}
