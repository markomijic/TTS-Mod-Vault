// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'TTS Mod Vault';

  @override
  String get changelog => 'Changelog';

  @override
  String get close => 'Close';

  @override
  String versionTitle(Object version) {
    return 'TTS Mod Vault v$version';
  }

  @override
  String get helpFeedback => 'Help & Feedback';

  @override
  String failedToOpen(Object url) {
    return 'Failed to open: $url';
  }

  @override
  String get checkForUpdates => 'Check for updates';

  @override
  String get noNewUpdatesFound => 'No new updates found';

  @override
  String get endorseOnNexusmods => 'Endorse on NexusMods';

  @override
  String get supportOnKoFi => 'Support on Ko-fi';

  @override
  String get help => 'Help';

  @override
  String get refresh => 'Refresh';

  @override
  String get refreshAllData => 'Refresh all data?';

  @override
  String get clearCacheHint =>
      'This option also discards saved information about your backups and the results of URL checks\n\nBackups are read again, which takes longer if you have many\n\nYour asset files won\'t be affected';

  @override
  String get clearVaultCache => 'Clear Vault cache';

  @override
  String get cleanup => 'Cleanup';

  @override
  String get modsSavesAndSavedObjects => 'mods, saves and saved objects';

  @override
  String get modsAndSaves => 'mods and saves';

  @override
  String cleanupConfirm(Object count, Object types) {
    return '$count asset files found that are not used by any of your $types.\n\nAre you sure you want to delete them?';
  }

  @override
  String get importBackups => 'Import backups';

  @override
  String get importJson => 'Import JSON';

  @override
  String get downloadWorkshopMods => 'Download Workshop Mods';

  @override
  String get settings => 'Settings';

  @override
  String get couldNotOpenYourSettings => 'Could not open your settings.';

  @override
  String get settingsNotCopied =>
      'Could not copy your settings from the Documents folder.';

  @override
  String get startWithNewSettingsHint =>
      'You can also start with new settings. The earlier ones stay in the Documents folder, but the Vault will not copy them later.';

  @override
  String get retry => 'Retry';

  @override
  String get startWithNewSettings => 'Start with new settings';

  @override
  String get exit => 'Exit';

  @override
  String get foldersNotFound =>
      'Mods and/or Saves folders have not been found, please locate them manually.\nTabletop Simulator data folder usually contains folders: DLC, Mods, Saves, Screenshots.\nOnly Mods and Saves folders are required.';

  @override
  String get separateFolders => 'I have separate Mods and Saves folders';

  @override
  String modsFolderPath(Object path) {
    return 'Mods folder path: $path';
  }

  @override
  String savesFolderPath(Object path) {
    return 'Saves folder path: $path';
  }

  @override
  String get selectTtsDataFolder => 'Select TTS data folder';

  @override
  String get failedToOpenFilePicker => 'Failed to open file picker';

  @override
  String get invalidModsFolder => 'Invalid Mods folder';

  @override
  String get invalidTabletopSimulatorDataFolder =>
      'Invalid Tabletop Simulator data folder';

  @override
  String get selectModsFolder => 'Select Mods folder';

  @override
  String get selectSavesFolder => 'Select Saves folder';

  @override
  String get invalidSavesFolder => 'Invalid Saves folder';

  @override
  String get load => 'Load';

  @override
  String cleanupConfirmShort(Object count, Object types) {
    return '$count files found that are not used by any of your $types.\nAre you sure you want to delete them?';
  }

  @override
  String get cleanUpUnusedFiles => 'Clean up unused files';

  @override
  String get clearCacheConfirm =>
      'This will clear the Vault\'s cache and reload mod information from your files.\n\nYour downloaded asset files will not be affected.\n\nContinue?';

  @override
  String get tools => 'Tools';

  @override
  String updateAvailable(Object currentVersion, Object latestVersion) {
    return 'Your version: $currentVersion\nLatest version: $latestVersion\n\nA new application version is available.\nWould you like to open the download page?';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get nexusMods => 'Nexus Mods';

  @override
  String get github => 'GitHub';

  @override
  String unexpectedError(Object reason) {
    return 'Unexpected error: $reason';
  }

  @override
  String get detailStack => 'Stack';

  @override
  String folderListingStopped(Object folder) {
    return 'Listing $folder stopped';
  }

  @override
  String get assetbundles => 'AssetBundles';

  @override
  String get audio => 'Audio';

  @override
  String get images => 'Images';

  @override
  String get models => 'Models';

  @override
  String get pdf => 'PDF';

  @override
  String get assetBundle => 'Asset bundle';

  @override
  String get audioFile => 'Audio file';

  @override
  String get image => 'Image';

  @override
  String get model => 'Model';

  @override
  String get cleanupStarted => 'Cleanup started: looking for unused files';

  @override
  String get cleanupNeedsFullScan =>
      'Library scan incomplete. Resolve load issues and refresh before cleanup.';

  @override
  String get noModsAvailableCancellingCleanup =>
      'no mods available, cancelling cleanup';

  @override
  String get cleanupNeedsReferences =>
      'Asset references incomplete. Refresh before cleanup.';

  @override
  String cleanupSkippedAFolder(Object reason) {
    return 'Cleanup skipped a folder: $reason';
  }

  @override
  String get cleanupFoundNothing => 'Cleanup finished: no unused files found';

  @override
  String resultWithSkipped(Object result, Object folders) {
    return '$result, $folders skipped';
  }

  @override
  String unusedFileNotDeleted(Object file, Object reason) {
    return 'Unused file not deleted: $file, $reason';
  }

  @override
  String get detailFile => 'File';

  @override
  String cleanupFinished(Object files) {
    return 'Cleanup finished: $files deleted';
  }

  @override
  String resultWithFailed(Object result, Object count) {
    return '$result, $count failed';
  }

  @override
  String cleanupFailed(Object reason) {
    return 'Cleanup failed: $reason';
  }

  @override
  String get cleanupCancelled => 'Cleanup cancelled: no files were deleted';

  @override
  String get filesChangedSinceCheck =>
      'files changed since the check, or several match it now';

  @override
  String get notAFileAnymore => 'it is no longer a file';

  @override
  String get scanningForDeletion =>
      'Scanning for assets that can be safely deleted...';

  @override
  String noAssetFilesToDelete(Object name) {
    return 'No asset files to delete: $name';
  }

  @override
  String allAssetsShared(Object count) {
    return 'All $count asset(s) are shared with other mods';
  }

  @override
  String assetsCanBeDeleted(Object count) {
    return 'Found $count asset(s) that can be safely deleted';
  }

  @override
  String assetFilesNotDeleted(Object name, Object reason) {
    return 'Asset files not deleted: $name, $reason';
  }

  @override
  String errorScanningAssets(Object error) {
    return 'Error scanning assets: $error';
  }

  @override
  String assetsNotDeletedUnknownUse(Object name) {
    return 'Asset files not deleted: $name, it is not known which other mods use them';
  }

  @override
  String get detailReason => 'Reason';

  @override
  String assetFilesDeleted(Object name, Object files) {
    return 'Asset files deleted: $name, $files';
  }

  @override
  String get deletionSkippedUnknownUse =>
      'Deletion skipped. Duplicate library entries or missing references prevent checking which mods share these assets.';

  @override
  String get deletingAssets => 'Deleting assets...';

  @override
  String deletingAssetFiles(Object name) {
    return 'Deleting asset files: $name';
  }

  @override
  String assetsDeleted(Object count) {
    return 'Successfully deleted $count asset(s)';
  }

  @override
  String errorDeletingAssets(Object error) {
    return 'Error deleting assets: $error';
  }

  @override
  String fileNotDeleted(Object name, Object file, Object reason) {
    return '$name: $file not deleted, $reason';
  }

  @override
  String assetListMayBeOld(Object reason) {
    return 'The list of asset files may be old, refresh the library: $reason';
  }

  @override
  String get fileWord => 'file';

  @override
  String get filesWord => 'files';

  @override
  String get itsPlaceIsNotKnown => 'its place is not known';

  @override
  String fileDeletedFor(Object name, Object file) {
    return '$name: $file deleted';
  }

  @override
  String get itNoLongerExists => 'it no longer exists';

  @override
  String get openFile => 'Open File';

  @override
  String get openInFileExplorer => 'Open in File Explorer';

  @override
  String get openUrlInBrowser => 'Open URL in Browser';

  @override
  String get checkIfInvalid => 'Check if invalid';

  @override
  String get checkIfShared => 'Check if shared';

  @override
  String get copyUrl => 'Copy URL';

  @override
  String get copyFilename => 'Copy Filename';

  @override
  String get download => 'Download';

  @override
  String get deleteAssetFile => 'Delete asset file';

  @override
  String get replaceUrl => 'Replace URL';

  @override
  String get urlIsValid => 'URL is valid';

  @override
  String get urlIsNotValid => 'URL is not valid';

  @override
  String get assetNotShared => 'Asset is not shared with other mods';

  @override
  String get deleteSharedAssetFile => 'Delete shared asset file';

  @override
  String deleteAnywayConfirm(Object summary) {
    return '$summary\n\nDelete anyway?';
  }

  @override
  String deleteFileConfirm(Object warning, Object file) {
    return '${warning}Are you sure you want to delete this file?\n\n$file';
  }

  @override
  String get viewDetails => 'View Details';

  @override
  String get delete => 'Delete';

  @override
  String get legendTitle => 'Asset file status:\n';

  @override
  String get legendRed => '• Red';

  @override
  String get legendMissing => ' - Missing\n';

  @override
  String get legendGreen => '• Green';

  @override
  String get legendDownloaded => ' - Downloaded\n';

  @override
  String get legendBlue => '• Blue';

  @override
  String get legendLastSelected => ' - Last selected URL\n\n';

  @override
  String get legendActions => 'Actions:\n';

  @override
  String get selectedModHelp =>
      '• Left/right-click a URL to see options\n• Double-click a PDF thumbnail to open the file \n• Download button: Attempt to download all missing asset files\n• Backup button: Create and verify a backup of the entry and its available assets\n• Menu button: additional options';

  @override
  String get fileDeleted => 'File deleted';

  @override
  String get failedToDeleteFile => 'Failed to delete file';

  @override
  String get failedToLoadImage => 'Failed to load image';

  @override
  String get imagesViewerHelp =>
      '• Double-click to open image file\n• Left/Right-click to see options';

  @override
  String get notDownloadedYet => 'Not downloaded';

  @override
  String get failedToLoadPdf => 'Failed to load PDF';

  @override
  String get sharingUnknown =>
      'Not every mod could be read, so this file may also be used by another one. Refresh to check again.';

  @override
  String assetSharedWith(Object entries) {
    return 'This asset is shared with $entries.';
  }

  @override
  String get sharedAsset => 'Shared Asset';

  @override
  String get notAZipFile => 'Not a ZIP file';

  @override
  String get zipListDamaged => 'The list of files is damaged';

  @override
  String backupStarted(Object name) {
    return 'Backup started: $name';
  }

  @override
  String get backupUnavailableAfterWriting =>
      'Backup unavailable after writing';

  @override
  String backupFinishedIncomplete(
    Object name,
    Object missing,
    Object ambiguous,
  ) {
    return 'Backup finished without some assets: $name, $missing missing, $ambiguous ambiguous';
  }

  @override
  String get detailBackup => 'Backup';

  @override
  String backupFinishedAndVerified(Object name) {
    return 'Backup finished and verified: $name';
  }

  @override
  String backupFailed(Object name, Object reason) {
    return 'Backup failed: $name, $reason';
  }

  @override
  String get upToDate => 'Up to date';

  @override
  String get outOfDate => 'Out of date';

  @override
  String get assetCountMismatch => 'Asset count mismatch';

  @override
  String get noBackup => 'No backup';

  @override
  String get nameAscending => 'A-Z';

  @override
  String get nameDescending => 'Z-A';

  @override
  String get largest => 'Largest';

  @override
  String get smallest => 'Smallest';

  @override
  String get newest => 'Newest';

  @override
  String get oldest => 'Oldest';

  @override
  String get hasMatchingMod => 'Has matching mod';

  @override
  String get noMatchingMod => 'No matching mod';

  @override
  String sizeMegabytes(Object size) {
    return '$size MB';
  }

  @override
  String get loadingBackupFiles => 'Loading backup files';

  @override
  String backupDeleted(Object file) {
    return 'Backup deleted: $file';
  }

  @override
  String backupNotDeleted(Object file, Object reason) {
    return 'Backup not deleted: $file, $reason';
  }

  @override
  String get missingBackupSource => 'Missing backup source';

  @override
  String get sourceOutsideBackupRoot => 'Source outside backup root';

  @override
  String fileChanged(Object path) {
    return 'File changed: $path';
  }

  @override
  String get unexpectedBackupEntryCount => 'Unexpected backup entry count';

  @override
  String unexpectedBackupEntryFor(Object file) {
    return 'Unexpected backup entry for $file';
  }

  @override
  String incorrectSizeFor(Object file) {
    return 'Incorrect size for $file';
  }

  @override
  String shortReadFor(Object file) {
    return 'Short read for $file';
  }

  @override
  String checksumMismatchFor(Object file) {
    return 'Checksum mismatch for $file';
  }

  @override
  String get aFileAlreadyExists => 'A file already exists';

  @override
  String get theExistingBackupChanged => 'The existing backup changed';

  @override
  String get invalidArchiveEntry => 'Invalid archive entry';

  @override
  String get unknownBackupFolder => 'Unknown backup folder';

  @override
  String get missingRestoreFolder => 'Missing restore folder';

  @override
  String get restoreFolderMismatch =>
      'Restore folder does not match the entry type';

  @override
  String get expectedOneLibraryJson => 'Expected one library JSON';

  @override
  String get invalidOrDuplicateRestoreDestination =>
      'Invalid or duplicate restore destination';

  @override
  String get linkedRestoreFolder => 'Linked restore folder';

  @override
  String jsonImportStarted(Object file) {
    return 'JSON import started: $file';
  }

  @override
  String imageNotImported(Object reason) {
    return 'Image not imported: $reason';
  }

  @override
  String get detailImage => 'Image';

  @override
  String jsonImportFinished(Object file) {
    return 'JSON import finished: $file';
  }

  @override
  String get detailSavedTo => 'Saved to';

  @override
  String jsonImportFailed(Object file, Object reason) {
    return 'JSON import failed: $file, $reason';
  }

  @override
  String importedNotInLibrary(Object file) {
    return 'Imported, but not in the library yet: $file. Refresh to add it.';
  }

  @override
  String fileNotRestored(Object backup, Object file, Object reason) {
    return '$backup: could not restore $file, $reason';
  }

  @override
  String importFailed(Object file, Object reason) {
    return 'Import failed: $file, $reason';
  }

  @override
  String importBackupsTitle(Object count) {
    return 'Import $count backups?';
  }

  @override
  String importTitle(Object backups) {
    return 'Import $backups?';
  }

  @override
  String importAllTitle(Object backups) {
    return 'Import all $backups?';
  }

  @override
  String importAllConfirm(Object backups) {
    return '$backups will be imported into Tabletop Simulator.\n\nAre you sure?';
  }

  @override
  String get importButton => 'Import';

  @override
  String deleteBackupConfirm(Object file) {
    return 'Are you sure you want to delete this backup?\n\n$file';
  }

  @override
  String deleteSelectedConfirm(Object backups, Object warning) {
    return 'Delete $backups?\n\n$warning';
  }

  @override
  String deleteShownTitle(Object backups) {
    return 'Delete the $backups that the search and filters show?';
  }

  @override
  String deleteAllTitle(Object backups) {
    return 'Delete all $backups?';
  }

  @override
  String get continueLabel => 'Continue';

  @override
  String deleteAllConfirm(Object warning, Object backups) {
    return '$warning\n\nAre you sure you want to delete $backups?';
  }

  @override
  String get deleteForGood => 'Delete for good';

  @override
  String get deletedForGood =>
      'Backups are deleted for good, not moved to the trash. They can\'t be recovered.';

  @override
  String get bulkActionsLimitedHint =>
      'Bulk actions will apply only to the current selection because of search and/or filters';

  @override
  String get importAllBackups => 'Import all';

  @override
  String get deleteAllBackups => 'Delete all';

  @override
  String bulkActionsOf(Object shown, Object total) {
    return 'Bulk actions ($shown/$total)';
  }

  @override
  String get bulkActions => 'Bulk actions';

  @override
  String get importBackup => 'Import Backup';

  @override
  String filtersActive(Object count) {
    return 'Filters ($count)';
  }

  @override
  String get filters => 'Filters';

  @override
  String get clearAll => 'Clear all';

  @override
  String get folders => 'Folders';

  @override
  String foldersActive(Object count) {
    return 'Folders ($count)';
  }

  @override
  String get matchingMod => 'Matching mod';

  @override
  String matchingModActive(Object count) {
    return 'Matching mod ($count)';
  }

  @override
  String selectFolderForBackup(Object name) {
    return 'Select a folder to backup $name';
  }

  @override
  String backingUpName(Object name) {
    return 'Backing up $name';
  }

  @override
  String backupVerificationFor(Object name) {
    return 'Verifying backup for $name';
  }

  @override
  String get command => 'command';

  @override
  String get controlButton => 'control button';

  @override
  String backupsHelp(Object key) {
    return '• Left-click a backup to see what\'s inside and actions\n• Right-click a backup to see the actions here\n• Left-click while holding $key to select multiple backups\n• A green icon means that the mod, save or saved object is in your library\n• Bulk actions are affected by search and filters';
  }

  @override
  String get selectNewFolder => 'Select new folder';

  @override
  String get replace => 'Replace';

  @override
  String get keepMyNewerFile => 'Keep my newer file';

  @override
  String get useTheBackupsFile => 'Use the backup\'s file';

  @override
  String get askEachTime => 'Ask each time';

  @override
  String skipImported(Object count) {
    return 'Skip backups that are already imported ($count)';
  }

  @override
  String get newerFileQuestion =>
      'If your JSON file is newer than the one in the backup:';

  @override
  String get allAlreadyImported => 'All of them are already imported.';

  @override
  String get assetsImportedEitherWay =>
      'The asset files are imported either way.';

  @override
  String get selectFolder => 'Select folder';

  @override
  String jsonFilepath(Object file) {
    return 'JSON filepath: $file';
  }

  @override
  String get selectJson => 'Select JSON';

  @override
  String imageFilepath(Object file) {
    return 'Image filepath: $file';
  }

  @override
  String get clearSelection => 'Clear selection';

  @override
  String get selectImageOptional => 'Select Image (Optional)';

  @override
  String savedAsPng(Object file) {
    return 'Will be saved as: $file.png';
  }

  @override
  String get typeField => 'Type:';

  @override
  String importTo(Object folder) {
    return 'Import to: $folder';
  }

  @override
  String get conflictTitle => 'Backup is older than your current file';

  @override
  String conflictQuestion(Object file) {
    return 'The backup for \"$file\" contains an older version of the file than the one you currently have.\n\nChoose which file to keep:';
  }

  @override
  String get notAvailable => 'N/A';

  @override
  String conflictCurrentFile(Object date, Object assets) {
    return 'Your current file: $date\n$assets asset files';
  }

  @override
  String conflictBackupFile(Object date, Object assets) {
    return 'Backup file: $date\n$assets asset files';
  }

  @override
  String get conflictAssetsNote =>
      'Either way, the asset files from the backup will be imported — only the JSON file is affected by your choice.';

  @override
  String get useBackupJsonFile => 'Use backup JSON file';

  @override
  String get keepCurrentJsonFile => 'Keep current JSON file';

  @override
  String get renameOldBackupsIntro =>
      'Rename mod backups created by TTS Mod Vault versions 1.0.0 - 1.1.0 to match backup naming format in 1.2.0 to work with Backup State feature';

  @override
  String get renameOldBackupsHelp =>
      'TTS Mod Vault versions 1.0.0 - 1.1.0 used a mod backup name format that did not fully match the one used by TTS Mod Backup.\n\nIn version 1.2.0 the Backup State feature has been added and made to work with mod backups created by TTS Mod Backup.\nThis tool can rename mod backups made with TTS Mod Vault 1.0.0 - 1.1.0 to use the new mod backup name format and therefore work with the new Backup State feature.\n\nNote that this applies only to backups of mods and no other types (saves & saved objects)!\nIf you find any issue where the new format does not match what TTS Mod Backup would have created, please let me know (Help -> Help & Feedback).\nApologies for any inconvenience this may have caused, and thank you for your understanding.';

  @override
  String get currentName => 'Current Name';

  @override
  String get fixedName => 'Fixed Name';

  @override
  String get backupFolderMissing =>
      'Set your backups folder in Settings first!';

  @override
  String get allFilesAreCorrectlyNamed => 'All files are correctly named!';

  @override
  String get selectAll => 'Select All';

  @override
  String get deselectAll => 'Deselect All';

  @override
  String selectedOf(Object count, Object total) {
    return '$count of $total selected';
  }

  @override
  String get renameOldBackupsAfter =>
      'Data will be refreshed after renaming files.\nIf a file under new name already exists it will be skipped.';

  @override
  String get selectFilesToRename => 'Select files to rename';

  @override
  String get backupStateHint =>
      'Set a backup folder in Settings to show backup state after a restart or data refresh\nOr disable Backup State feature in Settings to hide this warning';

  @override
  String get confirm => 'Confirm';

  @override
  String backupEntryTitle(Object name) {
    return 'Backup $name';
  }

  @override
  String get backupLocation => 'Backup location:';

  @override
  String get replaceExisting => 'Replace existing';

  @override
  String get downloadMissingAssetsFirst => 'Download missing assets first';

  @override
  String get afterBackup => 'After backup:';

  @override
  String get setAsDefaultBackupFolder => 'Set as default backup folder';

  @override
  String get defaultFolderHint =>
      'After the backup finishes, this folder will be saved as your default backup folder and a full data reload will run.';

  @override
  String backupTo(Object folder) {
    return 'Backup to: $folder';
  }

  @override
  String get noFolderSelected => '(select folder)';

  @override
  String get backupAlreadyExists => 'Backup already exists';

  @override
  String replaceUnknownBackup(Object path) {
    return 'Replace this file? It can hold assets that are no longer on this computer.\n\n$path';
  }

  @override
  String get keepIt => 'Keep it';

  @override
  String get noBackupsFound => 'No backups found';

  @override
  String get imported => 'Imported';

  @override
  String get notImported => 'Not imported';

  @override
  String backupSummary(Object status, Object size, Object assets, Object date) {
    return '$status\n$size\n$assets asset files\n$date';
  }

  @override
  String get selectABackup => 'Select a backup';

  @override
  String countSelected(Object items) {
    return '$items selected';
  }

  @override
  String backupUnreadable(Object reason) {
    return 'This backup can\'t be read: $reason';
  }

  @override
  String get readingTheBackup => 'Reading the backup...';

  @override
  String get backupEmpty => 'There are no files in this backup';

  @override
  String get noFilesMatchTheSearch => 'No files match the search';

  @override
  String get backupOfOlderVersion => 'Older backup of an imported mod';

  @override
  String get importedFitsSeveralEntries => 'Imported, fits several entries';

  @override
  String folderName(Object folder) {
    return 'Folder: $folder';
  }

  @override
  String goToEntry(Object type) {
    return 'Go to $type';
  }

  @override
  String get searchFiles => 'Search files';

  @override
  String get other => 'Other';

  @override
  String actionCancelled(Object action, Object result) {
    return '$action cancelled: $result';
  }

  @override
  String actionFinished(Object action, Object result) {
    return '$action finished: $result';
  }

  @override
  String actionFailedFor(Object action, Object name, Object reason) {
    return '$action failed for $name: $reason';
  }

  @override
  String fileCountsMayBeOld(Object reason) {
    return 'The file counts of other mods may be old, refresh the library: $reason';
  }

  @override
  String bulkDownloadStarted(Object mods) {
    return 'Bulk download started: $mods';
  }

  @override
  String get bulkDownload => 'Bulk download';

  @override
  String downloadingEntry(Object name, Object current, Object total) {
    return 'Downloading \"$name\" ($current/$total)';
  }

  @override
  String doneOf(Object count, Object mods) {
    return '$count of $mods done';
  }

  @override
  String countDownloaded(Object items) {
    return '$items downloaded';
  }

  @override
  String countFailed(Object items) {
    return '$items failed';
  }

  @override
  String preparingBackupsForAll(Object types) {
    return 'Preparing backups for all $types';
  }

  @override
  String bulkBackupStarted(Object mods) {
    return 'Bulk backup started: $mods';
  }

  @override
  String get bulkBackup => 'Bulk backup';

  @override
  String backingUpEntry(Object name, Object current, Object total) {
    return 'Backing up \"$name\" ($current/$total)';
  }

  @override
  String deletingAssetsOfEntry(Object name, Object current, Object total) {
    return 'Deleting assets for \"$name\" ($current/$total)';
  }

  @override
  String backedUpOf(Object count, Object mods) {
    return '$count of $mods backed up';
  }

  @override
  String countKept(Object items) {
    return '$items kept';
  }

  @override
  String countDeleted(Object items) {
    return '$items deleted';
  }

  @override
  String keptFoundBackup(Object name) {
    return '$name: kept a backup that was found in its place. No backup was made and no local files were deleted.';
  }

  @override
  String bulkDownloadAndBackupStarted(Object mods) {
    return 'Bulk download and backup started: $mods';
  }

  @override
  String get bulkDownloadAndBackup => 'Bulk download and backup';

  @override
  String downloadAndBackupEntry(Object name, Object current, Object total) {
    return 'Downloading & backing up \"$name\" ($current/$total)';
  }

  @override
  String bulkAssetDeletionStarted(Object mods) {
    return 'Bulk asset deletion started: $mods';
  }

  @override
  String get bulkAssetDeletion => 'Bulk asset deletion';

  @override
  String deletedOf(Object files, Object mods) {
    return '$files of $mods deleted';
  }

  @override
  String bulkUrlCheckStarted(Object mods) {
    return 'Bulk URL check started: $mods';
  }

  @override
  String get checkingUrls => 'Checking URLs...';

  @override
  String checkingUrlsOfEntry(Object name, Object current, Object total) {
    return 'Checking URLs for \"$name\" ($current/$total)';
  }

  @override
  String get bulkUrlCheck => 'Bulk URL check';

  @override
  String checkedOf(Object count, Object mods) {
    return '$count of $mods checked';
  }

  @override
  String countWithProblems(Object count) {
    return '$count with problems';
  }

  @override
  String bulkUrlUpdateStarted(Object mods) {
    return 'Bulk URL update started: $mods';
  }

  @override
  String updatingUrlsOfEntry(Object name, Object current, Object total) {
    return 'Updating URLs for \"$name\" ($current/$total)';
  }

  @override
  String get bulkUrlUpdate => 'Bulk URL update';

  @override
  String changedOf(Object count, Object mods) {
    return '$count of $mods changed';
  }

  @override
  String countNotRenamed(Object items) {
    return '$items not renamed';
  }

  @override
  String bulkUrlUpdateStopped(Object name, Object reason, Object mods) {
    return 'Bulk URL update stopped at $name: $reason, $mods changed before';
  }

  @override
  String get checkingForModUpdates => 'Checking for mod updates...';

  @override
  String bulkModUpdateStarted(Object mods) {
    return 'Bulk mod update started: $mods';
  }

  @override
  String updatingEntry(Object name, Object current, Object total) {
    return 'Updating \"$name\" ($current/$total)';
  }

  @override
  String get bulkModUpdate => 'Bulk mod update';

  @override
  String countUpdated(Object items) {
    return '$items updated';
  }

  @override
  String countUpToDate(Object count) {
    return '$count already up to date';
  }

  @override
  String get importingBackups => 'Importing backups';

  @override
  String importStartedTitle(Object file) {
    return 'Import of $file';
  }

  @override
  String importSeveralTitle(Object count) {
    return 'Import of $count backups';
  }

  @override
  String actionStarted(Object action) {
    return '$action started';
  }

  @override
  String importingEntry(Object file, Object current, Object total) {
    return 'Importing \"$file\" ($current/$total)';
  }

  @override
  String countCancelled(Object items) {
    return '$items cancelled';
  }

  @override
  String countComplete(Object count) {
    return '$count complete';
  }

  @override
  String countRestored(Object items) {
    return '$items restored';
  }

  @override
  String get withFailures => 'with failures';

  @override
  String countWithFailures(Object count) {
    return '$count with failures';
  }

  @override
  String deletionTitle(Object backups) {
    return 'Deletion of $backups';
  }

  @override
  String get deletingBackups => 'Deleting backups';

  @override
  String deletingEntry(Object file, Object current, Object total) {
    return 'Deleting \"$file\" ($current/$total)';
  }

  @override
  String get cancellingDeletionOfBackups => 'Cancelling deletion of backups';

  @override
  String cancellingUrlCheckForAll(Object types) {
    return 'Cancelling URL check for all $types';
  }

  @override
  String cancellingDownloadOfAll(Object types) {
    return 'Cancelling download of all $types';
  }

  @override
  String get cancellingImportingBackups => 'Cancelling importing backups';

  @override
  String cancellingBackupOfAll(Object types) {
    return 'Cancelling backup of all $types';
  }

  @override
  String cancellingUrlUpdateForAll(Object types) {
    return 'Cancelling URL update for all $types';
  }

  @override
  String cancellingDownloadBackupOfAll(Object types) {
    return 'Cancelling download & backup of all $types';
  }

  @override
  String get cancellingUpdatingMods => 'Cancelling updating mods';

  @override
  String cancellingAssetDeletionForAll(Object types) {
    return 'Cancelling asset deletion for all $types';
  }

  @override
  String get skip => 'Skip';

  @override
  String get replaceIfOutOfDate => 'Replace if out of date';

  @override
  String get none => 'None';

  @override
  String get deleteNonSharedAssets => 'Delete non-shared assets';

  @override
  String get deleteAllAssets => 'Delete all assets';

  @override
  String bulkActionsPart(Object part) {
    return 'Bulk actions ($part)';
  }

  @override
  String get downloadAll => 'Download all';

  @override
  String get backupAll => 'Backup all';

  @override
  String get downloadBackupAll => 'Download & backup all';

  @override
  String get updateAllMods => 'Update all mods';

  @override
  String get workshopUpdateHint =>
      'Check for updates and download newer versions from Steam Workshop';

  @override
  String get forceUpdate => 'Force update';

  @override
  String get forceUpdateHint =>
      'Re-download all mods even if already up to date';

  @override
  String get workshopUpdateWarning =>
      'This feature has been tested with various mods, however it\'s recommended to let\nTabletop Simulator handle updates for subscribed mods to avoid unexpected issues.';

  @override
  String get checkForAllInvalidUrls => 'Check for all invalid URLs';

  @override
  String get checkAllUrlsConfirm =>
      'This checks every asset URL across all listed mods with a network request per asset, which may take a while.\n\nContinue?';

  @override
  String get updateAllUrls => 'Update all URLs';

  @override
  String verifyingBackupProgress(Object current, Object total) {
    return 'Verifying backup ($current/$total)';
  }

  @override
  String get cancelAll => 'Cancel all';

  @override
  String get ifBackupAlreadyExists => 'If backup already exists:';

  @override
  String get defaultFolderHintBulk =>
      'After the backups finish, this folder will be saved as your default backup folder and a full data reload will run.';

  @override
  String saveNewBackupsTo(Object folder) {
    return 'Save new backups to: $folder';
  }

  @override
  String get sharedAssets => 'Shared assets:';

  @override
  String get updateCancelled => 'Update Cancelled';

  @override
  String get updateComplete => 'Update Complete';

  @override
  String get updatedTitle => 'Updated';

  @override
  String get upToDateTitle => 'Already Up to Date';

  @override
  String get failedTitle => 'Failed';

  @override
  String get upToDateSummary => 'Up to Date';

  @override
  String get urlCheckCancelled => 'URL Check Cancelled';

  @override
  String get urlCheckIncomplete =>
      'URL Check Complete with Unreachable Domains';

  @override
  String get urlCheckComplete => 'URL Check Complete';

  @override
  String get noIssuesInCompletedChecks =>
      'No issues found in completed checks.';

  @override
  String get allUrlsAreValid => 'All URLs are valid';

  @override
  String get copyAllInvalidUrls => 'Copy all invalid URLs';

  @override
  String get modsWithInvalidUrls => 'Mods with invalid URLs';

  @override
  String get invalidUrls => 'Invalid URLs';

  @override
  String get unreachableDomains => 'Unreachable domains';

  @override
  String get modsChecked => 'Mods checked';

  @override
  String invalidAndUnreachable(
    Object name,
    Object invalid,
    Object unreachable,
  ) {
    return '$name ($invalid invalid, $unreachable unreachable)';
  }

  @override
  String get startingDownload => 'Starting download';

  @override
  String downloadStarted(Object name) {
    return 'Download started: $name';
  }

  @override
  String andFailed(Object count) {
    return ', $count failed';
  }

  @override
  String downloadedCounts(Object files, Object failed) {
    return '$files downloaded$failed';
  }

  @override
  String modDownloadCancelled(Object name, Object counts) {
    return 'Download cancelled: $name, $counts';
  }

  @override
  String modDownloadFinished(Object name, Object counts) {
    return 'Download finished: $name, $counts';
  }

  @override
  String assetNotDownloaded(Object entry, Object file, Object reason) {
    return '$entry$file not downloaded, $reason';
  }

  @override
  String get detailUrl => 'URL';

  @override
  String downloadingType(Object type) {
    return 'Downloading $type';
  }

  @override
  String downloadingTypeProgress(Object type, Object current, Object total) {
    return 'Downloading $type $current/$total';
  }

  @override
  String get serverSentWebPage =>
      'the server sent a web page instead of the file';

  @override
  String checkedDomainsNone(Object total) {
    return 'Checked 0/$total domains';
  }

  @override
  String checkedDomains(Object current, Object total) {
    return 'Checked $current/$total domains';
  }

  @override
  String checkedResourcesNone(Object total) {
    return 'Checked 0/$total resources';
  }

  @override
  String checkedResources(Object current, Object total) {
    return 'Checked $current/$total resources';
  }

  @override
  String urlCheckOfEntryCancelled(Object name) {
    return 'URL check cancelled: $name';
  }

  @override
  String urlCheckStarted(Object name) {
    return 'URL check started: $name';
  }

  @override
  String checkedUrlsNone(Object total) {
    return 'Checked 0/$total URLs';
  }

  @override
  String checkedUrls(Object current, Object total) {
    return 'Checked $current/$total URLs';
  }

  @override
  String get detailInvalid => 'Invalid';

  @override
  String get detailUnreachable => 'Unreachable';

  @override
  String urlCheckOfEntryFinished(Object name) {
    return 'URL check finished: $name, no invalid URLs';
  }

  @override
  String get noModsSelected => 'No mods selected';

  @override
  String modUpdateStarted(Object mods) {
    return 'Mod update started: $mods';
  }

  @override
  String updatingMod(Object name) {
    return 'Updating $name';
  }

  @override
  String get updatingMods => 'Updating mods';

  @override
  String updatedNotInLibrary(Object name) {
    return 'Updated, but not in the library yet: $name';
  }

  @override
  String modNotUpdated(Object name, Object reason) {
    return 'Mod not updated: $name, $reason';
  }

  @override
  String updatingModsProgress(Object current, Object total) {
    return 'Updating mods $current/$total';
  }

  @override
  String updatedModsOf(Object count, Object total) {
    return 'Updated $count of $total mods';
  }

  @override
  String andUpToDate(Object count) {
    return ' ($count already up to date)';
  }

  @override
  String get oneModUpToDate => 'Mod is already up to date';

  @override
  String get allModsUpToDate => 'All mods are already up to date';

  @override
  String updatedMod(Object name) {
    return 'Updated $name';
  }

  @override
  String andFailedList(Object reasons) {
    return '\n\nFailed:\n$reasons';
  }

  @override
  String modUpToDate(Object name) {
    return 'Already up to date: $name';
  }

  @override
  String get noModIdsProvided => 'No mod IDs provided';

  @override
  String workshopDownloadStarted(Object mods) {
    return 'Workshop download started: $mods';
  }

  @override
  String get downloadingMods => 'Downloading mods';

  @override
  String get notDownloaded => 'not downloaded';

  @override
  String workshopMod(Object id, Object reason) {
    return 'Workshop mod $id: $reason';
  }

  @override
  String downloadingModsProgress(Object current, Object total) {
    return 'Downloading mods $current/$total';
  }

  @override
  String workshopDownloadFinished(Object count, Object mods) {
    return 'Workshop download finished: $count of $mods downloaded';
  }

  @override
  String workshopDownloadFailed(Object reason) {
    return 'Workshop download failed: $reason';
  }

  @override
  String errorReason(Object error) {
    return 'Error: $error';
  }

  @override
  String get cancellingDownloads => 'Cancelling downloads';

  @override
  String get downloadResults => 'Download Results';

  @override
  String get copy => 'Copy';

  @override
  String get downloadCheckResults => 'Download check results';

  @override
  String get domainsUnreachable => 'Domains unreachable';

  @override
  String get domainsUnreachableHelp =>
      'These domains could not be reached from the current network. Their resources were not marked invalid.';

  @override
  String get invalidResources => 'Invalid resources';

  @override
  String get invalidResourcesHelp =>
      'The domains are reachable, but these resource URLs are invalid.';

  @override
  String get domainReachabilityResults => 'Domain reachability results';

  @override
  String get noDomainsFound => 'No domains were found in Mods or Saves.';

  @override
  String reachabilitySummary(
    Object reachable,
    Object unreachable,
    Object total,
  ) {
    return '$reachable reachable, $unreachable unreachable ($total total)';
  }

  @override
  String get reachable => 'Reachable';

  @override
  String get unreachable => 'Unreachable';

  @override
  String get downloadCancelled => 'Download cancelled';

  @override
  String get cleanupStillRuns =>
      ' The selected cleanup will still run for archived files.';

  @override
  String backupAfterCancelQuestion(Object name, Object cleanup) {
    return 'Back up the files available for \"$name\"? Missing files will be left out.$cleanup';
  }

  @override
  String get stop => 'Stop';

  @override
  String get backUpAvailableFiles => 'Back up available files';

  @override
  String get cancellingUrlCheck => 'Cancelling URL check';

  @override
  String invalidUrlsOf(Object count) {
    return 'Invalid URLs: $count';
  }

  @override
  String get noInvalidUrlsReachable =>
      'No invalid URLs found on reachable domains';

  @override
  String get noInvalidUrlsCancelled =>
      'No invalid URLs found before cancelling';

  @override
  String domainsUnreachableOf(Object count) {
    return 'Domains unreachable: $count';
  }

  @override
  String get reCheck => 'Re-check';

  @override
  String get updateUrlsHelp =>
      'The Update URLs feature works by replacing the beginning of URLs, or even entire URLs, of \"Old prefix\" with \"New prefix\"\n\nYou can enter multiple old prefixes by separating them with the | pipe symbol\nIn Settings you can create Update URLs presets which will then be available here\n\nUsing single old prefix:\n• Old prefix: http://pastebin.com/raw.php?i=\n• New prefix: https://pastebin.com/raw/\n\nIf your mod contains: http://pastebin.com/raw.php?i=1234, http://pastebin.com/raw.php?i=example\nThey will be updated to: https://pastebin.com/raw/1234, https://pastebin.com/raw/example\n\nUsing multiple old prefixes:\n• Old prefixes: http://pastebin.com/raw.php?i=|http://pastebin.com/raw/|http://pastebin.com/\n• New prefix: https://pastebin.com/raw/\n\nIf your mod contains: http://pastebin.com/raw.php?i=abcd, http://pastebin.com/raw/5678, http://pastebin.com/example2\nThey will be updated to: https://pastebin.com/raw/abcd, https://pastebin.com/raw/5678, https://pastebin.com/raw/example2';

  @override
  String get updateUrlsInstruction =>
      'You can enter multiple old prefixes by separating them with the | pipe symbol\n\nFor example: http://pastebin.com/raw.php?i=|http://pastebin.com/raw/|http://pastebin.com/\nThere must be exactly one new prefix, for example: https://pastebin.com/raw/';

  @override
  String get missing => 'Missing';

  @override
  String get complete => 'Complete';

  @override
  String get recentlyUpdated => 'Recently updated';

  @override
  String get missingAssets => 'Missing assets';

  @override
  String get loading => 'Loading';

  @override
  String get loadingTheLibrary => 'Loading the library';

  @override
  String couldNotClearTheCache(Object error) {
    return 'Could not clear the cache: $error';
  }

  @override
  String couldNotLoadBackups(Object error) {
    return 'Could not load backups: $error';
  }

  @override
  String libraryNotLoaded(Object reason) {
    return 'Library not loaded: $reason';
  }

  @override
  String libraryLoaded(Object counts) {
    return 'Library loaded: $counts';
  }

  @override
  String andSkipped(Object count) {
    return ', $count skipped';
  }

  @override
  String libraryPartiallyLoaded(Object counts, Object skipped) {
    return 'Library partially loaded: $counts$skipped';
  }

  @override
  String get detailProblems => 'Problems';

  @override
  String get detailSkipped => 'Skipped';

  @override
  String get refreshToRetryIndexing => 'Refresh to retry indexing';

  @override
  String notSavedAsMod(Object name, Object reason) {
    return 'Not saved as mod: $name, $reason';
  }

  @override
  String get detailFolder => 'Folder';

  @override
  String get fileNameInvalid => 'the file name is not valid';

  @override
  String jsonExistsInFolder(Object file) {
    return '$file.json already exists in the folder';
  }

  @override
  String imageNotCopied(Object name, Object reason) {
    return 'Image not copied: $name, $reason';
  }

  @override
  String savedNotInLibrary(Object name) {
    return 'Saved, but not in the library yet: $name. Refresh to add it.';
  }

  @override
  String savedAsMod(Object name) {
    return 'Saved as mod: $name';
  }

  @override
  String entryDeleted(Object type, Object name) {
    return 'Deleted $type: $name';
  }

  @override
  String fileNotRenamed(Object name, Object file, Object reason) {
    return '$name: $file not renamed, $reason';
  }

  @override
  String get urlsChangedFileIncomplete =>
      'URLs changed, but the file is not complete';

  @override
  String get urlsNotUpdatedFileIncomplete =>
      'URLs not updated, the file is not complete';

  @override
  String urlReplaced(Object name) {
    return 'URL replaced: $name';
  }

  @override
  String get detailOldUrl => 'Old URL';

  @override
  String get detailNewUrl => 'New URL';

  @override
  String urlNotReplaced(Object name, Object reason) {
    return 'URL not replaced: $name, $reason';
  }

  @override
  String entryHasNoName(Object name) {
    return 'Not renamed: $name has no \"SaveName\" to change';
  }

  @override
  String backupNotRenamed(Object backup, Object name) {
    return 'Backup not renamed: $backup. It is missing, in use, or the new name is taken, and may no longer match $name.';
  }

  @override
  String entryRenamed(Object name, Object newName) {
    return 'Renamed: $name is now $newName';
  }

  @override
  String entryNotRenamed(Object name, Object reason) {
    return 'Not renamed: $name, $reason';
  }

  @override
  String urlUpdateStarted(Object name) {
    return 'URL update started: $name';
  }

  @override
  String urlsNotUpdated(Object name, Object reason) {
    return 'URLs not updated: $name, $reason';
  }

  @override
  String urlUpdateNothingToChange(Object name) {
    return 'URL update finished: $name, nothing to change';
  }

  @override
  String urlUpdateFinishedNotRenamed(Object name, Object files) {
    return 'URL update finished: $name, $files not renamed';
  }

  @override
  String urlUpdateFinished(Object name) {
    return 'URL update finished: $name';
  }

  @override
  String get expectedACompleteJsonObject => 'Expected a complete JSON object';

  @override
  String bytesRead(Object count, Object total) {
    return 'Only $count of $total bytes read';
  }

  @override
  String couldNotRecoverWorkshopFile(Object error) {
    return 'Could not recover Workshop file: $error';
  }

  @override
  String incompleteScanOf(Object folder, Object error) {
    return 'Incomplete scan of $folder: $error';
  }

  @override
  String get libraryFolderUnavailable => 'Library folder unavailable';

  @override
  String get listingItemsToLoad => 'Creating lists of items to load';

  @override
  String get emptyEntryDefinition => 'Empty entry definition';

  @override
  String get couldNotReadEntryMetadata => 'Could not read entry metadata';

  @override
  String loadingAllCounts(Object mods, Object saves, Object savedObjects) {
    return 'Loading $mods mods, $saves saves and $savedObjects saved objects';
  }

  @override
  String loadingModsAndSaves(Object mods, Object saves) {
    return 'Loading $mods mods and $saves saves';
  }

  @override
  String get loadingExistingAssetFiles => 'Loading existing asset files';

  @override
  String get modSingular => 'mod';

  @override
  String get saveSingular => 'save';

  @override
  String get savedObjectSingular => 'saved object';

  @override
  String get modsTitle => 'Mods';

  @override
  String get savesTitle => 'Saves';

  @override
  String get savedObjectsGroup => 'Saved objects';

  @override
  String get modPlural => 'mods';

  @override
  String get savePlural => 'saves';

  @override
  String get savedObjectPlural => 'saved objects';

  @override
  String get backupButton => 'Backup';

  @override
  String get viewImages => 'View Images';

  @override
  String get checkForInvalidUrls => 'Check for invalid URLs';

  @override
  String get copyMissingUrls => 'Copy missing URLs';

  @override
  String get noMissingAssetsFound => 'No missing assets found';

  @override
  String get deleteAssetFiles => 'Delete asset files';

  @override
  String sharedAssetsKept(Object entries) {
    return '\n\nAssets shared with other $entries will NOT be deleted.';
  }

  @override
  String get updateUrls => 'Update URLs';

  @override
  String get onlySharedAssets =>
      'All assets are shared with other mods. Check the box below to delete them anyway.';

  @override
  String get thisActionCannotBeUndone => 'This action cannot be undone.';

  @override
  String get sharedAssetsDetails => 'Shared Assets Details';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get copyAll => 'Copy All';

  @override
  String get all => 'All';

  @override
  String get downloaded => 'Downloaded';

  @override
  String selectEntry(Object type) {
    return 'Select a $type';
  }

  @override
  String get search => 'Search';

  @override
  String get invalid => 'Invalid';

  @override
  String get showUrls => 'Show URLs';

  @override
  String get showThumbnails => 'Show thumbnails';

  @override
  String get audioHidden => 'hidden';

  @override
  String get audioShown => 'shown';

  @override
  String audioUsesGlobal(Object state) {
    return 'Using global setting ($state)';
  }

  @override
  String get overrideShowAudioAssets => 'Override: Show audio assets';

  @override
  String get overrideHideAudioAssets => 'Override: Hide audio assets';

  @override
  String get useGlobalSetting => 'Use global setting';

  @override
  String get showAudio => 'Show audio';

  @override
  String get hideAudio => 'Hide audio';

  @override
  String audioSettingNotSaved(Object name, Object reason) {
    return 'Audio setting not saved: $name, $reason';
  }

  @override
  String downloadMissingOfType(Object type) {
    return 'Download all missing $type';
  }

  @override
  String get pleaseEnterAValidName => 'Please enter a valid name';

  @override
  String renameEntry(Object type) {
    return 'Rename $type';
  }

  @override
  String get renameHint =>
      'Updates the \"SaveName\" inside the JSON file. The JSON file name is not changed.';

  @override
  String get name => 'Name';

  @override
  String renameBackupToo(Object type) {
    return 'Rename the backup file to keep it matching this $type';
  }

  @override
  String get renameButton => 'Rename';

  @override
  String get currentUrl => 'Current URL:';

  @override
  String get newUrl => 'New URL:';

  @override
  String get enterNewUrl => 'Enter new URL';

  @override
  String get renameExistingFile => 'Rename existing file';

  @override
  String editsJsonFile(Object type) {
    return 'This action will edit your $type JSON file';
  }

  @override
  String get apply => 'Apply';

  @override
  String get saveAsMod => 'Save as Mod';

  @override
  String get saveAsModHint =>
      'Copies this save\'s file and image into the selected folder so it appears as a mod.\nThe original save is kept.';

  @override
  String get fileName => 'File name';

  @override
  String saveToFolder(Object folder) {
    return 'Save to: $folder';
  }

  @override
  String get pleaseEnterAValidFileName => 'Please enter a valid file name';

  @override
  String get hideExample => 'Hide example';

  @override
  String get showExample => 'Show example';

  @override
  String get copyPipeSymbolToClipboard => 'Copy | pipe symbol to clipboard';

  @override
  String get oldPrefix => 'Old prefix';

  @override
  String get newPrefix => 'New prefix';

  @override
  String get renameExistingAssetFiles => 'Rename existing asset files';

  @override
  String editsJsonFiles(Object type) {
    return 'This action will edit your $type JSON files';
  }

  @override
  String get statusFilter => 'Status';

  @override
  String get typeFilter => 'Type';

  @override
  String get assets => 'Assets';

  @override
  String assetsActive(Object count) {
    return 'Assets ($count)';
  }

  @override
  String get noFoldersAvailable => 'No folders available';

  @override
  String get backups => 'Backups';

  @override
  String backupsActive(Object count) {
    return 'Backups ($count)';
  }

  @override
  String assetsDownloadedSomeInvalid(Object count) {
    return 'All available assets downloaded\n$count invalid resource URL(s)';
  }

  @override
  String get allAssetsDownloaded => 'All assets downloaded';

  @override
  String get audioAlwaysHiddenCard => 'Override: hide audio assets';

  @override
  String backupCounts(Object inBackup, Object existing) {
    return '\n\nBackup asset files count: $inBackup\nExisting asset files count: $existing';
  }

  @override
  String backupDates(Object updated, Object backedUp, Object counts) {
    return 'Update: $updated\nBackup: $backedUp$counts';
  }

  @override
  String get openSteamWorkshopPage => 'Open Steam Workshop page';

  @override
  String get updateFromSteamWorkshop => 'Update from Steam Workshop';

  @override
  String get copyName => 'Copy Name';

  @override
  String get goToBackup => 'Go to Backup';

  @override
  String get openBackupInFileExplorer => 'Open Backup in File Explorer';

  @override
  String get copyBackupFilename => 'Copy Backup Filename';

  @override
  String get deleteBackup => 'Delete Backup';

  @override
  String get backupGone => 'The backup is no longer there';

  @override
  String get finishActionFirst =>
      'Finish your current action before viewing images';

  @override
  String get updateMod => 'Update mod';

  @override
  String get workshopUpdateHintOne =>
      'Check for updates and download newer version from Steam Workshop';

  @override
  String get forceUpdateHintOne => 'Re-download mod even if already up to date';

  @override
  String deleteEntryConfirm(Object name) {
    return 'Are you sure you want to delete\n$name?';
  }

  @override
  String libraryPartlyLoadedNotice(Object count) {
    return 'Library partially loaded · $count skipped';
  }

  @override
  String get viewLoadIssues => 'View details';

  @override
  String get libraryLoadIssues => 'Library load issues';

  @override
  String modsHelp(Object type, Object key, Object types) {
    return '• Left-click a $type to see assets and actions\n• Right-click a $type to see additional actions\n• Left-click while holding $key to select multiple $types\n• Hovering over the backup icon on $types shows times and file count mismatches\n• Hovering over the Mods/Saves selector shows the number of Mods and Saves\n• Bulk actions are affected by search and filters';
  }

  @override
  String get savedObjectsTitle => 'Saved Objects';

  @override
  String entriesSelected(Object count, Object types) {
    return '$count $types selected';
  }

  @override
  String get downloadBackup => 'Download & Backup';

  @override
  String get updateMods => 'Update mods';

  @override
  String get deleteAssets => 'Delete assets';

  @override
  String get checkSelectedUrlsConfirm =>
      'This checks every asset URL across all selected mods with a network request per asset, which may take a while.\n\nContinue?';

  @override
  String get accessDenied => 'access denied';

  @override
  String get notFound => 'not found';

  @override
  String get tooManyRequests => 'too many requests';

  @override
  String get serverError => 'server error';

  @override
  String httpCode(Object code) {
    return 'HTTP $code';
  }

  @override
  String httpCodeMeaning(Object code, Object meaning) {
    return 'HTTP $code, $meaning';
  }

  @override
  String get serverTooSlow => 'the server took too long to answer';

  @override
  String get serverUnreachable => 'could not connect to the server';

  @override
  String get theServerIsNotTrusted => 'the server is not trusted';

  @override
  String get statusCancelled => 'cancelled';

  @override
  String get theDownloadFailed => 'the download failed';

  @override
  String get info => 'Info';

  @override
  String get success => 'Success';

  @override
  String get warning => 'Warning';

  @override
  String get error => 'Error';

  @override
  String get detailJson => 'JSON';

  @override
  String get detailMod => 'Mod';

  @override
  String get copyDetails => 'Copy details';

  @override
  String noLogFile(Object path) {
    return 'There is no log file at $path';
  }

  @override
  String get closeTheLog => 'Close the log';

  @override
  String get openTheLog => 'Open the log';

  @override
  String get log => 'Log';

  @override
  String get copyWhatIsShown => 'Copy what is shown';

  @override
  String get clearLogHint => 'Clear the panel. The log file stays.';

  @override
  String get openTheLogFile => 'Open the log file';

  @override
  String get filter => 'Filter';

  @override
  String get clearTheFilter => 'Clear the filter';

  @override
  String get nothingMatchesTheFilters => 'Nothing matches the filters';

  @override
  String get nothingYet => 'Nothing yet';

  @override
  String get copiedTheDetails => 'Copied the details';

  @override
  String notInLibraryAnymore(Object name) {
    return '$name is no longer in the library';
  }

  @override
  String get jumpToLatest => 'Jump to latest';

  @override
  String get invalidBackupsFolder => 'Invalid Backups folder';

  @override
  String get edit => 'Edit';

  @override
  String get add => 'Add';

  @override
  String get save => 'Save';

  @override
  String get interfaceSettings => 'Interface';

  @override
  String get networkSettings => 'Network';

  @override
  String get featureSettings => 'Features';

  @override
  String get updateUrlsPresets => 'Update URLs Presets';

  @override
  String couldNotSaveSettings(Object error) {
    return 'Could not save settings: $error';
  }

  @override
  String get fontSizeInvalid => 'Please enter a number between 1 and 99';

  @override
  String get resetToDefaults => 'Reset to defaults';

  @override
  String get modsFolder => 'Mods Folder';

  @override
  String get subfoldersIncluded =>
      'All subfolders of the chosen folder are included\nData will be refreshed if saving changes to a folder';

  @override
  String get select => 'Select';

  @override
  String get savesFolder => 'Saves Folder';

  @override
  String get allowCustomSavesFolderPath => 'Allow custom Saves folder path';

  @override
  String get customSavesFolderHint =>
      'When enabled, the Saves folder is not required to be named \"Saves\"';

  @override
  String get backupsFolder => 'Backups Folder';

  @override
  String get backupsFolderHint =>
      'Backup Folder is required for Backup State feature to work after a restart or data refresh\nSubfolders are searched for backups, but linked folders are not\nData will be refreshed if saving changes to a folder';

  @override
  String get reset => 'Reset';

  @override
  String get excludedSubfolders => 'Excluded subfolders';

  @override
  String get excludedSubfoldersHint =>
      'Subfolders inside Mods, Saves, and Saved Objects listed here will not be processed\nThe library refreshes when you save changes\nNames are case-sensitive';

  @override
  String get addSubfolderName => 'Add subfolder name';

  @override
  String get checkForUpdatesOnStart => 'Check for updates on start';

  @override
  String get showSavedObjects => 'Show Saved Objects';

  @override
  String get showSavedObjectsHint =>
      'Show Saved Objects next to Mods and Saves. The library refreshes when you save changes.';

  @override
  String get forceJsonName => 'Force JSON name in Backup filename';

  @override
  String get forceJsonNameHint =>
      'By default, the JSON filename is included in the Mod backup filename only if the JSON filename is a number.\nThis setting has no effect on backups of Saves and Saved Objects because they already always include the JSON filename.\n\nMod backup filenames example:\nJSON file name: 1234.json + Mod name: ExampleGame => Backup name: ExampleGame (1234).ttsmod\nJSON file name: test.json + Mod name: ExampleGame => Backup name: ExampleGame.ttsmod\n\nBy enabling this setting, the JSON filename will be included even if it\'s not a number.\nJSON file name: test.json + Mod name: ExampleGame => Backup name: ExampleGame (test).ttsmod\n\nAdditionally, when this setting is enabled and the tool tries to find a matching backup file, it will first try to find it\nby name containing the JSON filename (ExampleGame (test).ttsmod). If that fails, it will try to find it without\nthe JSON filename (ExampleGame.ttsmod).';

  @override
  String get showBackupState => 'Show Backup State';

  @override
  String get showBackupStateHint =>
      'Backups Folder is required to show Backup State after a restart or data refresh';

  @override
  String get excludeAudioAssets => 'Exclude audio assets';

  @override
  String get excludeAudioHint =>
      'When enabled, audio assets will not be available for download and backup unless modified on per-mod basis\nData will be refreshed after changing this setting';

  @override
  String get presetsSavedHint =>
      'Presets are saved when you press the \"Save\" button';

  @override
  String get addPreset => 'Add preset';

  @override
  String oldPrefixOf(Object prefix) {
    return 'Old prefix: $prefix';
  }

  @override
  String newPrefixOf(Object prefix) {
    return 'New prefix: $prefix';
  }

  @override
  String get modsAsList => 'Display mods as a list instead of grid';

  @override
  String get backupsAsList => 'Display backups as a list instead of grid';

  @override
  String get modNamesOnCards => 'Display mod names on grid cards';

  @override
  String get pdfThumbnails => 'Show PDF thumbnails instead of URLs';

  @override
  String get pdfThumbnailsHint =>
      'Sets the default view for the PDF section when a mod is opened\nYou can still toggle between URLs and thumbnails';

  @override
  String get defaultModSort => 'Default mod sort';

  @override
  String get defaultBackupSort => 'Default backup sort';

  @override
  String get assetUrlFontSize => 'Asset URL font size';

  @override
  String get fontSizeHelp =>
      'Range: 1-99 (up to 1 decimal place)\nDefault value: 12.0';

  @override
  String get numberOfConcurrentDownloads => 'Number of concurrent downloads';

  @override
  String get concurrentDownloadsHint =>
      'Lower the value if you experience working URLs failing to download when downloading from multiple URLs at once\nDefault value: 5';

  @override
  String get checkingDomains => 'Checking domains...';

  @override
  String get checkAllDomains => 'Check all Mods and Saves domains';

  @override
  String get checkAllDomainsHint =>
      'Checks every unique domain referenced by Mods and Saves, including excluded domains. Any HTTP response means the domain is reachable.';

  @override
  String get excludedDomains => 'Excluded domains';

  @override
  String get excludedDomainsHint =>
      'Domains listed here are excluded from asset downloads\nExample: imgur.com\nNames are case-sensitive';

  @override
  String get addDomainName => 'Add domain name';

  @override
  String get addPresetTitle => 'Add Preset';

  @override
  String get editPreset => 'Edit Preset';

  @override
  String get presetLabel => 'Preset Label';

  @override
  String get oldUrlPrefix => 'Old URL Prefix';

  @override
  String get newUrlPrefix => 'New URL Prefix';

  @override
  String sizeBytes(Object bytes) {
    return '$bytes B';
  }

  @override
  String get unitKilobytes => 'KB';

  @override
  String get unitMegabytes => 'MB';

  @override
  String sizeGigabytes(Object size) {
    return '$size GB';
  }

  @override
  String textCopied(Object text) {
    return '$text copied to clipboard';
  }

  @override
  String get selectLocalFolder => 'Select a folder on the local file system.';

  @override
  String libraryLoadFailed(Object error) {
    return 'Could not load the library.\n$error';
  }

  @override
  String get filesChangedDuringTheCopy => 'Files changed during the copy';

  @override
  String get notDownloadedFromIcloud => 'Not downloaded from iCloud';

  @override
  String get theCopyIsDifferent => 'The copy is different';

  @override
  String get anotherCopyOpen =>
      'Another copy of TTS Mod Vault is open. Close it first.';

  @override
  String get theFolderIsNotThere => 'The folder is not there';

  @override
  String variableNotSet(Object variable) {
    return '$variable is not set';
  }

  @override
  String downloadedModSuccessfully(Object name) {
    return 'Mod downloaded successfully: $name';
  }

  @override
  String get unknownError => 'Unknown error';

  @override
  String downloadedModsOf(Object count, Object total) {
    return 'Downloaded $count of $total mods successfully';
  }

  @override
  String get downloadedList => '\nSuccessfully downloaded:';

  @override
  String get failedList => '\nFailed:';

  @override
  String get enterModIds => 'Enter mod ID(s) separated by comma';

  @override
  String get incompleteWorkshopJson => 'Incomplete Workshop JSON';

  @override
  String get expectedARegularFile => 'Expected a regular file';

  @override
  String get workshopInstallUnresolved =>
      'Resolve previous Workshop installation before updating';

  @override
  String get workshopJsonNotReplaced =>
      'Windows could not replace Workshop JSON';

  @override
  String get invalidWorkshopId => 'Invalid Workshop ID';

  @override
  String workshopHttpError(Object code) {
    return 'Workshop returned HTTP $code';
  }

  @override
  String get notATabletopMod => 'Not an available Tabletop Simulator mod';

  @override
  String get workshopUpdateTimeUnavailable =>
      'Workshop update time unavailable';

  @override
  String get workshopFileUnavailable => 'Workshop file unavailable';

  @override
  String get notOnWorkshop => 'Mod is not available on the Workshop';

  @override
  String savedRefreshReason(Object reason) {
    return 'JSON saved. Refresh the library: $reason';
  }

  @override
  String get savedRefreshToFinish =>
      'JSON saved. Refresh the library to finish indexing.';

  @override
  String bsonDownloadFailed(Object url) {
    return 'Failed to download BSON from $url';
  }

  @override
  String get emptyWorkshopData => 'Empty Workshop data';

  @override
  String modCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mods',
      one: '1 mod',
    );
    return '$_temp0';
  }

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saves',
      one: '1 save',
    );
    return '$_temp0';
  }

  @override
  String savedObjectCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saved objects',
      one: '1 saved object',
    );
    return '$_temp0';
  }

  @override
  String fileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String folderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count folders',
      one: '1 folder',
    );
    return '$_temp0';
  }

  @override
  String assetFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count asset files',
      one: '1 asset file',
    );
    return '$_temp0';
  }

  @override
  String existingBackupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count existing backups',
      one: '1 existing backup',
    );
    return '$_temp0';
  }

  @override
  String deletionProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deletion problems',
      one: '1 deletion problem',
    );
    return '$_temp0';
  }

  @override
  String problemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problems',
      one: '1 problem',
    );
    return '$_temp0';
  }

  @override
  String invalidUrlCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invalid URLs',
      one: '1 invalid URL',
    );
    return '$_temp0';
  }

  @override
  String unreachableDomainCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unreachable domains',
      one: '1 unreachable domain',
    );
    return '$_temp0';
  }

  @override
  String backupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count backups',
      one: '1 backup',
    );
    return '$_temp0';
  }

  @override
  String missingFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count missing files',
      one: '1 missing file',
    );
    return '$_temp0';
  }

  @override
  String copiedMissingUrls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copied $count missing URLs to clipboard',
      one: 'Copied 1 missing URL to clipboard',
    );
    return '$_temp0';
  }

  @override
  String alsoDeleteShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Also delete $count shared assets',
      one: 'Also delete 1 shared asset',
    );
    return '$_temp0';
  }

  @override
  String newProblems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new problems',
      one: '1 new problem',
    );
    return '$_temp0';
  }

  @override
  String copiedLogEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copied $count log entries',
      one: 'Copied 1 log entry',
    );
    return '$_temp0';
  }

  @override
  String renameFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rename $count files',
      one: 'Rename 1 file',
    );
    return '$_temp0';
  }

  @override
  String deleteUnsharedAsset(Object count) {
    return 'Delete $count asset file that is only used by this mod?';
  }

  @override
  String deleteUnsharedAssets(Object count) {
    return 'Delete $count asset files that are only used by this mod?';
  }
}
