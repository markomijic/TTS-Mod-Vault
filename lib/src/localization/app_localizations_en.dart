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
  String get helpFeedback => 'Help & feedback';

  @override
  String failedToOpen(Object url) {
    return 'Could not open $url';
  }

  @override
  String get checkForUpdates => 'Check for updates';

  @override
  String couldNotCheckForUpdates(Object reason) {
    return 'Couldn\'t check for updates: $reason';
  }

  @override
  String get noNewUpdatesFound => 'No new updates found';

  @override
  String get endorseOnNexusmods => 'Endorse on Nexus Mods';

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
      'Also forgets what the Vault knows about your backups, and the results of URL checks.\n\nAll backups are read again, which takes longer if you have many.\n\nYour asset files stay as they are.';

  @override
  String get clearVaultCache => 'Clear Vault cache';

  @override
  String get cleanup => 'Cleanup';

  @override
  String get modsSavesAndSavedObjects => 'mods, saves and saved objects';

  @override
  String get modsAndSaves => 'mods and saves';

  @override
  String cleanupConfirm(int count, Object types) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count asset files aren\'t',
      one: '1 asset file isn\'t',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'them',
      one: 'it',
    );
    return '$_temp0 used by any of your $types.\n\nDo you want to delete $_temp1?';
  }

  @override
  String get importBackups => 'Import backups';

  @override
  String get importJson => 'Import JSON';

  @override
  String get downloadWorkshopMods => 'Download Workshop mods';

  @override
  String get settings => 'Settings';

  @override
  String get couldNotOpenYourSettings => 'Could not open your settings.';

  @override
  String get settingsNotCopied =>
      'Could not copy your settings from the Documents folder.';

  @override
  String get startWithNewSettingsHint =>
      'You can also start with new settings. The earlier ones stay in the Documents folder, but the Vault won\'t copy them later.';

  @override
  String get retry => 'Retry';

  @override
  String get startWithNewSettings => 'Start with new settings';

  @override
  String get exit => 'Exit';

  @override
  String get foldersNotFound =>
      'The Mods or Saves folder wasn\'t found. Choose them yourself.\nThe data folder of Tabletop Simulator usually has the folders DLC, Mods, Saves and Screenshots.\nOnly Mods and Saves are needed.';

  @override
  String get separateFolders =>
      'My Mods and Saves folders are in different places';

  @override
  String modsFolderPath(Object path) {
    return 'Mods folder: $path';
  }

  @override
  String savesFolderPath(Object path) {
    return 'Saves folder: $path';
  }

  @override
  String get selectTtsDataFolder => 'Choose TTS data folder';

  @override
  String get failedToOpenFilePicker => 'Could not open the file picker';

  @override
  String get invalidModsFolder => 'No Mods folder was found there';

  @override
  String get invalidTabletopSimulatorDataFolder =>
      'No Mods and Saves folders were found there';

  @override
  String get selectModsFolder => 'Choose Mods folder';

  @override
  String get selectSavesFolder => 'Choose Saves folder';

  @override
  String get invalidSavesFolder => 'No Saves folder was found there';

  @override
  String get load => 'Load';

  @override
  String updateAvailable(Object currentVersion, Object latestVersion) {
    return 'A new version is available.\n\nYour version: $currentVersion\nLatest version: $latestVersion\n\nDo you want to open the download page?';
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
    return 'reading $folder stopped';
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
      'Not all of the library could be read. Fix the load issues and refresh before a cleanup.';

  @override
  String get noModsAvailableCancellingCleanup => 'the library is empty';

  @override
  String get cleanupNeedsReferences =>
      'Not all assets of the library are known. Refresh before a cleanup.';

  @override
  String cleanupNeedsHiddenEntries(Object paths) {
    return 'Some files that the library doesn\'t show can\'t be read, so it isn\'t known which assets they use: $paths';
  }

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
  String noAssetFilesToDelete(Object name) {
    return 'No asset files to delete: $name';
  }

  @override
  String assetFilesNotDeleted(Object name, Object reason) {
    return 'Asset files not deleted: $name, $reason';
  }

  @override
  String assetsNotDeletedUnknownUse(Object name) {
    return 'Asset files not deleted: $name, it isn\'t known which other mods use them';
  }

  @override
  String get detailReason => 'Reason';

  @override
  String assetFilesDeleted(Object name, Object files) {
    return 'Asset files deleted: $name, $files';
  }

  @override
  String get deletionSkippedUnknownUse =>
      'Nothing was deleted. The library has duplicate entries or some that can\'t be read, so it isn\'t known which mods share these assets.';

  @override
  String get deletingAssets => 'Deleting assets...';

  @override
  String deletingAssetFiles(Object name) {
    return 'Deleting asset files: $name';
  }

  @override
  String fileNotDeleted(Object name, Object file, Object reason) {
    return '$name: $file not deleted, $reason';
  }

  @override
  String assetListMayBeOld(Object reason) {
    return 'The list of asset files may be out of date. Refresh the library: $reason';
  }

  @override
  String get fileWord => 'file';

  @override
  String get filesWord => 'files';

  @override
  String get itsPlaceIsNotKnown => 'it isn\'t known where it is';

  @override
  String fileDeletedFor(Object name, Object file) {
    return '$name: $file deleted';
  }

  @override
  String get itNoLongerExists => 'it no longer exists';

  @override
  String get openFile => 'Open file';

  @override
  String get openInFileExplorer => 'Open in file explorer';

  @override
  String get openUrlInBrowser => 'Open URL in browser';

  @override
  String get checkIfInvalid => 'Check if valid';

  @override
  String get checkIfShared => 'Check if shared';

  @override
  String get copyUrl => 'Copy URL';

  @override
  String get copyFilename => 'Copy file name';

  @override
  String get download => 'Download';

  @override
  String get deleteAssetFile => 'Delete asset file';

  @override
  String get replaceUrl => 'Replace URL';

  @override
  String get urlIsValid => 'URL is valid';

  @override
  String get urlIsNotValid => 'URL is invalid';

  @override
  String get urlIsUnchecked =>
      'The server can\'t check this URL now, try again later';

  @override
  String get assetNotShared => 'No other mod uses this asset';

  @override
  String get deleteSharedAssetFile => 'Delete shared asset file';

  @override
  String deleteAnywayConfirm(Object summary) {
    return '$summary\n\nDelete anyway?';
  }

  @override
  String deleteFileConfirm(Object warning, Object file) {
    return '${warning}Do you want to delete this file?\n\n$file';
  }

  @override
  String get viewDetails => 'View details';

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
      '• Left-click or right-click a URL to see options\n• Double-click a PDF thumbnail to open the file\n• Download: gets all missing asset files\n• Back up: creates and checks a backup with all asset files you have\n• Menu: more actions';

  @override
  String get fileDeleted => 'File deleted';

  @override
  String get failedToDeleteFile => 'Could not delete the file';

  @override
  String get failedToLoadImage => 'Could not load the image';

  @override
  String get imagesViewerHelp =>
      '• Double-click an image to open the file\n• Left-click or right-click it to see options';

  @override
  String get sharingUnknown =>
      'Not every mod could be read, so another one may also use this file. Refresh to check again.';

  @override
  String assetSharedWith(Object entries) {
    return 'This asset is also used by $entries.';
  }

  @override
  String get sharedAsset => 'Shared asset';

  @override
  String get notAZipFile => 'it is not a ZIP file';

  @override
  String get zipListDamaged => 'the list of files is damaged';

  @override
  String backupStarted(Object name) {
    return 'Backup started: $name';
  }

  @override
  String get backupUnavailableAfterWriting =>
      'the backup is not there after writing it';

  @override
  String backupFinishedIncomplete(
    Object name,
    Object missing,
    Object ambiguous,
  ) {
    return 'Backup finished without some assets: $name, $missing missing, $ambiguous with several matches';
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
  String get assetCountMismatch => 'Different number of assets';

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
  String get hasMatchingMod => 'Has a clear match';

  @override
  String get noMatchingMod => 'No clear match';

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
  String get missingBackupSource => 'a file for the backup is missing';

  @override
  String get sourceOutsideBackupRoot =>
      'a file for the backup is outside its folder';

  @override
  String fileChanged(Object path) {
    return 'file changed: $path';
  }

  @override
  String get unexpectedBackupEntryCount =>
      'the backup has a wrong number of files';

  @override
  String unexpectedBackupEntryFor(Object file) {
    return 'the backup has another file in place of $file';
  }

  @override
  String incorrectSizeFor(Object file) {
    return '$file has a wrong size in the backup';
  }

  @override
  String shortReadFor(Object file) {
    return '$file is incomplete in the backup';
  }

  @override
  String checksumMismatchFor(Object file) {
    return '$file is damaged in the backup';
  }

  @override
  String get aFileAlreadyExists => 'there is already a file';

  @override
  String get theExistingBackupChanged => 'the existing backup changed';

  @override
  String get invalidArchiveEntry =>
      'the backup has a file that can\'t be restored';

  @override
  String get unknownBackupFolder => 'the backup has an unknown folder';

  @override
  String get missingRestoreFolder => 'the folder to restore to is not set';

  @override
  String get restoreFolderMismatch =>
      'the folder doesn\'t fit what is in the backup';

  @override
  String get expectedOneLibraryJson =>
      'the backup must have the JSON file of one mod, save or saved object';

  @override
  String get invalidOrDuplicateRestoreDestination =>
      'the backup has a file twice, or one outside its folder';

  @override
  String get linkedRestoreFolder => 'the folder to restore to is a link';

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
  String importBackupsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count backups',
      one: '1 backup',
    );
    return 'Import $_temp0?';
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
    return '$backups will be imported into Tabletop Simulator.\n\nDo you want to continue?';
  }

  @override
  String get importButton => 'Import';

  @override
  String deleteBackupConfirm(Object file) {
    return 'Do you want to delete this backup?\n\n$file';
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
    return '$warning\n\nDo you really want to delete $backups?';
  }

  @override
  String get deleteForGood => 'Delete for good';

  @override
  String get deletedForGood =>
      'Backups are deleted for good, not moved to the trash. They can\'t be recovered.';

  @override
  String get bulkActionsLimitedHint =>
      'Bulk actions only apply to what the search and filters show';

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
  String get importBackup => 'Import backup';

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
  String get matchingMod => 'Library';

  @override
  String matchingModActive(Object count) {
    return 'Library ($count)';
  }

  @override
  String selectFolderForBackup(Object name) {
    return 'Choose a folder for the backup of $name';
  }

  @override
  String backingUpName(Object name) {
    return 'Backing up $name';
  }

  @override
  String backupVerificationFor(Object name) {
    return 'Checking the backup of $name';
  }

  @override
  String get command => 'Command';

  @override
  String get controlButton => 'Control';

  @override
  String backupsHelp(Object key) {
    return '• Left-click a backup to see its files and actions\n• Right-click a backup to see its actions right there\n• Hold $key and left-click to select several backups\n• A green icon means that the mod, save or saved object is in your library\n• Bulk actions only apply to what the search and filters show';
  }

  @override
  String get selectNewFolder => 'Choose another folder';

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
  String get selectFolder => 'Choose folder';

  @override
  String jsonFilepath(Object file) {
    return 'JSON file: $file';
  }

  @override
  String get selectJson => 'Choose JSON file';

  @override
  String imageFilepath(Object file) {
    return 'Image: $file';
  }

  @override
  String get clearSelection => 'Clear selection';

  @override
  String get selectImageOptional => 'Choose image (optional)';

  @override
  String savedAsPng(Object file) {
    return 'Saved as: $file.png';
  }

  @override
  String get typeField => 'Type:';

  @override
  String importTo(Object folder) {
    return 'Import to: $folder';
  }

  @override
  String get conflictOtherTitle => 'Your file has another name';

  @override
  String conflictOtherQuestion(
    Object file,
    Object localName,
    Object backupName,
  ) {
    return 'You already have a file called \"$file\", but the name of the game in it is different.\n\nYours: $localName\nIn the backup: $backupName\n\nWhich one do you want to keep?';
  }

  @override
  String importReplaceConfirm(Object files) {
    return 'The folder already has:\n$files\n\nDo you want to replace it?';
  }

  @override
  String get replaceButton => 'Replace';

  @override
  String alreadyInFolder(Object files) {
    return 'already in the folder: $files';
  }

  @override
  String get conflictTitle => 'The backup is older than your file';

  @override
  String conflictQuestion(Object file) {
    return 'The backup of \"$file\" has an older version of the file than you have now.\n\nWhich one do you want to keep?';
  }

  @override
  String get notAvailable => 'Unknown';

  @override
  String conflictCurrentFile(Object date, int assets) {
    String _temp0 = intl.Intl.pluralLogic(
      assets,
      locale: localeName,
      other: '$assets asset files',
      one: '1 asset file',
    );
    return 'Your file: $date\n$_temp0';
  }

  @override
  String conflictBackupFile(Object date, int assets) {
    String _temp0 = intl.Intl.pluralLogic(
      assets,
      locale: localeName,
      other: '$assets asset files',
      one: '1 asset file',
    );
    return 'File in the backup: $date\n$_temp0';
  }

  @override
  String get conflictAssetsNote =>
      'This is only about the JSON file and its image. The asset files are imported either way.';

  @override
  String get useBackupJsonFile => 'Use the backup\'s file';

  @override
  String get keepCurrentJsonFile => 'Keep my file';

  @override
  String get backupStateHint =>
      'Without a backup folder in Settings, the backup state is gone after a restart or refresh.\nTurn off the backup state in Settings to hide this warning.';

  @override
  String get confirm => 'Confirm';

  @override
  String get updateButton => 'Update';

  @override
  String get checkButton => 'Check';

  @override
  String backupEntryTitle(Object name) {
    return 'Back up $name';
  }

  @override
  String get backupLocation => 'Location:';

  @override
  String get replaceExisting => 'Replace existing';

  @override
  String get downloadMissingAssetsFirst => 'Download missing assets first';

  @override
  String get afterBackup => 'After making a new backup:';

  @override
  String get setAsDefaultBackupFolder => 'Use as the default backup folder';

  @override
  String get defaultFolderHint =>
      'After the backup, this folder becomes your default backup folder and the library refreshes.';

  @override
  String backupTo(Object folder) {
    return 'Back up to: $folder';
  }

  @override
  String get noFolderSelected => '(no folder chosen)';

  @override
  String get backupAlreadyExists => 'There is already a backup';

  @override
  String replaceUnknownBackup(Object path) {
    return 'Do you want to replace this file? It can have assets that are no longer on this computer.\n\n$path';
  }

  @override
  String get backupOfAnotherEntry =>
      'This backup could belong to another entry';

  @override
  String replaceBackupOfAnother(Object other, Object advice, Object path) {
    return 'It has the same file name, but could be the backup of $other. Do you want to replace it anyway?\n\n$advice\n\n$path';
  }

  @override
  String get renameEntryToKeepBoth =>
      'To have a backup of both, keep it and rename this entry, but not the backup. Then back up again.';

  @override
  String get renameJsonToKeepBoth =>
      'To have a backup of both, keep it, rename the JSON file of this entry and refresh. Then back up again.';

  @override
  String get keepIt => 'Keep it';

  @override
  String get noBackupsFound => 'No backups found';

  @override
  String get imported => 'Imported';

  @override
  String get notImported => 'Not imported';

  @override
  String backupSummary(Object status, Object size, int assets, Object date) {
    String _temp0 = intl.Intl.pluralLogic(
      assets,
      locale: localeName,
      other: '$assets asset files',
      one: '1 asset file',
    );
    return '$status\n$size\n$_temp0\n$date';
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
  String get backupEmpty => 'This backup has no files';

  @override
  String get noFilesMatchTheSearch => 'No files match the search';

  @override
  String get backupOfOlderVersion => 'Older backup of an imported mod';

  @override
  String get importedFitsSeveralEntries => 'Imported, but fits several entries';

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
    return 'The file counts of other mods may be out of date. Refresh the library: $reason';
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
    return 'Preparing the backups of all $types';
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
    return 'Deleting assets of \"$name\" ($current/$total)';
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
    return '$name: there was already a backup in its place. It was kept, no new one was made and no local files were deleted.';
  }

  @override
  String sameBackupFilename(Object name, Object other, Object advice) {
    return '$name: not backed up, because $other just got a backup with the same file name. That backup was kept and nothing was deleted for this entry. $advice';
  }

  @override
  String backupCouldBelongTo(Object name, Object other, Object advice) {
    return '$name: not backed up, because the backup with its file name could belong to $other. That backup was kept and nothing was deleted for this entry. $advice';
  }

  @override
  String entryNotInLibrary(Object file) {
    return '$file, which isn\'t in the library';
  }

  @override
  String get detailOtherJson => 'Other JSON';

  @override
  String get renameEntryToBackUp =>
      'To back it up too, rename this entry but not the backup, then try again.';

  @override
  String get renameJsonToBackUp =>
      'To back it up too, rename its JSON file, refresh, then try again.';

  @override
  String get detailBackupOf => 'Backup of';

  @override
  String bulkDownloadAndBackupStarted(Object mods) {
    return 'Bulk download and backup started: $mods';
  }

  @override
  String get bulkDownloadAndBackup => 'Bulk download and backup';

  @override
  String downloadAndBackupEntry(Object name, Object current, Object total) {
    return 'Downloading and backing up \"$name\" ($current/$total)';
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
    return 'Checking URLs of \"$name\" ($current/$total)';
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
    return 'Updating URLs of \"$name\" ($current/$total)';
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
    return 'Bulk URL update stopped at $name: $reason. $mods changed before that.';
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
  String importSeveralTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count backups',
      one: '1 backup',
    );
    return 'Import of $_temp0';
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
  String get cancellingDeletionOfBackups =>
      'Cancelling the deletion of backups';

  @override
  String cancellingUrlCheckForAll(Object types) {
    return 'Cancelling the URL check of all $types';
  }

  @override
  String cancellingDownloadOfAll(Object types) {
    return 'Cancelling the download of all $types';
  }

  @override
  String get cancellingImportingBackups => 'Cancelling the import of backups';

  @override
  String cancellingBackupOfAll(Object types) {
    return 'Cancelling the backup of all $types';
  }

  @override
  String cancellingUrlUpdateForAll(Object types) {
    return 'Cancelling the URL update of all $types';
  }

  @override
  String cancellingDownloadBackupOfAll(Object types) {
    return 'Cancelling the download and backup of all $types';
  }

  @override
  String get cancellingUpdatingMods => 'Cancelling the update of mods';

  @override
  String cancellingAssetDeletionForAll(Object types) {
    return 'Cancelling the asset deletion of all $types';
  }

  @override
  String get skip => 'Skip';

  @override
  String get replaceIfOutOfDate => 'Replace if out of date';

  @override
  String get none => 'None';

  @override
  String get deleteNonSharedAssets => 'Delete assets that no other mod uses';

  @override
  String get deleteAllAssets => 'Delete all assets';

  @override
  String bulkActionsPart(Object part) {
    return 'Bulk actions ($part)';
  }

  @override
  String get downloadAll => 'Download all';

  @override
  String get backupAll => 'Back up all';

  @override
  String get downloadBackupAll => 'Download & back up all';

  @override
  String get updateAllMods => 'Update all mods';

  @override
  String get workshopUpdateHint =>
      'Looks for updates in the Steam Workshop and downloads newer versions.';

  @override
  String get forceUpdate => 'Download even if up to date';

  @override
  String get forceUpdateHint =>
      'Downloads all mods again, even if they are up to date';

  @override
  String get workshopUpdateWarning =>
      'This works with various mods, but it\'s safer to let Tabletop Simulator\nupdate the mods you\'re subscribed to.';

  @override
  String get checkForAllInvalidUrls => 'Check all URLs';

  @override
  String get checkAllUrlsConfirm =>
      'This sends a request for every asset URL of all listed mods, which can take a while.';

  @override
  String get updateAllUrls => 'Update all URLs';

  @override
  String verifyingBackupProgress(Object current, Object total) {
    return 'Checking backup ($current/$total)';
  }

  @override
  String get cancelAll => 'Cancel all';

  @override
  String get ifBackupAlreadyExists => 'If there is already a backup:';

  @override
  String get defaultFolderHintBulk =>
      'After the backups, this folder becomes your default backup folder and the library refreshes.';

  @override
  String saveNewBackupsTo(Object folder) {
    return 'New backups go to: $folder';
  }

  @override
  String get sharedAssets => 'What to delete:';

  @override
  String get updateCancelled => 'Update cancelled';

  @override
  String get updateComplete => 'Update finished';

  @override
  String get updatedTitle => 'Updated';

  @override
  String get upToDateTitle => 'Already up to date';

  @override
  String get failedTitle => 'Failed';

  @override
  String get upToDateSummary => 'Up to date';

  @override
  String get urlCheckCancelled => 'URL check cancelled';

  @override
  String get urlCheckIncomplete =>
      'URL check finished, some domains can\'t be reached';

  @override
  String get urlCheckUnanswered =>
      'URL check finished, some URLs couldn\'t be checked';

  @override
  String get urlCheckComplete => 'URL check finished';

  @override
  String get noIssuesInCompletedChecks =>
      'No problems in the mods that were fully checked.';

  @override
  String get allUrlsAreValid => 'All URLs are valid';

  @override
  String get copyAllInvalidUrls => 'Copy invalid URLs';

  @override
  String get modsWithInvalidUrls => 'Mods with invalid URLs';

  @override
  String get invalidUrls => 'Invalid URLs';

  @override
  String get unreachableDomains => 'Domains that can\'t be reached';

  @override
  String get modsChecked => 'Mods checked';

  @override
  String invalidAndUnreachable(Object name, int invalid, int unreachable) {
    String _temp0 = intl.Intl.pluralLogic(
      invalid,
      locale: localeName,
      other: '$invalid invalid URLs',
      one: '1 invalid URL',
    );
    String _temp1 = intl.Intl.pluralLogic(
      unreachable,
      locale: localeName,
      other: '$unreachable domains',
      one: '1 domain',
    );
    return '$name ($_temp0, $_temp1 not reached)';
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
  String get serverSentEmptyFile => 'the server sent an empty file';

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
    return 'Checked 0/$total URLs';
  }

  @override
  String checkedResources(Object current, Object total) {
    return 'Checked $current/$total URLs';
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
  String get detailUnreachable => 'Not reached';

  @override
  String get detailUnchecked => 'Not checked';

  @override
  String urlCheckOfEntryFinished(Object name) {
    return 'URL check finished: $name, no invalid URLs';
  }

  @override
  String modUpdateStarted(Object mods) {
    return 'Mod update started: $mods';
  }

  @override
  String modUpdateCancelled(Object mods) {
    return 'Mod update cancelled: $mods';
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
  String updatedModsOf(Object count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total mods',
      one: '1 mod',
    );
    return 'Updated $count of $_temp0';
  }

  @override
  String andUpToDate(Object count) {
    return ' ($count already up to date)';
  }

  @override
  String get allModsUpToDate => 'All mods are already up to date';

  @override
  String updatedMod(Object name) {
    return 'Updated $name';
  }

  @override
  String modUpToDate(Object name) {
    return 'Already up to date: $name';
  }

  @override
  String get noModIdsProvided => 'No mod IDs entered';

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
  String workshopDownloadCancelled(Object count, Object mods) {
    return 'Workshop download cancelled: $count of $mods downloaded';
  }

  @override
  String get anotherActionRunning => 'Wait until the current action is done';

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
  String get downloadResults => 'Download results';

  @override
  String get copy => 'Copy';

  @override
  String get downloadCheckResults => 'Results of the download check';

  @override
  String get domainsUnreachable => 'Domains that can\'t be reached';

  @override
  String get domainsUnreachableHelp =>
      'These domains can\'t be reached from your network now. Their URLs were not marked as invalid.';

  @override
  String get invalidResources => 'Invalid URLs';

  @override
  String get invalidResourcesHelp =>
      'The domains can be reached, but these URLs don\'t work.';

  @override
  String get uncheckedUrls => 'URLs that couldn\'t be checked';

  @override
  String get uncheckedUrlsHelp =>
      'The servers had a problem or didn\'t answer in time. These URLs were not marked as invalid. Try again later.';

  @override
  String get domainReachabilityResults => 'Domain check';

  @override
  String get noDomainsFound => 'No domains found in your mods and saves.';

  @override
  String reachabilitySummary(
    Object reachable,
    Object unreachable,
    Object total,
  ) {
    return '$reachable reached, $unreachable not reached ($total in total)';
  }

  @override
  String get reachable => 'Reached';

  @override
  String get unreachable => 'Not reached';

  @override
  String get downloadCancelled => 'Download cancelled';

  @override
  String get cleanupStillRuns =>
      ' Asset files that are in the backup will still be deleted afterwards, as you chose.';

  @override
  String backupAfterCancelQuestion(Object name, Object cleanup) {
    return 'Do you want to back up the files you have of \"$name\"? Missing files are left out.$cleanup';
  }

  @override
  String get stop => 'Stop';

  @override
  String get backUpAvailableFiles => 'Back up what I have';

  @override
  String get cancellingUrlCheck => 'Cancelling URL check';

  @override
  String invalidUrlsOf(Object count) {
    return 'Invalid URLs: $count';
  }

  @override
  String get noInvalidUrlsReachable =>
      'No invalid URLs on the domains that can be reached';

  @override
  String get noInvalidUrlsAnswered =>
      'No invalid URLs among those that could be checked';

  @override
  String uncheckedUrlsOf(Object count) {
    return 'URLs that couldn\'t be checked: $count';
  }

  @override
  String get noInvalidUrlsCancelled =>
      'No invalid URLs found before you cancelled';

  @override
  String domainsUnreachableOf(Object count) {
    return 'Domains that can\'t be reached: $count';
  }

  @override
  String get reCheck => 'Check again';

  @override
  String get updateUrlsHelp =>
      '\"Update URLs\" replaces the beginning of URLs, or whole URLs. The old prefix is what to look for, the new prefix is what to put there.\n\nYou can enter several old prefixes with a | (pipe) between them.\nPresets from the settings are available here too.\n\nWith one old prefix:\n• Old prefix: http://pastebin.com/raw.php?i=\n• New prefix: https://pastebin.com/raw/\n\nBefore: http://pastebin.com/raw.php?i=1234, http://pastebin.com/raw.php?i=example\nAfter: https://pastebin.com/raw/1234, https://pastebin.com/raw/example\n\nWith several old prefixes:\n• Old prefixes: http://pastebin.com/raw.php?i=|http://pastebin.com/raw/|http://pastebin.com/\n• New prefix: https://pastebin.com/raw/\n\nBefore: http://pastebin.com/raw.php?i=abcd, http://pastebin.com/raw/5678, http://pastebin.com/example2\nAfter: https://pastebin.com/raw/abcd, https://pastebin.com/raw/5678, https://pastebin.com/raw/example2';

  @override
  String get updateUrlsInstruction =>
      'You can enter several old prefixes with a | (pipe) between them.\n\nFor example: http://pastebin.com/raw.php?i=|http://pastebin.com/raw/|http://pastebin.com/\nThere must be one new prefix, for example: https://pastebin.com/raw/';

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
    return 'Library partly loaded: $counts$skipped';
  }

  @override
  String get detailProblems => 'Problems';

  @override
  String get detailSkipped => 'Skipped';

  @override
  String get refreshToRetryIndexing => 'Refresh to try again';

  @override
  String notSavedAsMod(Object name, Object reason) {
    return 'Not saved as mod: $name, $reason';
  }

  @override
  String get detailFolder => 'Folder';

  @override
  String get fileNameInvalid => 'the file name is invalid';

  @override
  String imageExistsInFolder(Object file) {
    return '$file.png is already in the folder';
  }

  @override
  String jsonExistsInFolder(Object file) {
    return '$file.json is already in the folder';
  }

  @override
  String imageNotDeleted(Object name, Object reason) {
    return 'Image not deleted: $name, $reason';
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
      'URLs changed, but the file is incomplete';

  @override
  String get urlsNotUpdatedFileIncomplete =>
      'URLs not updated, the file is incomplete';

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
  String backupOfOtherNotRenamed(Object backup, Object other) {
    return 'Backup not renamed: $backup. It could belong to $other.';
  }

  @override
  String backupNotRenamed(Object backup, Object name) {
    return 'Backup not renamed: $backup. It\'s missing or in use, or the new name is taken. The app may no longer find it for $name.';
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
  String get expectedACompleteJsonObject =>
      'the file is incomplete or not a JSON object';

  @override
  String bytesRead(Object count, Object total) {
    return 'only $count of $total bytes read';
  }

  @override
  String get backupFoldersNotRead =>
      'Some subfolders of the backup folder can\'t be read';

  @override
  String linkLeadsNowhere(Object path) {
    return 'The target of this link is missing: $path';
  }

  @override
  String assetFolderUnreadable(Object reason) {
    return 'Could not read an asset folder: $reason';
  }

  @override
  String couldNotRecoverWorkshopFile(Object error) {
    return 'Could not restore a file after an interrupted change: $error';
  }

  @override
  String incompleteScanOf(Object folder, Object error) {
    return 'Not everything in $folder could be read: $error';
  }

  @override
  String get libraryFolderUnavailable => 'the library folder is not there';

  @override
  String get listingItemsToLoad => 'Looking for mods and saves';

  @override
  String get emptyEntryDefinition => 'The file is empty';

  @override
  String get couldNotReadEntryMetadata => 'Could not read the file';

  @override
  String loadingAllCounts(int mods, int saves, int savedObjects) {
    String _temp0 = intl.Intl.pluralLogic(
      mods,
      locale: localeName,
      other: '$mods mods',
      one: '1 mod',
    );
    String _temp1 = intl.Intl.pluralLogic(
      saves,
      locale: localeName,
      other: '$saves saves',
      one: '1 save',
    );
    String _temp2 = intl.Intl.pluralLogic(
      savedObjects,
      locale: localeName,
      other: '$savedObjects saved objects',
      one: '1 saved object',
    );
    return 'Loading $_temp0, $_temp1 and $_temp2';
  }

  @override
  String loadingModsAndSaves(int mods, int saves) {
    String _temp0 = intl.Intl.pluralLogic(
      mods,
      locale: localeName,
      other: '$mods mods',
      one: '1 mod',
    );
    String _temp1 = intl.Intl.pluralLogic(
      saves,
      locale: localeName,
      other: '$saves saves',
      one: '1 save',
    );
    return 'Loading $_temp0 and $_temp1';
  }

  @override
  String get loadingExistingAssetFiles => 'Loading asset files';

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
  String get backupButton => 'Back up';

  @override
  String get viewImages => 'View images';

  @override
  String get checkForInvalidUrls => 'Check URLs';

  @override
  String get copyMissingUrls => 'Copy missing URLs';

  @override
  String get noMissingAssetsFound => 'No missing assets';

  @override
  String get deleteAssetFiles => 'Delete asset files';

  @override
  String sharedAssetsKept(Object entries) {
    return '\n\nShared assets are only deleted if you check the box below. They are also used by $entries.';
  }

  @override
  String get updateUrls => 'Update URLs';

  @override
  String get onlySharedAssets =>
      'Other mods use all of these assets. Check the box below to delete them anyway.';

  @override
  String get thisActionCannotBeUndone => 'This can\'t be undone.';

  @override
  String get sharedAssetsDetails => 'Shared assets';

  @override
  String get copiedToClipboard => 'Copied';

  @override
  String get copyAll => 'Copy all';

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
    return 'Uses the global setting ($state)';
  }

  @override
  String get overrideShowAudioAssets => 'Audio is always shown here';

  @override
  String get overrideHideAudioAssets => 'Audio is always hidden here';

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
  String get pleaseEnterAValidName => 'Enter a valid name';

  @override
  String renameEntry(Object type) {
    return 'Rename $type';
  }

  @override
  String get renameHint =>
      'Changes the \"SaveName\" in the JSON file. The name of the file stays.';

  @override
  String get name => 'Name';

  @override
  String get renameFileHint =>
      'Changes the name of the JSON file and its image, because that is the name of a saved object in the game.';

  @override
  String renameBackupToo(Object type) {
    return 'Rename the backup too, so that it still belongs to this $type';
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
  String get urlNotUsable =>
      'a URL can\'t have quotes, backslashes, braces or line breaks';

  @override
  String get urlNotUsableHint =>
      'A URL can\'t have quotes, backslashes, braces or line breaks';

  @override
  String get urlNotInFile =>
      'the JSON file doesn\'t have the old URL anymore, refresh first';

  @override
  String get renameExistingFile => 'Rename existing file';

  @override
  String editsJsonFile(Object type) {
    return 'This changes the JSON file of your $type';
  }

  @override
  String get apply => 'Apply';

  @override
  String get saveAsMod => 'Save as mod';

  @override
  String get saveAsModHint =>
      'Copies the file and image of this save to the chosen folder, so that it appears as a mod.\nThe save stays.';

  @override
  String get fileName => 'File name';

  @override
  String saveToFolder(Object folder) {
    return 'Save to: $folder';
  }

  @override
  String get pleaseEnterAValidFileName => 'Enter a valid file name';

  @override
  String get hideExample => 'Hide example';

  @override
  String get showExample => 'Show example';

  @override
  String get copyPipeSymbolToClipboard => 'Copy the | (pipe)';

  @override
  String get oldPrefix => 'Old prefix';

  @override
  String get newPrefix => 'New prefix';

  @override
  String get renameExistingAssetFiles => 'Rename existing asset files';

  @override
  String editsJsonFiles(Object type) {
    return 'This changes the JSON file of every chosen $type that has these URLs';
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
  String get noFoldersAvailable => 'No folders';

  @override
  String get backups => 'Backups';

  @override
  String backupsActive(Object count) {
    return 'Backups ($count)';
  }

  @override
  String assetsDownloadedSomeInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invalid URLs',
      one: '1 invalid URL',
    );
    return 'All available assets downloaded\n$_temp0';
  }

  @override
  String get allAssetsDownloaded => 'All assets downloaded';

  @override
  String get audioAlwaysHiddenCard => 'Audio is always hidden here';

  @override
  String backupCounts(Object inBackup, Object existing) {
    return '\n\nAsset files in the backup: $inBackup\nAsset files you have: $existing';
  }

  @override
  String backupDates(Object updated, Object backedUp, Object counts) {
    return 'Updated: $updated\nBacked up: $backedUp$counts';
  }

  @override
  String get openSteamWorkshopPage => 'Open Steam Workshop page';

  @override
  String get updateFromSteamWorkshop => 'Update from Steam Workshop';

  @override
  String get copyName => 'Copy name';

  @override
  String get goToBackup => 'Go to backup';

  @override
  String get openBackupInFileExplorer => 'Open backup in file explorer';

  @override
  String get copyBackupFilename => 'Copy backup file name';

  @override
  String get deleteBackup => 'Delete backup';

  @override
  String get backupGone => 'The backup is no longer there';

  @override
  String get finishActionFirst =>
      'You can view images when the current action is done';

  @override
  String get updateMod => 'Update mod';

  @override
  String get workshopUpdateHintOne =>
      'Looks for an update in the Steam Workshop and downloads it.';

  @override
  String get forceUpdateHintOne =>
      'Downloads the mod again, even if it\'s up to date';

  @override
  String deleteEntryConfirm(Object name) {
    return 'Do you want to delete\n$name?';
  }

  @override
  String libraryPartlyLoadedNotice(Object count) {
    return 'Library partly loaded, $count skipped';
  }

  @override
  String get viewLoadIssues => 'View details';

  @override
  String get libraryLoadIssues => 'Library load issues';

  @override
  String modsHelp(Object type, Object key, Object types) {
    return '• Left-click a $type to see its assets and actions\n• Right-click a $type to see more actions\n• Hold $key and left-click to select several $types\n• Hover over the backup icon to see dates, and file counts if the backup isn\'t up to date\n• Hover over Mods and Saves at the top to see how many there are of each\n• Bulk actions only apply to what the search and filters show';
  }

  @override
  String get savedObjectsTitle => 'Saved Objects';

  @override
  String entriesSelected(Object count, Object types) {
    return '$count $types selected';
  }

  @override
  String get downloadBackup => 'Download & back up';

  @override
  String get updateMods => 'Update mods';

  @override
  String get deleteAssets => 'Delete assets';

  @override
  String get checkSelectedUrlsConfirm =>
      'This sends a request for every asset URL of all selected mods, which can take a while.';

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
  String get invalidBackupsFolder => 'The backup folder is not there';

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
  String get updateUrlsPresets => 'URL presets';

  @override
  String couldNotSaveSettings(Object error) {
    return 'Could not save settings: $error';
  }

  @override
  String get fontSizeInvalid => 'Enter a number between 1 and 99';

  @override
  String get resetToDefaults => 'Reset to defaults';

  @override
  String get modsFolder => 'Mods folder';

  @override
  String get subfoldersIncluded =>
      'All its subfolders are included.\nThe library refreshes when you save another folder.';

  @override
  String get select => 'Choose';

  @override
  String get savesFolder => 'Saves folder';

  @override
  String get allowCustomSavesFolderPath => 'Allow any Saves folder';

  @override
  String get customSavesFolderHint =>
      'The Saves folder can then have a name other than \"Saves\"';

  @override
  String get backupsFolder => 'Backup folder';

  @override
  String get backupsFolderHint =>
      'Without one, there is no list of backups, and the backup state is gone after a restart or refresh.\nSubfolders are searched too, but linked folders are not.\nThe library refreshes when you save another folder.';

  @override
  String get reset => 'Reset';

  @override
  String get excludedSubfolders => 'Excluded subfolders';

  @override
  String get excludedSubfoldersHint =>
      'The app leaves out subfolders of Mods, Saves and Saved Objects with these names.\nThe library refreshes when you save changes.\nUpper and lower case matter.';

  @override
  String get addSubfolderName => 'Add subfolder name';

  @override
  String get checkForUpdatesOnStart => 'Check for updates when the app starts';

  @override
  String get showSavedObjects => 'Show Saved Objects';

  @override
  String get showSavedObjectsHint =>
      'Shows Saved Objects next to Mods and Saves. The library refreshes when you save changes.';

  @override
  String get forceJsonName =>
      'Always put the JSON file name in the backup name';

  @override
  String get forceJsonNameHint =>
      'Normally, the backup name of a mod only has the JSON file name if that\'s a number.\nBackups of saves always have it, and backups of saved objects never do.\n\nWithout this setting:\n1234.json of the mod ExampleGame: ExampleGame (1234).ttsmod\ntest.json of the mod ExampleGame: ExampleGame.ttsmod\n\nWith this setting:\ntest.json of the mod ExampleGame: ExampleGame (test).ttsmod\n\nThe app then looks for a backup with the JSON file name first (ExampleGame (test).ttsmod),\nand for one without it after that (ExampleGame.ttsmod).';

  @override
  String get showBackupState => 'Show backup state';

  @override
  String get showBackupStateHint =>
      'Needs a backup folder to show it after a restart or refresh';

  @override
  String get excludeAudioAssets => 'Exclude audio';

  @override
  String get excludeAudioHint =>
      'Audio isn\'t downloaded or backed up, unless you turn it on for a mod.\nThe library refreshes when you save this change.';

  @override
  String get presetsSavedHint => 'Presets are saved when you press \"Save\"';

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
  String get modsAsList => 'Show mods as a list';

  @override
  String get backupsAsList => 'Show backups as a list';

  @override
  String get modNamesOnCards => 'Show mod names in the grid';

  @override
  String get pdfThumbnails => 'Show PDF thumbnails instead of URLs';

  @override
  String get pdfThumbnailsHint =>
      'How PDFs are shown when you open a mod.\nYou can still switch between URLs and thumbnails there.';

  @override
  String get defaultModSort => 'Default order of mods';

  @override
  String get defaultBackupSort => 'Default order of backups';

  @override
  String get assetUrlFontSize => 'Font size of asset URLs';

  @override
  String get assetUrlFontSizeInvalid => 'Enter a font size between 1 and 99';

  @override
  String get fontSizeHelp =>
      'From 1 to 99, with up to one decimal place.\nDefault: 12.0';

  @override
  String get numberOfConcurrentDownloads => 'Downloads at the same time';

  @override
  String get concurrentDownloadsHint =>
      'Try a lower number if working URLs fail to download.\nDefault: 5';

  @override
  String get checkingDomains => 'Checking domains...';

  @override
  String get checkAllDomains => 'Check all domains';

  @override
  String get checkAllDomainsHint =>
      'Checks every domain that your mods and saves use, including excluded ones. A domain counts as reached when it answers at all.';

  @override
  String get excludedDomains => 'Excluded domains';

  @override
  String get excludedDomainsHint =>
      'No asset files are downloaded from these domains.\nExample: imgur.com, which also excludes i.imgur.com';

  @override
  String get addDomainName => 'Add domain name';

  @override
  String get addPresetTitle => 'Add preset';

  @override
  String get editPreset => 'Edit preset';

  @override
  String get presetLabel => 'Name of the preset';

  @override
  String get oldUrlPrefix => 'Old URL prefix';

  @override
  String get newUrlPrefix => 'New URL prefix';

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
    return 'Copied $text';
  }

  @override
  String get selectLocalFolder =>
      'Choose a folder on this computer or a connected drive.';

  @override
  String libraryLoadFailed(Object error) {
    return 'Could not load the library.\n$error';
  }

  @override
  String get filesChangedDuringTheCopy => 'Files changed during the copy';

  @override
  String get notDownloadedFromIcloud =>
      'A file is only in iCloud. Download it first.';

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
    return 'Mod downloaded: $name';
  }

  @override
  String get unknownError => 'Unknown error';

  @override
  String downloadedModsOf(Object count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total mods',
      one: '1 mod',
    );
    return 'Downloaded $count of $_temp0';
  }

  @override
  String get downloadedList => '\nDownloaded:';

  @override
  String get failedList => '\nFailed:';

  @override
  String get enterModIds => 'Enter mod IDs, separated by commas';

  @override
  String get incompleteWorkshopJson => 'the new file is incomplete';

  @override
  String get expectedARegularFile => 'this is not a file';

  @override
  String get workshopInstallUnresolved =>
      'an earlier change to this file was interrupted, resolve that first';

  @override
  String get workshopJsonNotReplaced => 'Windows could not replace the file';

  @override
  String get invalidWorkshopId => 'invalid Workshop ID';

  @override
  String workshopHttpError(Object code) {
    return 'the Workshop answered with HTTP $code';
  }

  @override
  String get notATabletopMod =>
      'this is not an available Tabletop Simulator mod';

  @override
  String get workshopUpdateTimeUnavailable =>
      'the Workshop has no update time for it';

  @override
  String get workshopFileUnavailable => 'the Workshop has no file for it';

  @override
  String get notOnWorkshop => 'the mod is not on the Workshop';

  @override
  String savedRefreshReason(Object reason) {
    return 'the file was saved, refresh the library: $reason';
  }

  @override
  String get savedRefreshToFinish =>
      'the file was saved, refresh the library to see it';

  @override
  String bsonDownloadFailed(Object url) {
    return 'could not download $url';
  }

  @override
  String get emptyWorkshopData => 'the Workshop file is empty';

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
  String uncheckedUrlCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count URLs not checked',
      one: '1 URL not checked',
    );
    return '$_temp0';
  }

  @override
  String unreachableDomainCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count domains not reached',
      one: '1 domain not reached',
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
      other: 'Copied $count missing URLs',
      one: 'Copied 1 missing URL',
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
  String deleteUnsharedAssets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count asset files',
      one: '1 asset file',
    );
    return 'Do you want to delete $_temp0 that no other mod uses?';
  }
}
