import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'localization/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'TTS Mod Vault'**
  String get appTitle;

  /// No description provided for @changelog.
  ///
  /// In en, this message translates to:
  /// **'Changelog'**
  String get changelog;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @versionTitle.
  ///
  /// In en, this message translates to:
  /// **'TTS Mod Vault v{version}'**
  String versionTitle(Object version);

  /// No description provided for @helpFeedback.
  ///
  /// In en, this message translates to:
  /// **'Help & Feedback'**
  String get helpFeedback;

  /// No description provided for @failedToOpen.
  ///
  /// In en, this message translates to:
  /// **'Failed to open: {url}'**
  String failedToOpen(Object url);

  /// No description provided for @checkForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get checkForUpdates;

  /// No description provided for @noNewUpdatesFound.
  ///
  /// In en, this message translates to:
  /// **'No new updates found'**
  String get noNewUpdatesFound;

  /// No description provided for @endorseOnNexusmods.
  ///
  /// In en, this message translates to:
  /// **'Endorse on NexusMods'**
  String get endorseOnNexusmods;

  /// No description provided for @supportOnKoFi.
  ///
  /// In en, this message translates to:
  /// **'Support on Ko-fi'**
  String get supportOnKoFi;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @refreshAllData.
  ///
  /// In en, this message translates to:
  /// **'Refresh all data?'**
  String get refreshAllData;

  /// No description provided for @clearCacheHint.
  ///
  /// In en, this message translates to:
  /// **'This option also discards saved information about your backups and the results of URL checks\n\nBackups are read again, which takes longer if you have many\n\nYour asset files won\'t be affected'**
  String get clearCacheHint;

  /// No description provided for @clearVaultCache.
  ///
  /// In en, this message translates to:
  /// **'Clear Vault cache'**
  String get clearVaultCache;

  /// No description provided for @cleanup.
  ///
  /// In en, this message translates to:
  /// **'Cleanup'**
  String get cleanup;

  /// No description provided for @modsSavesAndSavedObjects.
  ///
  /// In en, this message translates to:
  /// **'mods, saves and saved objects'**
  String get modsSavesAndSavedObjects;

  /// No description provided for @modsAndSaves.
  ///
  /// In en, this message translates to:
  /// **'mods and saves'**
  String get modsAndSaves;

  /// No description provided for @cleanupConfirm.
  ///
  /// In en, this message translates to:
  /// **'{count} asset files found that are not used by any of your {types}.\n\nAre you sure you want to delete them?'**
  String cleanupConfirm(Object count, Object types);

  /// No description provided for @importBackups.
  ///
  /// In en, this message translates to:
  /// **'Import backups'**
  String get importBackups;

  /// No description provided for @importJson.
  ///
  /// In en, this message translates to:
  /// **'Import JSON'**
  String get importJson;

  /// No description provided for @downloadWorkshopMods.
  ///
  /// In en, this message translates to:
  /// **'Download Workshop Mods'**
  String get downloadWorkshopMods;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @couldNotOpenYourSettings.
  ///
  /// In en, this message translates to:
  /// **'Could not open your settings.'**
  String get couldNotOpenYourSettings;

  /// No description provided for @settingsNotCopied.
  ///
  /// In en, this message translates to:
  /// **'Could not copy your settings from the Documents folder.'**
  String get settingsNotCopied;

  /// No description provided for @startWithNewSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'You can also start with new settings. The earlier ones stay in the Documents folder, but the Vault will not copy them later.'**
  String get startWithNewSettingsHint;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @startWithNewSettings.
  ///
  /// In en, this message translates to:
  /// **'Start with new settings'**
  String get startWithNewSettings;

  /// No description provided for @exit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exit;

  /// No description provided for @foldersNotFound.
  ///
  /// In en, this message translates to:
  /// **'Mods and/or Saves folders have not been found, please locate them manually.\nTabletop Simulator data folder usually contains folders: DLC, Mods, Saves, Screenshots.\nOnly Mods and Saves folders are required.'**
  String get foldersNotFound;

  /// No description provided for @separateFolders.
  ///
  /// In en, this message translates to:
  /// **'I have separate Mods and Saves folders'**
  String get separateFolders;

  /// No description provided for @modsFolderPath.
  ///
  /// In en, this message translates to:
  /// **'Mods folder path: {path}'**
  String modsFolderPath(Object path);

  /// No description provided for @savesFolderPath.
  ///
  /// In en, this message translates to:
  /// **'Saves folder path: {path}'**
  String savesFolderPath(Object path);

  /// No description provided for @selectTtsDataFolder.
  ///
  /// In en, this message translates to:
  /// **'Select TTS data folder'**
  String get selectTtsDataFolder;

  /// No description provided for @failedToOpenFilePicker.
  ///
  /// In en, this message translates to:
  /// **'Failed to open file picker'**
  String get failedToOpenFilePicker;

  /// No description provided for @invalidModsFolder.
  ///
  /// In en, this message translates to:
  /// **'Invalid Mods folder'**
  String get invalidModsFolder;

  /// No description provided for @invalidTabletopSimulatorDataFolder.
  ///
  /// In en, this message translates to:
  /// **'Invalid Tabletop Simulator data folder'**
  String get invalidTabletopSimulatorDataFolder;

  /// No description provided for @selectModsFolder.
  ///
  /// In en, this message translates to:
  /// **'Select Mods folder'**
  String get selectModsFolder;

  /// No description provided for @selectSavesFolder.
  ///
  /// In en, this message translates to:
  /// **'Select Saves folder'**
  String get selectSavesFolder;

  /// No description provided for @invalidSavesFolder.
  ///
  /// In en, this message translates to:
  /// **'Invalid Saves folder'**
  String get invalidSavesFolder;

  /// No description provided for @load.
  ///
  /// In en, this message translates to:
  /// **'Load'**
  String get load;

  /// No description provided for @cleanupConfirmShort.
  ///
  /// In en, this message translates to:
  /// **'{count} files found that are not used by any of your {types}.\nAre you sure you want to delete them?'**
  String cleanupConfirmShort(Object count, Object types);

  /// No description provided for @cleanUpUnusedFiles.
  ///
  /// In en, this message translates to:
  /// **'Clean up unused files'**
  String get cleanUpUnusedFiles;

  /// No description provided for @clearCacheConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will clear the Vault\'s cache and reload mod information from your files.\n\nYour downloaded asset files will not be affected.\n\nContinue?'**
  String get clearCacheConfirm;

  /// No description provided for @tools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get tools;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Your version: {currentVersion}\nLatest version: {latestVersion}\n\nA new application version is available.\nWould you like to open the download page?'**
  String updateAvailable(Object currentVersion, Object latestVersion);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @nexusMods.
  ///
  /// In en, this message translates to:
  /// **'Nexus Mods'**
  String get nexusMods;

  /// No description provided for @github.
  ///
  /// In en, this message translates to:
  /// **'GitHub'**
  String get github;

  /// No description provided for @unexpectedError.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error: {reason}'**
  String unexpectedError(Object reason);

  /// No description provided for @detailStack.
  ///
  /// In en, this message translates to:
  /// **'Stack'**
  String get detailStack;

  /// No description provided for @folderListingStopped.
  ///
  /// In en, this message translates to:
  /// **'Listing {folder} stopped'**
  String folderListingStopped(Object folder);

  /// No description provided for @assetbundles.
  ///
  /// In en, this message translates to:
  /// **'AssetBundles'**
  String get assetbundles;

  /// No description provided for @audio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get audio;

  /// No description provided for @images.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get images;

  /// No description provided for @models.
  ///
  /// In en, this message translates to:
  /// **'Models'**
  String get models;

  /// No description provided for @pdf.
  ///
  /// In en, this message translates to:
  /// **'PDF'**
  String get pdf;

  /// No description provided for @assetBundle.
  ///
  /// In en, this message translates to:
  /// **'Asset bundle'**
  String get assetBundle;

  /// No description provided for @audioFile.
  ///
  /// In en, this message translates to:
  /// **'Audio file'**
  String get audioFile;

  /// No description provided for @image.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get image;

  /// No description provided for @model.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get model;

  /// No description provided for @cleanupStarted.
  ///
  /// In en, this message translates to:
  /// **'Cleanup started: looking for unused files'**
  String get cleanupStarted;

  /// No description provided for @cleanupNeedsFullScan.
  ///
  /// In en, this message translates to:
  /// **'Library scan incomplete. Resolve load issues and refresh before cleanup.'**
  String get cleanupNeedsFullScan;

  /// No description provided for @noModsAvailableCancellingCleanup.
  ///
  /// In en, this message translates to:
  /// **'no mods available, cancelling cleanup'**
  String get noModsAvailableCancellingCleanup;

  /// No description provided for @cleanupNeedsReferences.
  ///
  /// In en, this message translates to:
  /// **'Asset references incomplete. Refresh before cleanup.'**
  String get cleanupNeedsReferences;

  /// No description provided for @cleanupSkippedAFolder.
  ///
  /// In en, this message translates to:
  /// **'Cleanup skipped a folder: {reason}'**
  String cleanupSkippedAFolder(Object reason);

  /// No description provided for @cleanupFoundNothing.
  ///
  /// In en, this message translates to:
  /// **'Cleanup finished: no unused files found'**
  String get cleanupFoundNothing;

  /// No description provided for @resultWithSkipped.
  ///
  /// In en, this message translates to:
  /// **'{result}, {folders} skipped'**
  String resultWithSkipped(Object result, Object folders);

  /// No description provided for @unusedFileNotDeleted.
  ///
  /// In en, this message translates to:
  /// **'Unused file not deleted: {file}, {reason}'**
  String unusedFileNotDeleted(Object file, Object reason);

  /// No description provided for @detailFile.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get detailFile;

  /// No description provided for @cleanupFinished.
  ///
  /// In en, this message translates to:
  /// **'Cleanup finished: {files} deleted'**
  String cleanupFinished(Object files);

  /// No description provided for @resultWithFailed.
  ///
  /// In en, this message translates to:
  /// **'{result}, {count} failed'**
  String resultWithFailed(Object result, Object count);

  /// No description provided for @cleanupFailed.
  ///
  /// In en, this message translates to:
  /// **'Cleanup failed: {reason}'**
  String cleanupFailed(Object reason);

  /// No description provided for @cleanupCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cleanup cancelled: no files were deleted'**
  String get cleanupCancelled;

  /// No description provided for @filesChangedSinceCheck.
  ///
  /// In en, this message translates to:
  /// **'files changed since the check, or several match it now'**
  String get filesChangedSinceCheck;

  /// No description provided for @notAFileAnymore.
  ///
  /// In en, this message translates to:
  /// **'it is no longer a file'**
  String get notAFileAnymore;

  /// No description provided for @scanningForDeletion.
  ///
  /// In en, this message translates to:
  /// **'Scanning for assets that can be safely deleted...'**
  String get scanningForDeletion;

  /// No description provided for @noAssetFilesToDelete.
  ///
  /// In en, this message translates to:
  /// **'No asset files to delete: {name}'**
  String noAssetFilesToDelete(Object name);

  /// No description provided for @allAssetsShared.
  ///
  /// In en, this message translates to:
  /// **'All {count} asset(s) are shared with other mods'**
  String allAssetsShared(Object count);

  /// No description provided for @assetsCanBeDeleted.
  ///
  /// In en, this message translates to:
  /// **'Found {count} asset(s) that can be safely deleted'**
  String assetsCanBeDeleted(Object count);

  /// No description provided for @assetFilesNotDeleted.
  ///
  /// In en, this message translates to:
  /// **'Asset files not deleted: {name}, {reason}'**
  String assetFilesNotDeleted(Object name, Object reason);

  /// No description provided for @errorScanningAssets.
  ///
  /// In en, this message translates to:
  /// **'Error scanning assets: {error}'**
  String errorScanningAssets(Object error);

  /// No description provided for @assetsNotDeletedUnknownUse.
  ///
  /// In en, this message translates to:
  /// **'Asset files not deleted: {name}, it is not known which other mods use them'**
  String assetsNotDeletedUnknownUse(Object name);

  /// No description provided for @detailReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get detailReason;

  /// No description provided for @assetFilesDeleted.
  ///
  /// In en, this message translates to:
  /// **'Asset files deleted: {name}, {files}'**
  String assetFilesDeleted(Object name, Object files);

  /// No description provided for @deletionSkippedUnknownUse.
  ///
  /// In en, this message translates to:
  /// **'Deletion skipped. Duplicate library entries or missing references prevent checking which mods share these assets.'**
  String get deletionSkippedUnknownUse;

  /// No description provided for @deletingAssets.
  ///
  /// In en, this message translates to:
  /// **'Deleting assets...'**
  String get deletingAssets;

  /// No description provided for @deletingAssetFiles.
  ///
  /// In en, this message translates to:
  /// **'Deleting asset files: {name}'**
  String deletingAssetFiles(Object name);

  /// No description provided for @assetsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Successfully deleted {count} asset(s)'**
  String assetsDeleted(Object count);

  /// No description provided for @errorDeletingAssets.
  ///
  /// In en, this message translates to:
  /// **'Error deleting assets: {error}'**
  String errorDeletingAssets(Object error);

  /// No description provided for @fileNotDeleted.
  ///
  /// In en, this message translates to:
  /// **'{name}: {file} not deleted, {reason}'**
  String fileNotDeleted(Object name, Object file, Object reason);

  /// No description provided for @assetListMayBeOld.
  ///
  /// In en, this message translates to:
  /// **'The list of asset files may be old, refresh the library: {reason}'**
  String assetListMayBeOld(Object reason);

  /// No description provided for @fileWord.
  ///
  /// In en, this message translates to:
  /// **'file'**
  String get fileWord;

  /// No description provided for @filesWord.
  ///
  /// In en, this message translates to:
  /// **'files'**
  String get filesWord;

  /// No description provided for @itsPlaceIsNotKnown.
  ///
  /// In en, this message translates to:
  /// **'its place is not known'**
  String get itsPlaceIsNotKnown;

  /// No description provided for @fileDeletedFor.
  ///
  /// In en, this message translates to:
  /// **'{name}: {file} deleted'**
  String fileDeletedFor(Object name, Object file);

  /// No description provided for @itNoLongerExists.
  ///
  /// In en, this message translates to:
  /// **'it no longer exists'**
  String get itNoLongerExists;

  /// No description provided for @openFile.
  ///
  /// In en, this message translates to:
  /// **'Open File'**
  String get openFile;

  /// No description provided for @openInFileExplorer.
  ///
  /// In en, this message translates to:
  /// **'Open in File Explorer'**
  String get openInFileExplorer;

  /// No description provided for @openUrlInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open URL in Browser'**
  String get openUrlInBrowser;

  /// No description provided for @checkIfInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check if invalid'**
  String get checkIfInvalid;

  /// No description provided for @checkIfShared.
  ///
  /// In en, this message translates to:
  /// **'Check if shared'**
  String get checkIfShared;

  /// No description provided for @copyUrl.
  ///
  /// In en, this message translates to:
  /// **'Copy URL'**
  String get copyUrl;

  /// No description provided for @copyFilename.
  ///
  /// In en, this message translates to:
  /// **'Copy Filename'**
  String get copyFilename;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @deleteAssetFile.
  ///
  /// In en, this message translates to:
  /// **'Delete asset file'**
  String get deleteAssetFile;

  /// No description provided for @replaceUrl.
  ///
  /// In en, this message translates to:
  /// **'Replace URL'**
  String get replaceUrl;

  /// No description provided for @urlIsValid.
  ///
  /// In en, this message translates to:
  /// **'URL is valid'**
  String get urlIsValid;

  /// No description provided for @urlIsNotValid.
  ///
  /// In en, this message translates to:
  /// **'URL is not valid'**
  String get urlIsNotValid;

  /// No description provided for @assetNotShared.
  ///
  /// In en, this message translates to:
  /// **'Asset is not shared with other mods'**
  String get assetNotShared;

  /// No description provided for @deleteSharedAssetFile.
  ///
  /// In en, this message translates to:
  /// **'Delete shared asset file'**
  String get deleteSharedAssetFile;

  /// No description provided for @deleteAnywayConfirm.
  ///
  /// In en, this message translates to:
  /// **'{summary}\n\nDelete anyway?'**
  String deleteAnywayConfirm(Object summary);

  /// No description provided for @deleteFileConfirm.
  ///
  /// In en, this message translates to:
  /// **'{warning}Are you sure you want to delete this file?\n\n{file}'**
  String deleteFileConfirm(Object warning, Object file);

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get viewDetails;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @legendTitle.
  ///
  /// In en, this message translates to:
  /// **'Asset file status:\n'**
  String get legendTitle;

  /// No description provided for @legendRed.
  ///
  /// In en, this message translates to:
  /// **'• Red'**
  String get legendRed;

  /// No description provided for @legendMissing.
  ///
  /// In en, this message translates to:
  /// **' - Missing\n'**
  String get legendMissing;

  /// No description provided for @legendGreen.
  ///
  /// In en, this message translates to:
  /// **'• Green'**
  String get legendGreen;

  /// No description provided for @legendDownloaded.
  ///
  /// In en, this message translates to:
  /// **' - Downloaded\n'**
  String get legendDownloaded;

  /// No description provided for @legendBlue.
  ///
  /// In en, this message translates to:
  /// **'• Blue'**
  String get legendBlue;

  /// No description provided for @legendLastSelected.
  ///
  /// In en, this message translates to:
  /// **' - Last selected URL\n\n'**
  String get legendLastSelected;

  /// No description provided for @legendActions.
  ///
  /// In en, this message translates to:
  /// **'Actions:\n'**
  String get legendActions;

  /// No description provided for @selectedModHelp.
  ///
  /// In en, this message translates to:
  /// **'• Left/right-click a URL to see options\n• Double-click a PDF thumbnail to open the file \n• Download button: Attempt to download all missing asset files\n• Backup button: Create and verify a backup of the entry and its available assets\n• Menu button: additional options'**
  String get selectedModHelp;

  /// No description provided for @fileDeleted.
  ///
  /// In en, this message translates to:
  /// **'File deleted'**
  String get fileDeleted;

  /// No description provided for @failedToDeleteFile.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete file'**
  String get failedToDeleteFile;

  /// No description provided for @failedToLoadImage.
  ///
  /// In en, this message translates to:
  /// **'Failed to load image'**
  String get failedToLoadImage;

  /// No description provided for @imagesViewerHelp.
  ///
  /// In en, this message translates to:
  /// **'• Double-click to open image file\n• Left/Right-click to see options'**
  String get imagesViewerHelp;

  /// No description provided for @notDownloadedYet.
  ///
  /// In en, this message translates to:
  /// **'Not downloaded'**
  String get notDownloadedYet;

  /// No description provided for @failedToLoadPdf.
  ///
  /// In en, this message translates to:
  /// **'Failed to load PDF'**
  String get failedToLoadPdf;

  /// No description provided for @sharingUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not every mod could be read, so this file may also be used by another one. Refresh to check again.'**
  String get sharingUnknown;

  /// No description provided for @assetSharedWith.
  ///
  /// In en, this message translates to:
  /// **'This asset is shared with {entries}.'**
  String assetSharedWith(Object entries);

  /// No description provided for @sharedAsset.
  ///
  /// In en, this message translates to:
  /// **'Shared Asset'**
  String get sharedAsset;

  /// No description provided for @notAZipFile.
  ///
  /// In en, this message translates to:
  /// **'Not a ZIP file'**
  String get notAZipFile;

  /// No description provided for @zipListDamaged.
  ///
  /// In en, this message translates to:
  /// **'The list of files is damaged'**
  String get zipListDamaged;

  /// No description provided for @backupStarted.
  ///
  /// In en, this message translates to:
  /// **'Backup started: {name}'**
  String backupStarted(Object name);

  /// No description provided for @backupUnavailableAfterWriting.
  ///
  /// In en, this message translates to:
  /// **'Backup unavailable after writing'**
  String get backupUnavailableAfterWriting;

  /// No description provided for @backupFinishedIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Backup finished without some assets: {name}, {missing} missing, {ambiguous} ambiguous'**
  String backupFinishedIncomplete(
    Object name,
    Object missing,
    Object ambiguous,
  );

  /// No description provided for @detailBackup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get detailBackup;

  /// No description provided for @backupFinishedAndVerified.
  ///
  /// In en, this message translates to:
  /// **'Backup finished and verified: {name}'**
  String backupFinishedAndVerified(Object name);

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup failed: {name}, {reason}'**
  String backupFailed(Object name, Object reason);

  /// No description provided for @upToDate.
  ///
  /// In en, this message translates to:
  /// **'Up to date'**
  String get upToDate;

  /// No description provided for @outOfDate.
  ///
  /// In en, this message translates to:
  /// **'Out of date'**
  String get outOfDate;

  /// No description provided for @assetCountMismatch.
  ///
  /// In en, this message translates to:
  /// **'Asset count mismatch'**
  String get assetCountMismatch;

  /// No description provided for @noBackup.
  ///
  /// In en, this message translates to:
  /// **'No backup'**
  String get noBackup;

  /// No description provided for @nameAscending.
  ///
  /// In en, this message translates to:
  /// **'A-Z'**
  String get nameAscending;

  /// No description provided for @nameDescending.
  ///
  /// In en, this message translates to:
  /// **'Z-A'**
  String get nameDescending;

  /// No description provided for @largest.
  ///
  /// In en, this message translates to:
  /// **'Largest'**
  String get largest;

  /// No description provided for @smallest.
  ///
  /// In en, this message translates to:
  /// **'Smallest'**
  String get smallest;

  /// No description provided for @newest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get newest;

  /// No description provided for @oldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get oldest;

  /// No description provided for @hasMatchingMod.
  ///
  /// In en, this message translates to:
  /// **'Has matching mod'**
  String get hasMatchingMod;

  /// No description provided for @noMatchingMod.
  ///
  /// In en, this message translates to:
  /// **'No matching mod'**
  String get noMatchingMod;

  /// No description provided for @sizeMegabytes.
  ///
  /// In en, this message translates to:
  /// **'{size} MB'**
  String sizeMegabytes(Object size);

  /// No description provided for @loadingBackupFiles.
  ///
  /// In en, this message translates to:
  /// **'Loading backup files'**
  String get loadingBackupFiles;

  /// No description provided for @backupDeleted.
  ///
  /// In en, this message translates to:
  /// **'Backup deleted: {file}'**
  String backupDeleted(Object file);

  /// No description provided for @backupNotDeleted.
  ///
  /// In en, this message translates to:
  /// **'Backup not deleted: {file}, {reason}'**
  String backupNotDeleted(Object file, Object reason);

  /// No description provided for @missingBackupSource.
  ///
  /// In en, this message translates to:
  /// **'Missing backup source'**
  String get missingBackupSource;

  /// No description provided for @sourceOutsideBackupRoot.
  ///
  /// In en, this message translates to:
  /// **'Source outside backup root'**
  String get sourceOutsideBackupRoot;

  /// No description provided for @fileChanged.
  ///
  /// In en, this message translates to:
  /// **'File changed: {path}'**
  String fileChanged(Object path);

  /// No description provided for @unexpectedBackupEntryCount.
  ///
  /// In en, this message translates to:
  /// **'Unexpected backup entry count'**
  String get unexpectedBackupEntryCount;

  /// No description provided for @unexpectedBackupEntryFor.
  ///
  /// In en, this message translates to:
  /// **'Unexpected backup entry for {file}'**
  String unexpectedBackupEntryFor(Object file);

  /// No description provided for @incorrectSizeFor.
  ///
  /// In en, this message translates to:
  /// **'Incorrect size for {file}'**
  String incorrectSizeFor(Object file);

  /// No description provided for @shortReadFor.
  ///
  /// In en, this message translates to:
  /// **'Short read for {file}'**
  String shortReadFor(Object file);

  /// No description provided for @checksumMismatchFor.
  ///
  /// In en, this message translates to:
  /// **'Checksum mismatch for {file}'**
  String checksumMismatchFor(Object file);

  /// No description provided for @aFileAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'A file already exists'**
  String get aFileAlreadyExists;

  /// No description provided for @theExistingBackupChanged.
  ///
  /// In en, this message translates to:
  /// **'The existing backup changed'**
  String get theExistingBackupChanged;

  /// No description provided for @invalidArchiveEntry.
  ///
  /// In en, this message translates to:
  /// **'Invalid archive entry'**
  String get invalidArchiveEntry;

  /// No description provided for @unknownBackupFolder.
  ///
  /// In en, this message translates to:
  /// **'Unknown backup folder'**
  String get unknownBackupFolder;

  /// No description provided for @missingRestoreFolder.
  ///
  /// In en, this message translates to:
  /// **'Missing restore folder'**
  String get missingRestoreFolder;

  /// No description provided for @restoreFolderMismatch.
  ///
  /// In en, this message translates to:
  /// **'Restore folder does not match the entry type'**
  String get restoreFolderMismatch;

  /// No description provided for @expectedOneLibraryJson.
  ///
  /// In en, this message translates to:
  /// **'Expected one library JSON'**
  String get expectedOneLibraryJson;

  /// No description provided for @invalidOrDuplicateRestoreDestination.
  ///
  /// In en, this message translates to:
  /// **'Invalid or duplicate restore destination'**
  String get invalidOrDuplicateRestoreDestination;

  /// No description provided for @linkedRestoreFolder.
  ///
  /// In en, this message translates to:
  /// **'Linked restore folder'**
  String get linkedRestoreFolder;

  /// No description provided for @jsonImportStarted.
  ///
  /// In en, this message translates to:
  /// **'JSON import started: {file}'**
  String jsonImportStarted(Object file);

  /// No description provided for @imageNotImported.
  ///
  /// In en, this message translates to:
  /// **'Image not imported: {reason}'**
  String imageNotImported(Object reason);

  /// No description provided for @detailImage.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get detailImage;

  /// No description provided for @jsonImportFinished.
  ///
  /// In en, this message translates to:
  /// **'JSON import finished: {file}'**
  String jsonImportFinished(Object file);

  /// No description provided for @detailSavedTo.
  ///
  /// In en, this message translates to:
  /// **'Saved to'**
  String get detailSavedTo;

  /// No description provided for @jsonImportFailed.
  ///
  /// In en, this message translates to:
  /// **'JSON import failed: {file}, {reason}'**
  String jsonImportFailed(Object file, Object reason);

  /// No description provided for @importedNotInLibrary.
  ///
  /// In en, this message translates to:
  /// **'Imported, but not in the library yet: {file}. Refresh to add it.'**
  String importedNotInLibrary(Object file);

  /// No description provided for @fileNotRestored.
  ///
  /// In en, this message translates to:
  /// **'{backup}: could not restore {file}, {reason}'**
  String fileNotRestored(Object backup, Object file, Object reason);

  /// No description provided for @importFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed: {file}, {reason}'**
  String importFailed(Object file, Object reason);

  /// No description provided for @importBackupsTitle.
  ///
  /// In en, this message translates to:
  /// **'Import {count} backups?'**
  String importBackupsTitle(Object count);

  /// No description provided for @importTitle.
  ///
  /// In en, this message translates to:
  /// **'Import {backups}?'**
  String importTitle(Object backups);

  /// No description provided for @importAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Import all {backups}?'**
  String importAllTitle(Object backups);

  /// No description provided for @importAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'{backups} will be imported into Tabletop Simulator.\n\nAre you sure?'**
  String importAllConfirm(Object backups);

  /// No description provided for @importButton.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importButton;

  /// No description provided for @deleteBackupConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this backup?\n\n{file}'**
  String deleteBackupConfirm(Object file);

  /// No description provided for @deleteSelectedConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete {backups}?\n\n{warning}'**
  String deleteSelectedConfirm(Object backups, Object warning);

  /// No description provided for @deleteShownTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete the {backups} that the search and filters show?'**
  String deleteShownTitle(Object backups);

  /// No description provided for @deleteAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all {backups}?'**
  String deleteAllTitle(Object backups);

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @deleteAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'{warning}\n\nAre you sure you want to delete {backups}?'**
  String deleteAllConfirm(Object warning, Object backups);

  /// No description provided for @deleteForGood.
  ///
  /// In en, this message translates to:
  /// **'Delete for good'**
  String get deleteForGood;

  /// No description provided for @deletedForGood.
  ///
  /// In en, this message translates to:
  /// **'Backups are deleted for good, not moved to the trash. They can\'t be recovered.'**
  String get deletedForGood;

  /// No description provided for @bulkActionsLimitedHint.
  ///
  /// In en, this message translates to:
  /// **'Bulk actions will apply only to the current selection because of search and/or filters'**
  String get bulkActionsLimitedHint;

  /// No description provided for @importAllBackups.
  ///
  /// In en, this message translates to:
  /// **'Import all'**
  String get importAllBackups;

  /// No description provided for @deleteAllBackups.
  ///
  /// In en, this message translates to:
  /// **'Delete all'**
  String get deleteAllBackups;

  /// No description provided for @bulkActionsOf.
  ///
  /// In en, this message translates to:
  /// **'Bulk actions ({shown}/{total})'**
  String bulkActionsOf(Object shown, Object total);

  /// No description provided for @bulkActions.
  ///
  /// In en, this message translates to:
  /// **'Bulk actions'**
  String get bulkActions;

  /// No description provided for @importBackup.
  ///
  /// In en, this message translates to:
  /// **'Import Backup'**
  String get importBackup;

  /// No description provided for @filtersActive.
  ///
  /// In en, this message translates to:
  /// **'Filters ({count})'**
  String filtersActive(Object count);

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// No description provided for @folders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get folders;

  /// No description provided for @foldersActive.
  ///
  /// In en, this message translates to:
  /// **'Folders ({count})'**
  String foldersActive(Object count);

  /// No description provided for @matchingMod.
  ///
  /// In en, this message translates to:
  /// **'Matching mod'**
  String get matchingMod;

  /// No description provided for @matchingModActive.
  ///
  /// In en, this message translates to:
  /// **'Matching mod ({count})'**
  String matchingModActive(Object count);

  /// No description provided for @selectFolderForBackup.
  ///
  /// In en, this message translates to:
  /// **'Select a folder to backup {name}'**
  String selectFolderForBackup(Object name);

  /// No description provided for @backingUpName.
  ///
  /// In en, this message translates to:
  /// **'Backing up {name}'**
  String backingUpName(Object name);

  /// No description provided for @backupVerificationFor.
  ///
  /// In en, this message translates to:
  /// **'Verifying backup for {name}'**
  String backupVerificationFor(Object name);

  /// No description provided for @command.
  ///
  /// In en, this message translates to:
  /// **'command'**
  String get command;

  /// No description provided for @controlButton.
  ///
  /// In en, this message translates to:
  /// **'control button'**
  String get controlButton;

  /// No description provided for @backupsHelp.
  ///
  /// In en, this message translates to:
  /// **'• Left-click a backup to see what\'s inside and actions\n• Right-click a backup to see the actions here\n• Left-click while holding {key} to select multiple backups\n• A green icon means that the mod, save or saved object is in your library\n• Bulk actions are affected by search and filters'**
  String backupsHelp(Object key);

  /// No description provided for @selectNewFolder.
  ///
  /// In en, this message translates to:
  /// **'Select new folder'**
  String get selectNewFolder;

  /// No description provided for @replace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get replace;

  /// No description provided for @keepMyNewerFile.
  ///
  /// In en, this message translates to:
  /// **'Keep my newer file'**
  String get keepMyNewerFile;

  /// No description provided for @useTheBackupsFile.
  ///
  /// In en, this message translates to:
  /// **'Use the backup\'s file'**
  String get useTheBackupsFile;

  /// No description provided for @askEachTime.
  ///
  /// In en, this message translates to:
  /// **'Ask each time'**
  String get askEachTime;

  /// No description provided for @skipImported.
  ///
  /// In en, this message translates to:
  /// **'Skip backups that are already imported ({count})'**
  String skipImported(Object count);

  /// No description provided for @newerFileQuestion.
  ///
  /// In en, this message translates to:
  /// **'If your JSON file is newer than the one in the backup:'**
  String get newerFileQuestion;

  /// No description provided for @allAlreadyImported.
  ///
  /// In en, this message translates to:
  /// **'All of them are already imported.'**
  String get allAlreadyImported;

  /// No description provided for @assetsImportedEitherWay.
  ///
  /// In en, this message translates to:
  /// **'The asset files are imported either way.'**
  String get assetsImportedEitherWay;

  /// No description provided for @selectFolder.
  ///
  /// In en, this message translates to:
  /// **'Select folder'**
  String get selectFolder;

  /// No description provided for @jsonFilepath.
  ///
  /// In en, this message translates to:
  /// **'JSON filepath: {file}'**
  String jsonFilepath(Object file);

  /// No description provided for @selectJson.
  ///
  /// In en, this message translates to:
  /// **'Select JSON'**
  String get selectJson;

  /// No description provided for @imageFilepath.
  ///
  /// In en, this message translates to:
  /// **'Image filepath: {file}'**
  String imageFilepath(Object file);

  /// No description provided for @clearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get clearSelection;

  /// No description provided for @selectImageOptional.
  ///
  /// In en, this message translates to:
  /// **'Select Image (Optional)'**
  String get selectImageOptional;

  /// No description provided for @savedAsPng.
  ///
  /// In en, this message translates to:
  /// **'Will be saved as: {file}.png'**
  String savedAsPng(Object file);

  /// No description provided for @typeField.
  ///
  /// In en, this message translates to:
  /// **'Type:'**
  String get typeField;

  /// No description provided for @importTo.
  ///
  /// In en, this message translates to:
  /// **'Import to: {folder}'**
  String importTo(Object folder);

  /// No description provided for @conflictTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup is older than your current file'**
  String get conflictTitle;

  /// No description provided for @conflictQuestion.
  ///
  /// In en, this message translates to:
  /// **'The backup for \"{file}\" contains an older version of the file than the one you currently have.\n\nChoose which file to keep:'**
  String conflictQuestion(Object file);

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get notAvailable;

  /// No description provided for @conflictCurrentFile.
  ///
  /// In en, this message translates to:
  /// **'Your current file: {date}\n{assets} asset files'**
  String conflictCurrentFile(Object date, Object assets);

  /// No description provided for @conflictBackupFile.
  ///
  /// In en, this message translates to:
  /// **'Backup file: {date}\n{assets} asset files'**
  String conflictBackupFile(Object date, Object assets);

  /// No description provided for @conflictAssetsNote.
  ///
  /// In en, this message translates to:
  /// **'Either way, the asset files from the backup will be imported — only the JSON file is affected by your choice.'**
  String get conflictAssetsNote;

  /// No description provided for @useBackupJsonFile.
  ///
  /// In en, this message translates to:
  /// **'Use backup JSON file'**
  String get useBackupJsonFile;

  /// No description provided for @keepCurrentJsonFile.
  ///
  /// In en, this message translates to:
  /// **'Keep current JSON file'**
  String get keepCurrentJsonFile;

  /// No description provided for @renameOldBackupsIntro.
  ///
  /// In en, this message translates to:
  /// **'Rename mod backups created by TTS Mod Vault versions 1.0.0 - 1.1.0 to match backup naming format in 1.2.0 to work with Backup State feature'**
  String get renameOldBackupsIntro;

  /// No description provided for @renameOldBackupsHelp.
  ///
  /// In en, this message translates to:
  /// **'TTS Mod Vault versions 1.0.0 - 1.1.0 used a mod backup name format that did not fully match the one used by TTS Mod Backup.\n\nIn version 1.2.0 the Backup State feature has been added and made to work with mod backups created by TTS Mod Backup.\nThis tool can rename mod backups made with TTS Mod Vault 1.0.0 - 1.1.0 to use the new mod backup name format and therefore work with the new Backup State feature.\n\nNote that this applies only to backups of mods and no other types (saves & saved objects)!\nIf you find any issue where the new format does not match what TTS Mod Backup would have created, please let me know (Help -> Help & Feedback).\nApologies for any inconvenience this may have caused, and thank you for your understanding.'**
  String get renameOldBackupsHelp;

  /// No description provided for @currentName.
  ///
  /// In en, this message translates to:
  /// **'Current Name'**
  String get currentName;

  /// No description provided for @fixedName.
  ///
  /// In en, this message translates to:
  /// **'Fixed Name'**
  String get fixedName;

  /// No description provided for @backupFolderMissing.
  ///
  /// In en, this message translates to:
  /// **'Set your backups folder in Settings first!'**
  String get backupFolderMissing;

  /// No description provided for @allFilesAreCorrectlyNamed.
  ///
  /// In en, this message translates to:
  /// **'All files are correctly named!'**
  String get allFilesAreCorrectlyNamed;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAll;

  /// No description provided for @deselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect All'**
  String get deselectAll;

  /// No description provided for @selectedOf.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} selected'**
  String selectedOf(Object count, Object total);

  /// No description provided for @renameOldBackupsAfter.
  ///
  /// In en, this message translates to:
  /// **'Data will be refreshed after renaming files.\nIf a file under new name already exists it will be skipped.'**
  String get renameOldBackupsAfter;

  /// No description provided for @selectFilesToRename.
  ///
  /// In en, this message translates to:
  /// **'Select files to rename'**
  String get selectFilesToRename;

  /// No description provided for @backupStateHint.
  ///
  /// In en, this message translates to:
  /// **'Set a backup folder in Settings to show backup state after a restart or data refresh\nOr disable Backup State feature in Settings to hide this warning'**
  String get backupStateHint;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @backupEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup {name}'**
  String backupEntryTitle(Object name);

  /// No description provided for @backupLocation.
  ///
  /// In en, this message translates to:
  /// **'Backup location:'**
  String get backupLocation;

  /// No description provided for @replaceExisting.
  ///
  /// In en, this message translates to:
  /// **'Replace existing'**
  String get replaceExisting;

  /// No description provided for @downloadMissingAssetsFirst.
  ///
  /// In en, this message translates to:
  /// **'Download missing assets first'**
  String get downloadMissingAssetsFirst;

  /// No description provided for @afterBackup.
  ///
  /// In en, this message translates to:
  /// **'After backup:'**
  String get afterBackup;

  /// No description provided for @setAsDefaultBackupFolder.
  ///
  /// In en, this message translates to:
  /// **'Set as default backup folder'**
  String get setAsDefaultBackupFolder;

  /// No description provided for @defaultFolderHint.
  ///
  /// In en, this message translates to:
  /// **'After the backup finishes, this folder will be saved as your default backup folder and a full data reload will run.'**
  String get defaultFolderHint;

  /// No description provided for @backupTo.
  ///
  /// In en, this message translates to:
  /// **'Backup to: {folder}'**
  String backupTo(Object folder);

  /// No description provided for @noFolderSelected.
  ///
  /// In en, this message translates to:
  /// **'(select folder)'**
  String get noFolderSelected;

  /// No description provided for @backupAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'Backup already exists'**
  String get backupAlreadyExists;

  /// No description provided for @replaceUnknownBackup.
  ///
  /// In en, this message translates to:
  /// **'Replace this file? It can hold assets that are no longer on this computer.\n\n{path}'**
  String replaceUnknownBackup(Object path);

  /// No description provided for @keepIt.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get keepIt;

  /// No description provided for @noBackupsFound.
  ///
  /// In en, this message translates to:
  /// **'No backups found'**
  String get noBackupsFound;

  /// No description provided for @imported.
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get imported;

  /// No description provided for @notImported.
  ///
  /// In en, this message translates to:
  /// **'Not imported'**
  String get notImported;

  /// No description provided for @backupSummary.
  ///
  /// In en, this message translates to:
  /// **'{status}\n{size}\n{assets} asset files\n{date}'**
  String backupSummary(Object status, Object size, Object assets, Object date);

  /// No description provided for @selectABackup.
  ///
  /// In en, this message translates to:
  /// **'Select a backup'**
  String get selectABackup;

  /// No description provided for @countSelected.
  ///
  /// In en, this message translates to:
  /// **'{items} selected'**
  String countSelected(Object items);

  /// No description provided for @backupUnreadable.
  ///
  /// In en, this message translates to:
  /// **'This backup can\'t be read: {reason}'**
  String backupUnreadable(Object reason);

  /// No description provided for @readingTheBackup.
  ///
  /// In en, this message translates to:
  /// **'Reading the backup...'**
  String get readingTheBackup;

  /// No description provided for @backupEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no files in this backup'**
  String get backupEmpty;

  /// No description provided for @noFilesMatchTheSearch.
  ///
  /// In en, this message translates to:
  /// **'No files match the search'**
  String get noFilesMatchTheSearch;

  /// No description provided for @backupOfOlderVersion.
  ///
  /// In en, this message translates to:
  /// **'Older backup of an imported mod'**
  String get backupOfOlderVersion;

  /// No description provided for @importedFitsSeveralEntries.
  ///
  /// In en, this message translates to:
  /// **'Imported, fits several entries'**
  String get importedFitsSeveralEntries;

  /// No description provided for @folderName.
  ///
  /// In en, this message translates to:
  /// **'Folder: {folder}'**
  String folderName(Object folder);

  /// No description provided for @goToEntry.
  ///
  /// In en, this message translates to:
  /// **'Go to {type}'**
  String goToEntry(Object type);

  /// No description provided for @searchFiles.
  ///
  /// In en, this message translates to:
  /// **'Search files'**
  String get searchFiles;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @actionCancelled.
  ///
  /// In en, this message translates to:
  /// **'{action} cancelled: {result}'**
  String actionCancelled(Object action, Object result);

  /// No description provided for @actionFinished.
  ///
  /// In en, this message translates to:
  /// **'{action} finished: {result}'**
  String actionFinished(Object action, Object result);

  /// No description provided for @actionFailedFor.
  ///
  /// In en, this message translates to:
  /// **'{action} failed for {name}: {reason}'**
  String actionFailedFor(Object action, Object name, Object reason);

  /// No description provided for @fileCountsMayBeOld.
  ///
  /// In en, this message translates to:
  /// **'The file counts of other mods may be old, refresh the library: {reason}'**
  String fileCountsMayBeOld(Object reason);

  /// No description provided for @bulkDownloadStarted.
  ///
  /// In en, this message translates to:
  /// **'Bulk download started: {mods}'**
  String bulkDownloadStarted(Object mods);

  /// No description provided for @bulkDownload.
  ///
  /// In en, this message translates to:
  /// **'Bulk download'**
  String get bulkDownload;

  /// No description provided for @downloadingEntry.
  ///
  /// In en, this message translates to:
  /// **'Downloading \"{name}\" ({current}/{total})'**
  String downloadingEntry(Object name, Object current, Object total);

  /// No description provided for @doneOf.
  ///
  /// In en, this message translates to:
  /// **'{count} of {mods} done'**
  String doneOf(Object count, Object mods);

  /// No description provided for @countDownloaded.
  ///
  /// In en, this message translates to:
  /// **'{items} downloaded'**
  String countDownloaded(Object items);

  /// No description provided for @countFailed.
  ///
  /// In en, this message translates to:
  /// **'{items} failed'**
  String countFailed(Object items);

  /// No description provided for @preparingBackupsForAll.
  ///
  /// In en, this message translates to:
  /// **'Preparing backups for all {types}'**
  String preparingBackupsForAll(Object types);

  /// No description provided for @bulkBackupStarted.
  ///
  /// In en, this message translates to:
  /// **'Bulk backup started: {mods}'**
  String bulkBackupStarted(Object mods);

  /// No description provided for @bulkBackup.
  ///
  /// In en, this message translates to:
  /// **'Bulk backup'**
  String get bulkBackup;

  /// No description provided for @backingUpEntry.
  ///
  /// In en, this message translates to:
  /// **'Backing up \"{name}\" ({current}/{total})'**
  String backingUpEntry(Object name, Object current, Object total);

  /// No description provided for @deletingAssetsOfEntry.
  ///
  /// In en, this message translates to:
  /// **'Deleting assets for \"{name}\" ({current}/{total})'**
  String deletingAssetsOfEntry(Object name, Object current, Object total);

  /// No description provided for @backedUpOf.
  ///
  /// In en, this message translates to:
  /// **'{count} of {mods} backed up'**
  String backedUpOf(Object count, Object mods);

  /// No description provided for @countKept.
  ///
  /// In en, this message translates to:
  /// **'{items} kept'**
  String countKept(Object items);

  /// No description provided for @countDeleted.
  ///
  /// In en, this message translates to:
  /// **'{items} deleted'**
  String countDeleted(Object items);

  /// No description provided for @keptFoundBackup.
  ///
  /// In en, this message translates to:
  /// **'{name}: kept a backup that was found in its place. No backup was made and no local files were deleted.'**
  String keptFoundBackup(Object name);

  /// No description provided for @bulkDownloadAndBackupStarted.
  ///
  /// In en, this message translates to:
  /// **'Bulk download and backup started: {mods}'**
  String bulkDownloadAndBackupStarted(Object mods);

  /// No description provided for @bulkDownloadAndBackup.
  ///
  /// In en, this message translates to:
  /// **'Bulk download and backup'**
  String get bulkDownloadAndBackup;

  /// No description provided for @downloadAndBackupEntry.
  ///
  /// In en, this message translates to:
  /// **'Downloading & backing up \"{name}\" ({current}/{total})'**
  String downloadAndBackupEntry(Object name, Object current, Object total);

  /// No description provided for @bulkAssetDeletionStarted.
  ///
  /// In en, this message translates to:
  /// **'Bulk asset deletion started: {mods}'**
  String bulkAssetDeletionStarted(Object mods);

  /// No description provided for @bulkAssetDeletion.
  ///
  /// In en, this message translates to:
  /// **'Bulk asset deletion'**
  String get bulkAssetDeletion;

  /// No description provided for @deletedOf.
  ///
  /// In en, this message translates to:
  /// **'{files} of {mods} deleted'**
  String deletedOf(Object files, Object mods);

  /// No description provided for @bulkUrlCheckStarted.
  ///
  /// In en, this message translates to:
  /// **'Bulk URL check started: {mods}'**
  String bulkUrlCheckStarted(Object mods);

  /// No description provided for @checkingUrls.
  ///
  /// In en, this message translates to:
  /// **'Checking URLs...'**
  String get checkingUrls;

  /// No description provided for @checkingUrlsOfEntry.
  ///
  /// In en, this message translates to:
  /// **'Checking URLs for \"{name}\" ({current}/{total})'**
  String checkingUrlsOfEntry(Object name, Object current, Object total);

  /// No description provided for @bulkUrlCheck.
  ///
  /// In en, this message translates to:
  /// **'Bulk URL check'**
  String get bulkUrlCheck;

  /// No description provided for @checkedOf.
  ///
  /// In en, this message translates to:
  /// **'{count} of {mods} checked'**
  String checkedOf(Object count, Object mods);

  /// No description provided for @countWithProblems.
  ///
  /// In en, this message translates to:
  /// **'{count} with problems'**
  String countWithProblems(Object count);

  /// No description provided for @bulkUrlUpdateStarted.
  ///
  /// In en, this message translates to:
  /// **'Bulk URL update started: {mods}'**
  String bulkUrlUpdateStarted(Object mods);

  /// No description provided for @updatingUrlsOfEntry.
  ///
  /// In en, this message translates to:
  /// **'Updating URLs for \"{name}\" ({current}/{total})'**
  String updatingUrlsOfEntry(Object name, Object current, Object total);

  /// No description provided for @bulkUrlUpdate.
  ///
  /// In en, this message translates to:
  /// **'Bulk URL update'**
  String get bulkUrlUpdate;

  /// No description provided for @changedOf.
  ///
  /// In en, this message translates to:
  /// **'{count} of {mods} changed'**
  String changedOf(Object count, Object mods);

  /// No description provided for @countNotRenamed.
  ///
  /// In en, this message translates to:
  /// **'{items} not renamed'**
  String countNotRenamed(Object items);

  /// No description provided for @bulkUrlUpdateStopped.
  ///
  /// In en, this message translates to:
  /// **'Bulk URL update stopped at {name}: {reason}, {mods} changed before'**
  String bulkUrlUpdateStopped(Object name, Object reason, Object mods);

  /// No description provided for @checkingForModUpdates.
  ///
  /// In en, this message translates to:
  /// **'Checking for mod updates...'**
  String get checkingForModUpdates;

  /// No description provided for @bulkModUpdateStarted.
  ///
  /// In en, this message translates to:
  /// **'Bulk mod update started: {mods}'**
  String bulkModUpdateStarted(Object mods);

  /// No description provided for @updatingEntry.
  ///
  /// In en, this message translates to:
  /// **'Updating \"{name}\" ({current}/{total})'**
  String updatingEntry(Object name, Object current, Object total);

  /// No description provided for @bulkModUpdate.
  ///
  /// In en, this message translates to:
  /// **'Bulk mod update'**
  String get bulkModUpdate;

  /// No description provided for @countUpdated.
  ///
  /// In en, this message translates to:
  /// **'{items} updated'**
  String countUpdated(Object items);

  /// No description provided for @countUpToDate.
  ///
  /// In en, this message translates to:
  /// **'{count} already up to date'**
  String countUpToDate(Object count);

  /// No description provided for @importingBackups.
  ///
  /// In en, this message translates to:
  /// **'Importing backups'**
  String get importingBackups;

  /// No description provided for @importStartedTitle.
  ///
  /// In en, this message translates to:
  /// **'Import of {file}'**
  String importStartedTitle(Object file);

  /// No description provided for @importSeveralTitle.
  ///
  /// In en, this message translates to:
  /// **'Import of {count} backups'**
  String importSeveralTitle(Object count);

  /// No description provided for @actionStarted.
  ///
  /// In en, this message translates to:
  /// **'{action} started'**
  String actionStarted(Object action);

  /// No description provided for @importingEntry.
  ///
  /// In en, this message translates to:
  /// **'Importing \"{file}\" ({current}/{total})'**
  String importingEntry(Object file, Object current, Object total);

  /// No description provided for @countCancelled.
  ///
  /// In en, this message translates to:
  /// **'{items} cancelled'**
  String countCancelled(Object items);

  /// No description provided for @countComplete.
  ///
  /// In en, this message translates to:
  /// **'{count} complete'**
  String countComplete(Object count);

  /// No description provided for @countRestored.
  ///
  /// In en, this message translates to:
  /// **'{items} restored'**
  String countRestored(Object items);

  /// No description provided for @withFailures.
  ///
  /// In en, this message translates to:
  /// **'with failures'**
  String get withFailures;

  /// No description provided for @countWithFailures.
  ///
  /// In en, this message translates to:
  /// **'{count} with failures'**
  String countWithFailures(Object count);

  /// No description provided for @deletionTitle.
  ///
  /// In en, this message translates to:
  /// **'Deletion of {backups}'**
  String deletionTitle(Object backups);

  /// No description provided for @deletingBackups.
  ///
  /// In en, this message translates to:
  /// **'Deleting backups'**
  String get deletingBackups;

  /// No description provided for @deletingEntry.
  ///
  /// In en, this message translates to:
  /// **'Deleting \"{file}\" ({current}/{total})'**
  String deletingEntry(Object file, Object current, Object total);

  /// No description provided for @cancellingDeletionOfBackups.
  ///
  /// In en, this message translates to:
  /// **'Cancelling deletion of backups'**
  String get cancellingDeletionOfBackups;

  /// No description provided for @cancellingUrlCheckForAll.
  ///
  /// In en, this message translates to:
  /// **'Cancelling URL check for all {types}'**
  String cancellingUrlCheckForAll(Object types);

  /// No description provided for @cancellingDownloadOfAll.
  ///
  /// In en, this message translates to:
  /// **'Cancelling download of all {types}'**
  String cancellingDownloadOfAll(Object types);

  /// No description provided for @cancellingImportingBackups.
  ///
  /// In en, this message translates to:
  /// **'Cancelling importing backups'**
  String get cancellingImportingBackups;

  /// No description provided for @cancellingBackupOfAll.
  ///
  /// In en, this message translates to:
  /// **'Cancelling backup of all {types}'**
  String cancellingBackupOfAll(Object types);

  /// No description provided for @cancellingUrlUpdateForAll.
  ///
  /// In en, this message translates to:
  /// **'Cancelling URL update for all {types}'**
  String cancellingUrlUpdateForAll(Object types);

  /// No description provided for @cancellingDownloadBackupOfAll.
  ///
  /// In en, this message translates to:
  /// **'Cancelling download & backup of all {types}'**
  String cancellingDownloadBackupOfAll(Object types);

  /// No description provided for @cancellingUpdatingMods.
  ///
  /// In en, this message translates to:
  /// **'Cancelling updating mods'**
  String get cancellingUpdatingMods;

  /// No description provided for @cancellingAssetDeletionForAll.
  ///
  /// In en, this message translates to:
  /// **'Cancelling asset deletion for all {types}'**
  String cancellingAssetDeletionForAll(Object types);

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @replaceIfOutOfDate.
  ///
  /// In en, this message translates to:
  /// **'Replace if out of date'**
  String get replaceIfOutOfDate;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @deleteNonSharedAssets.
  ///
  /// In en, this message translates to:
  /// **'Delete non-shared assets'**
  String get deleteNonSharedAssets;

  /// No description provided for @deleteAllAssets.
  ///
  /// In en, this message translates to:
  /// **'Delete all assets'**
  String get deleteAllAssets;

  /// No description provided for @bulkActionsPart.
  ///
  /// In en, this message translates to:
  /// **'Bulk actions ({part})'**
  String bulkActionsPart(Object part);

  /// No description provided for @downloadAll.
  ///
  /// In en, this message translates to:
  /// **'Download all'**
  String get downloadAll;

  /// No description provided for @backupAll.
  ///
  /// In en, this message translates to:
  /// **'Backup all'**
  String get backupAll;

  /// No description provided for @downloadBackupAll.
  ///
  /// In en, this message translates to:
  /// **'Download & backup all'**
  String get downloadBackupAll;

  /// No description provided for @updateAllMods.
  ///
  /// In en, this message translates to:
  /// **'Update all mods'**
  String get updateAllMods;

  /// No description provided for @workshopUpdateHint.
  ///
  /// In en, this message translates to:
  /// **'Check for updates and download newer versions from Steam Workshop'**
  String get workshopUpdateHint;

  /// No description provided for @forceUpdate.
  ///
  /// In en, this message translates to:
  /// **'Force update'**
  String get forceUpdate;

  /// No description provided for @forceUpdateHint.
  ///
  /// In en, this message translates to:
  /// **'Re-download all mods even if already up to date'**
  String get forceUpdateHint;

  /// No description provided for @workshopUpdateWarning.
  ///
  /// In en, this message translates to:
  /// **'This feature has been tested with various mods, however it\'s recommended to let\nTabletop Simulator handle updates for subscribed mods to avoid unexpected issues.'**
  String get workshopUpdateWarning;

  /// No description provided for @checkForAllInvalidUrls.
  ///
  /// In en, this message translates to:
  /// **'Check for all invalid URLs'**
  String get checkForAllInvalidUrls;

  /// No description provided for @checkAllUrlsConfirm.
  ///
  /// In en, this message translates to:
  /// **'This checks every asset URL across all listed mods with a network request per asset, which may take a while.\n\nContinue?'**
  String get checkAllUrlsConfirm;

  /// No description provided for @updateAllUrls.
  ///
  /// In en, this message translates to:
  /// **'Update all URLs'**
  String get updateAllUrls;

  /// No description provided for @verifyingBackupProgress.
  ///
  /// In en, this message translates to:
  /// **'Verifying backup ({current}/{total})'**
  String verifyingBackupProgress(Object current, Object total);

  /// No description provided for @cancelAll.
  ///
  /// In en, this message translates to:
  /// **'Cancel all'**
  String get cancelAll;

  /// No description provided for @ifBackupAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'If backup already exists:'**
  String get ifBackupAlreadyExists;

  /// No description provided for @defaultFolderHintBulk.
  ///
  /// In en, this message translates to:
  /// **'After the backups finish, this folder will be saved as your default backup folder and a full data reload will run.'**
  String get defaultFolderHintBulk;

  /// No description provided for @saveNewBackupsTo.
  ///
  /// In en, this message translates to:
  /// **'Save new backups to: {folder}'**
  String saveNewBackupsTo(Object folder);

  /// No description provided for @sharedAssets.
  ///
  /// In en, this message translates to:
  /// **'Shared assets:'**
  String get sharedAssets;

  /// No description provided for @updateCancelled.
  ///
  /// In en, this message translates to:
  /// **'Update Cancelled'**
  String get updateCancelled;

  /// No description provided for @updateComplete.
  ///
  /// In en, this message translates to:
  /// **'Update Complete'**
  String get updateComplete;

  /// No description provided for @updatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get updatedTitle;

  /// No description provided for @upToDateTitle.
  ///
  /// In en, this message translates to:
  /// **'Already Up to Date'**
  String get upToDateTitle;

  /// No description provided for @failedTitle.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get failedTitle;

  /// No description provided for @upToDateSummary.
  ///
  /// In en, this message translates to:
  /// **'Up to Date'**
  String get upToDateSummary;

  /// No description provided for @urlCheckCancelled.
  ///
  /// In en, this message translates to:
  /// **'URL Check Cancelled'**
  String get urlCheckCancelled;

  /// No description provided for @urlCheckIncomplete.
  ///
  /// In en, this message translates to:
  /// **'URL Check Complete with Unreachable Domains'**
  String get urlCheckIncomplete;

  /// No description provided for @urlCheckComplete.
  ///
  /// In en, this message translates to:
  /// **'URL Check Complete'**
  String get urlCheckComplete;

  /// No description provided for @noIssuesInCompletedChecks.
  ///
  /// In en, this message translates to:
  /// **'No issues found in completed checks.'**
  String get noIssuesInCompletedChecks;

  /// No description provided for @allUrlsAreValid.
  ///
  /// In en, this message translates to:
  /// **'All URLs are valid'**
  String get allUrlsAreValid;

  /// No description provided for @copyAllInvalidUrls.
  ///
  /// In en, this message translates to:
  /// **'Copy all invalid URLs'**
  String get copyAllInvalidUrls;

  /// No description provided for @modsWithInvalidUrls.
  ///
  /// In en, this message translates to:
  /// **'Mods with invalid URLs'**
  String get modsWithInvalidUrls;

  /// No description provided for @invalidUrls.
  ///
  /// In en, this message translates to:
  /// **'Invalid URLs'**
  String get invalidUrls;

  /// No description provided for @unreachableDomains.
  ///
  /// In en, this message translates to:
  /// **'Unreachable domains'**
  String get unreachableDomains;

  /// No description provided for @modsChecked.
  ///
  /// In en, this message translates to:
  /// **'Mods checked'**
  String get modsChecked;

  /// No description provided for @invalidAndUnreachable.
  ///
  /// In en, this message translates to:
  /// **'{name} ({invalid} invalid, {unreachable} unreachable)'**
  String invalidAndUnreachable(Object name, Object invalid, Object unreachable);

  /// No description provided for @startingDownload.
  ///
  /// In en, this message translates to:
  /// **'Starting download'**
  String get startingDownload;

  /// No description provided for @downloadStarted.
  ///
  /// In en, this message translates to:
  /// **'Download started: {name}'**
  String downloadStarted(Object name);

  /// No description provided for @andFailed.
  ///
  /// In en, this message translates to:
  /// **', {count} failed'**
  String andFailed(Object count);

  /// No description provided for @downloadedCounts.
  ///
  /// In en, this message translates to:
  /// **'{files} downloaded{failed}'**
  String downloadedCounts(Object files, Object failed);

  /// No description provided for @modDownloadCancelled.
  ///
  /// In en, this message translates to:
  /// **'Download cancelled: {name}, {counts}'**
  String modDownloadCancelled(Object name, Object counts);

  /// No description provided for @modDownloadFinished.
  ///
  /// In en, this message translates to:
  /// **'Download finished: {name}, {counts}'**
  String modDownloadFinished(Object name, Object counts);

  /// No description provided for @assetNotDownloaded.
  ///
  /// In en, this message translates to:
  /// **'{entry}{file} not downloaded, {reason}'**
  String assetNotDownloaded(Object entry, Object file, Object reason);

  /// No description provided for @detailUrl.
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get detailUrl;

  /// No description provided for @downloadingType.
  ///
  /// In en, this message translates to:
  /// **'Downloading {type}'**
  String downloadingType(Object type);

  /// No description provided for @downloadingTypeProgress.
  ///
  /// In en, this message translates to:
  /// **'Downloading {type} {current}/{total}'**
  String downloadingTypeProgress(Object type, Object current, Object total);

  /// No description provided for @serverSentWebPage.
  ///
  /// In en, this message translates to:
  /// **'the server sent a web page instead of the file'**
  String get serverSentWebPage;

  /// No description provided for @checkedDomainsNone.
  ///
  /// In en, this message translates to:
  /// **'Checked 0/{total} domains'**
  String checkedDomainsNone(Object total);

  /// No description provided for @checkedDomains.
  ///
  /// In en, this message translates to:
  /// **'Checked {current}/{total} domains'**
  String checkedDomains(Object current, Object total);

  /// No description provided for @checkedResourcesNone.
  ///
  /// In en, this message translates to:
  /// **'Checked 0/{total} resources'**
  String checkedResourcesNone(Object total);

  /// No description provided for @checkedResources.
  ///
  /// In en, this message translates to:
  /// **'Checked {current}/{total} resources'**
  String checkedResources(Object current, Object total);

  /// No description provided for @urlCheckOfEntryCancelled.
  ///
  /// In en, this message translates to:
  /// **'URL check cancelled: {name}'**
  String urlCheckOfEntryCancelled(Object name);

  /// No description provided for @urlCheckStarted.
  ///
  /// In en, this message translates to:
  /// **'URL check started: {name}'**
  String urlCheckStarted(Object name);

  /// No description provided for @checkedUrlsNone.
  ///
  /// In en, this message translates to:
  /// **'Checked 0/{total} URLs'**
  String checkedUrlsNone(Object total);

  /// No description provided for @checkedUrls.
  ///
  /// In en, this message translates to:
  /// **'Checked {current}/{total} URLs'**
  String checkedUrls(Object current, Object total);

  /// No description provided for @detailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid'**
  String get detailInvalid;

  /// No description provided for @detailUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Unreachable'**
  String get detailUnreachable;

  /// No description provided for @urlCheckOfEntryFinished.
  ///
  /// In en, this message translates to:
  /// **'URL check finished: {name}, no invalid URLs'**
  String urlCheckOfEntryFinished(Object name);

  /// No description provided for @noModsSelected.
  ///
  /// In en, this message translates to:
  /// **'No mods selected'**
  String get noModsSelected;

  /// No description provided for @modUpdateStarted.
  ///
  /// In en, this message translates to:
  /// **'Mod update started: {mods}'**
  String modUpdateStarted(Object mods);

  /// No description provided for @updatingMod.
  ///
  /// In en, this message translates to:
  /// **'Updating {name}'**
  String updatingMod(Object name);

  /// No description provided for @updatingMods.
  ///
  /// In en, this message translates to:
  /// **'Updating mods'**
  String get updatingMods;

  /// No description provided for @updatedNotInLibrary.
  ///
  /// In en, this message translates to:
  /// **'Updated, but not in the library yet: {name}'**
  String updatedNotInLibrary(Object name);

  /// No description provided for @modNotUpdated.
  ///
  /// In en, this message translates to:
  /// **'Mod not updated: {name}, {reason}'**
  String modNotUpdated(Object name, Object reason);

  /// No description provided for @updatingModsProgress.
  ///
  /// In en, this message translates to:
  /// **'Updating mods {current}/{total}'**
  String updatingModsProgress(Object current, Object total);

  /// No description provided for @updatedModsOf.
  ///
  /// In en, this message translates to:
  /// **'Updated {count} of {total} mods'**
  String updatedModsOf(Object count, Object total);

  /// No description provided for @andUpToDate.
  ///
  /// In en, this message translates to:
  /// **' ({count} already up to date)'**
  String andUpToDate(Object count);

  /// No description provided for @oneModUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Mod is already up to date'**
  String get oneModUpToDate;

  /// No description provided for @allModsUpToDate.
  ///
  /// In en, this message translates to:
  /// **'All mods are already up to date'**
  String get allModsUpToDate;

  /// No description provided for @updatedMod.
  ///
  /// In en, this message translates to:
  /// **'Updated {name}'**
  String updatedMod(Object name);

  /// No description provided for @andFailedList.
  ///
  /// In en, this message translates to:
  /// **'\n\nFailed:\n{reasons}'**
  String andFailedList(Object reasons);

  /// No description provided for @modUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Already up to date: {name}'**
  String modUpToDate(Object name);

  /// No description provided for @noModIdsProvided.
  ///
  /// In en, this message translates to:
  /// **'No mod IDs provided'**
  String get noModIdsProvided;

  /// No description provided for @workshopDownloadStarted.
  ///
  /// In en, this message translates to:
  /// **'Workshop download started: {mods}'**
  String workshopDownloadStarted(Object mods);

  /// No description provided for @downloadingMods.
  ///
  /// In en, this message translates to:
  /// **'Downloading mods'**
  String get downloadingMods;

  /// No description provided for @notDownloaded.
  ///
  /// In en, this message translates to:
  /// **'not downloaded'**
  String get notDownloaded;

  /// No description provided for @workshopMod.
  ///
  /// In en, this message translates to:
  /// **'Workshop mod {id}: {reason}'**
  String workshopMod(Object id, Object reason);

  /// No description provided for @downloadingModsProgress.
  ///
  /// In en, this message translates to:
  /// **'Downloading mods {current}/{total}'**
  String downloadingModsProgress(Object current, Object total);

  /// No description provided for @workshopDownloadFinished.
  ///
  /// In en, this message translates to:
  /// **'Workshop download finished: {count} of {mods} downloaded'**
  String workshopDownloadFinished(Object count, Object mods);

  /// No description provided for @workshopDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Workshop download failed: {reason}'**
  String workshopDownloadFailed(Object reason);

  /// No description provided for @errorReason.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorReason(Object error);

  /// No description provided for @cancellingDownloads.
  ///
  /// In en, this message translates to:
  /// **'Cancelling downloads'**
  String get cancellingDownloads;

  /// No description provided for @downloadResults.
  ///
  /// In en, this message translates to:
  /// **'Download Results'**
  String get downloadResults;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @downloadCheckResults.
  ///
  /// In en, this message translates to:
  /// **'Download check results'**
  String get downloadCheckResults;

  /// No description provided for @domainsUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Domains unreachable'**
  String get domainsUnreachable;

  /// No description provided for @domainsUnreachableHelp.
  ///
  /// In en, this message translates to:
  /// **'These domains could not be reached from the current network. Their resources were not marked invalid.'**
  String get domainsUnreachableHelp;

  /// No description provided for @invalidResources.
  ///
  /// In en, this message translates to:
  /// **'Invalid resources'**
  String get invalidResources;

  /// No description provided for @invalidResourcesHelp.
  ///
  /// In en, this message translates to:
  /// **'The domains are reachable, but these resource URLs are invalid.'**
  String get invalidResourcesHelp;

  /// No description provided for @domainReachabilityResults.
  ///
  /// In en, this message translates to:
  /// **'Domain reachability results'**
  String get domainReachabilityResults;

  /// No description provided for @noDomainsFound.
  ///
  /// In en, this message translates to:
  /// **'No domains were found in Mods or Saves.'**
  String get noDomainsFound;

  /// No description provided for @reachabilitySummary.
  ///
  /// In en, this message translates to:
  /// **'{reachable} reachable, {unreachable} unreachable ({total} total)'**
  String reachabilitySummary(
    Object reachable,
    Object unreachable,
    Object total,
  );

  /// No description provided for @reachable.
  ///
  /// In en, this message translates to:
  /// **'Reachable'**
  String get reachable;

  /// No description provided for @unreachable.
  ///
  /// In en, this message translates to:
  /// **'Unreachable'**
  String get unreachable;

  /// No description provided for @downloadCancelled.
  ///
  /// In en, this message translates to:
  /// **'Download cancelled'**
  String get downloadCancelled;

  /// No description provided for @cleanupStillRuns.
  ///
  /// In en, this message translates to:
  /// **' The selected cleanup will still run for archived files.'**
  String get cleanupStillRuns;

  /// No description provided for @backupAfterCancelQuestion.
  ///
  /// In en, this message translates to:
  /// **'Back up the files available for \"{name}\"? Missing files will be left out.{cleanup}'**
  String backupAfterCancelQuestion(Object name, Object cleanup);

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @backUpAvailableFiles.
  ///
  /// In en, this message translates to:
  /// **'Back up available files'**
  String get backUpAvailableFiles;

  /// No description provided for @cancellingUrlCheck.
  ///
  /// In en, this message translates to:
  /// **'Cancelling URL check'**
  String get cancellingUrlCheck;

  /// No description provided for @invalidUrlsOf.
  ///
  /// In en, this message translates to:
  /// **'Invalid URLs: {count}'**
  String invalidUrlsOf(Object count);

  /// No description provided for @noInvalidUrlsReachable.
  ///
  /// In en, this message translates to:
  /// **'No invalid URLs found on reachable domains'**
  String get noInvalidUrlsReachable;

  /// No description provided for @noInvalidUrlsCancelled.
  ///
  /// In en, this message translates to:
  /// **'No invalid URLs found before cancelling'**
  String get noInvalidUrlsCancelled;

  /// No description provided for @domainsUnreachableOf.
  ///
  /// In en, this message translates to:
  /// **'Domains unreachable: {count}'**
  String domainsUnreachableOf(Object count);

  /// No description provided for @reCheck.
  ///
  /// In en, this message translates to:
  /// **'Re-check'**
  String get reCheck;

  /// No description provided for @updateUrlsHelp.
  ///
  /// In en, this message translates to:
  /// **'The Update URLs feature works by replacing the beginning of URLs, or even entire URLs, of \"Old prefix\" with \"New prefix\"\n\nYou can enter multiple old prefixes by separating them with the | pipe symbol\nIn Settings you can create Update URLs presets which will then be available here\n\nUsing single old prefix:\n• Old prefix: http://pastebin.com/raw.php?i=\n• New prefix: https://pastebin.com/raw/\n\nIf your mod contains: http://pastebin.com/raw.php?i=1234, http://pastebin.com/raw.php?i=example\nThey will be updated to: https://pastebin.com/raw/1234, https://pastebin.com/raw/example\n\nUsing multiple old prefixes:\n• Old prefixes: http://pastebin.com/raw.php?i=|http://pastebin.com/raw/|http://pastebin.com/\n• New prefix: https://pastebin.com/raw/\n\nIf your mod contains: http://pastebin.com/raw.php?i=abcd, http://pastebin.com/raw/5678, http://pastebin.com/example2\nThey will be updated to: https://pastebin.com/raw/abcd, https://pastebin.com/raw/5678, https://pastebin.com/raw/example2'**
  String get updateUrlsHelp;

  /// No description provided for @updateUrlsInstruction.
  ///
  /// In en, this message translates to:
  /// **'You can enter multiple old prefixes by separating them with the | pipe symbol\n\nFor example: http://pastebin.com/raw.php?i=|http://pastebin.com/raw/|http://pastebin.com/\nThere must be exactly one new prefix, for example: https://pastebin.com/raw/'**
  String get updateUrlsInstruction;

  /// No description provided for @missing.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get missing;

  /// No description provided for @complete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get complete;

  /// No description provided for @recentlyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Recently updated'**
  String get recentlyUpdated;

  /// No description provided for @missingAssets.
  ///
  /// In en, this message translates to:
  /// **'Missing assets'**
  String get missingAssets;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @loadingTheLibrary.
  ///
  /// In en, this message translates to:
  /// **'Loading the library'**
  String get loadingTheLibrary;

  /// No description provided for @couldNotClearTheCache.
  ///
  /// In en, this message translates to:
  /// **'Could not clear the cache: {error}'**
  String couldNotClearTheCache(Object error);

  /// No description provided for @couldNotLoadBackups.
  ///
  /// In en, this message translates to:
  /// **'Could not load backups: {error}'**
  String couldNotLoadBackups(Object error);

  /// No description provided for @libraryNotLoaded.
  ///
  /// In en, this message translates to:
  /// **'Library not loaded: {reason}'**
  String libraryNotLoaded(Object reason);

  /// No description provided for @libraryLoaded.
  ///
  /// In en, this message translates to:
  /// **'Library loaded: {counts}'**
  String libraryLoaded(Object counts);

  /// No description provided for @andSkipped.
  ///
  /// In en, this message translates to:
  /// **', {count} skipped'**
  String andSkipped(Object count);

  /// No description provided for @libraryPartiallyLoaded.
  ///
  /// In en, this message translates to:
  /// **'Library partially loaded: {counts}{skipped}'**
  String libraryPartiallyLoaded(Object counts, Object skipped);

  /// No description provided for @detailProblems.
  ///
  /// In en, this message translates to:
  /// **'Problems'**
  String get detailProblems;

  /// No description provided for @detailSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get detailSkipped;

  /// No description provided for @refreshToRetryIndexing.
  ///
  /// In en, this message translates to:
  /// **'Refresh to retry indexing'**
  String get refreshToRetryIndexing;

  /// No description provided for @notSavedAsMod.
  ///
  /// In en, this message translates to:
  /// **'Not saved as mod: {name}, {reason}'**
  String notSavedAsMod(Object name, Object reason);

  /// No description provided for @detailFolder.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get detailFolder;

  /// No description provided for @fileNameInvalid.
  ///
  /// In en, this message translates to:
  /// **'the file name is not valid'**
  String get fileNameInvalid;

  /// No description provided for @jsonExistsInFolder.
  ///
  /// In en, this message translates to:
  /// **'{file}.json already exists in the folder'**
  String jsonExistsInFolder(Object file);

  /// No description provided for @imageNotCopied.
  ///
  /// In en, this message translates to:
  /// **'Image not copied: {name}, {reason}'**
  String imageNotCopied(Object name, Object reason);

  /// No description provided for @savedNotInLibrary.
  ///
  /// In en, this message translates to:
  /// **'Saved, but not in the library yet: {name}. Refresh to add it.'**
  String savedNotInLibrary(Object name);

  /// No description provided for @savedAsMod.
  ///
  /// In en, this message translates to:
  /// **'Saved as mod: {name}'**
  String savedAsMod(Object name);

  /// No description provided for @entryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted {type}: {name}'**
  String entryDeleted(Object type, Object name);

  /// No description provided for @fileNotRenamed.
  ///
  /// In en, this message translates to:
  /// **'{name}: {file} not renamed, {reason}'**
  String fileNotRenamed(Object name, Object file, Object reason);

  /// No description provided for @urlsChangedFileIncomplete.
  ///
  /// In en, this message translates to:
  /// **'URLs changed, but the file is not complete'**
  String get urlsChangedFileIncomplete;

  /// No description provided for @urlsNotUpdatedFileIncomplete.
  ///
  /// In en, this message translates to:
  /// **'URLs not updated, the file is not complete'**
  String get urlsNotUpdatedFileIncomplete;

  /// No description provided for @urlReplaced.
  ///
  /// In en, this message translates to:
  /// **'URL replaced: {name}'**
  String urlReplaced(Object name);

  /// No description provided for @detailOldUrl.
  ///
  /// In en, this message translates to:
  /// **'Old URL'**
  String get detailOldUrl;

  /// No description provided for @detailNewUrl.
  ///
  /// In en, this message translates to:
  /// **'New URL'**
  String get detailNewUrl;

  /// No description provided for @urlNotReplaced.
  ///
  /// In en, this message translates to:
  /// **'URL not replaced: {name}, {reason}'**
  String urlNotReplaced(Object name, Object reason);

  /// No description provided for @entryHasNoName.
  ///
  /// In en, this message translates to:
  /// **'Not renamed: {name} has no \"SaveName\" to change'**
  String entryHasNoName(Object name);

  /// No description provided for @backupNotRenamed.
  ///
  /// In en, this message translates to:
  /// **'Backup not renamed: {backup}. It is missing, in use, or the new name is taken, and may no longer match {name}.'**
  String backupNotRenamed(Object backup, Object name);

  /// No description provided for @entryRenamed.
  ///
  /// In en, this message translates to:
  /// **'Renamed: {name} is now {newName}'**
  String entryRenamed(Object name, Object newName);

  /// No description provided for @entryNotRenamed.
  ///
  /// In en, this message translates to:
  /// **'Not renamed: {name}, {reason}'**
  String entryNotRenamed(Object name, Object reason);

  /// No description provided for @urlUpdateStarted.
  ///
  /// In en, this message translates to:
  /// **'URL update started: {name}'**
  String urlUpdateStarted(Object name);

  /// No description provided for @urlsNotUpdated.
  ///
  /// In en, this message translates to:
  /// **'URLs not updated: {name}, {reason}'**
  String urlsNotUpdated(Object name, Object reason);

  /// No description provided for @urlUpdateNothingToChange.
  ///
  /// In en, this message translates to:
  /// **'URL update finished: {name}, nothing to change'**
  String urlUpdateNothingToChange(Object name);

  /// No description provided for @urlUpdateFinishedNotRenamed.
  ///
  /// In en, this message translates to:
  /// **'URL update finished: {name}, {files} not renamed'**
  String urlUpdateFinishedNotRenamed(Object name, Object files);

  /// No description provided for @urlUpdateFinished.
  ///
  /// In en, this message translates to:
  /// **'URL update finished: {name}'**
  String urlUpdateFinished(Object name);

  /// No description provided for @expectedACompleteJsonObject.
  ///
  /// In en, this message translates to:
  /// **'Expected a complete JSON object'**
  String get expectedACompleteJsonObject;

  /// No description provided for @bytesRead.
  ///
  /// In en, this message translates to:
  /// **'Only {count} of {total} bytes read'**
  String bytesRead(Object count, Object total);

  /// No description provided for @couldNotRecoverWorkshopFile.
  ///
  /// In en, this message translates to:
  /// **'Could not recover Workshop file: {error}'**
  String couldNotRecoverWorkshopFile(Object error);

  /// No description provided for @incompleteScanOf.
  ///
  /// In en, this message translates to:
  /// **'Incomplete scan of {folder}: {error}'**
  String incompleteScanOf(Object folder, Object error);

  /// No description provided for @libraryFolderUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Library folder unavailable'**
  String get libraryFolderUnavailable;

  /// No description provided for @listingItemsToLoad.
  ///
  /// In en, this message translates to:
  /// **'Creating lists of items to load'**
  String get listingItemsToLoad;

  /// No description provided for @emptyEntryDefinition.
  ///
  /// In en, this message translates to:
  /// **'Empty entry definition'**
  String get emptyEntryDefinition;

  /// No description provided for @couldNotReadEntryMetadata.
  ///
  /// In en, this message translates to:
  /// **'Could not read entry metadata'**
  String get couldNotReadEntryMetadata;

  /// No description provided for @loadingAllCounts.
  ///
  /// In en, this message translates to:
  /// **'Loading {mods} mods, {saves} saves and {savedObjects} saved objects'**
  String loadingAllCounts(Object mods, Object saves, Object savedObjects);

  /// No description provided for @loadingModsAndSaves.
  ///
  /// In en, this message translates to:
  /// **'Loading {mods} mods and {saves} saves'**
  String loadingModsAndSaves(Object mods, Object saves);

  /// No description provided for @loadingExistingAssetFiles.
  ///
  /// In en, this message translates to:
  /// **'Loading existing asset files'**
  String get loadingExistingAssetFiles;

  /// No description provided for @modSingular.
  ///
  /// In en, this message translates to:
  /// **'mod'**
  String get modSingular;

  /// No description provided for @saveSingular.
  ///
  /// In en, this message translates to:
  /// **'save'**
  String get saveSingular;

  /// No description provided for @savedObjectSingular.
  ///
  /// In en, this message translates to:
  /// **'saved object'**
  String get savedObjectSingular;

  /// No description provided for @modsTitle.
  ///
  /// In en, this message translates to:
  /// **'Mods'**
  String get modsTitle;

  /// No description provided for @savesTitle.
  ///
  /// In en, this message translates to:
  /// **'Saves'**
  String get savesTitle;

  /// No description provided for @savedObjectsGroup.
  ///
  /// In en, this message translates to:
  /// **'Saved objects'**
  String get savedObjectsGroup;

  /// No description provided for @modPlural.
  ///
  /// In en, this message translates to:
  /// **'mods'**
  String get modPlural;

  /// No description provided for @savePlural.
  ///
  /// In en, this message translates to:
  /// **'saves'**
  String get savePlural;

  /// No description provided for @savedObjectPlural.
  ///
  /// In en, this message translates to:
  /// **'saved objects'**
  String get savedObjectPlural;

  /// No description provided for @backupButton.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backupButton;

  /// No description provided for @viewImages.
  ///
  /// In en, this message translates to:
  /// **'View Images'**
  String get viewImages;

  /// No description provided for @checkForInvalidUrls.
  ///
  /// In en, this message translates to:
  /// **'Check for invalid URLs'**
  String get checkForInvalidUrls;

  /// No description provided for @copyMissingUrls.
  ///
  /// In en, this message translates to:
  /// **'Copy missing URLs'**
  String get copyMissingUrls;

  /// No description provided for @noMissingAssetsFound.
  ///
  /// In en, this message translates to:
  /// **'No missing assets found'**
  String get noMissingAssetsFound;

  /// No description provided for @deleteAssetFiles.
  ///
  /// In en, this message translates to:
  /// **'Delete asset files'**
  String get deleteAssetFiles;

  /// No description provided for @sharedAssetsKept.
  ///
  /// In en, this message translates to:
  /// **'\n\nAssets shared with other {entries} will NOT be deleted.'**
  String sharedAssetsKept(Object entries);

  /// No description provided for @updateUrls.
  ///
  /// In en, this message translates to:
  /// **'Update URLs'**
  String get updateUrls;

  /// No description provided for @onlySharedAssets.
  ///
  /// In en, this message translates to:
  /// **'All assets are shared with other mods. Check the box below to delete them anyway.'**
  String get onlySharedAssets;

  /// No description provided for @thisActionCannotBeUndone.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get thisActionCannotBeUndone;

  /// No description provided for @sharedAssetsDetails.
  ///
  /// In en, this message translates to:
  /// **'Shared Assets Details'**
  String get sharedAssetsDetails;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @copyAll.
  ///
  /// In en, this message translates to:
  /// **'Copy All'**
  String get copyAll;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @downloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get downloaded;

  /// No description provided for @selectEntry.
  ///
  /// In en, this message translates to:
  /// **'Select a {type}'**
  String selectEntry(Object type);

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid'**
  String get invalid;

  /// No description provided for @showUrls.
  ///
  /// In en, this message translates to:
  /// **'Show URLs'**
  String get showUrls;

  /// No description provided for @showThumbnails.
  ///
  /// In en, this message translates to:
  /// **'Show thumbnails'**
  String get showThumbnails;

  /// No description provided for @audioHidden.
  ///
  /// In en, this message translates to:
  /// **'hidden'**
  String get audioHidden;

  /// No description provided for @audioShown.
  ///
  /// In en, this message translates to:
  /// **'shown'**
  String get audioShown;

  /// No description provided for @audioUsesGlobal.
  ///
  /// In en, this message translates to:
  /// **'Using global setting ({state})'**
  String audioUsesGlobal(Object state);

  /// No description provided for @overrideShowAudioAssets.
  ///
  /// In en, this message translates to:
  /// **'Override: Show audio assets'**
  String get overrideShowAudioAssets;

  /// No description provided for @overrideHideAudioAssets.
  ///
  /// In en, this message translates to:
  /// **'Override: Hide audio assets'**
  String get overrideHideAudioAssets;

  /// No description provided for @useGlobalSetting.
  ///
  /// In en, this message translates to:
  /// **'Use global setting'**
  String get useGlobalSetting;

  /// No description provided for @showAudio.
  ///
  /// In en, this message translates to:
  /// **'Show audio'**
  String get showAudio;

  /// No description provided for @hideAudio.
  ///
  /// In en, this message translates to:
  /// **'Hide audio'**
  String get hideAudio;

  /// No description provided for @audioSettingNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Audio setting not saved: {name}, {reason}'**
  String audioSettingNotSaved(Object name, Object reason);

  /// No description provided for @downloadMissingOfType.
  ///
  /// In en, this message translates to:
  /// **'Download all missing {type}'**
  String downloadMissingOfType(Object type);

  /// No description provided for @pleaseEnterAValidName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid name'**
  String get pleaseEnterAValidName;

  /// No description provided for @renameEntry.
  ///
  /// In en, this message translates to:
  /// **'Rename {type}'**
  String renameEntry(Object type);

  /// No description provided for @renameHint.
  ///
  /// In en, this message translates to:
  /// **'Updates the \"SaveName\" inside the JSON file. The JSON file name is not changed.'**
  String get renameHint;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @renameBackupToo.
  ///
  /// In en, this message translates to:
  /// **'Rename the backup file to keep it matching this {type}'**
  String renameBackupToo(Object type);

  /// No description provided for @renameButton.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get renameButton;

  /// No description provided for @currentUrl.
  ///
  /// In en, this message translates to:
  /// **'Current URL:'**
  String get currentUrl;

  /// No description provided for @newUrl.
  ///
  /// In en, this message translates to:
  /// **'New URL:'**
  String get newUrl;

  /// No description provided for @enterNewUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter new URL'**
  String get enterNewUrl;

  /// No description provided for @renameExistingFile.
  ///
  /// In en, this message translates to:
  /// **'Rename existing file'**
  String get renameExistingFile;

  /// No description provided for @editsJsonFile.
  ///
  /// In en, this message translates to:
  /// **'This action will edit your {type} JSON file'**
  String editsJsonFile(Object type);

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @saveAsMod.
  ///
  /// In en, this message translates to:
  /// **'Save as Mod'**
  String get saveAsMod;

  /// No description provided for @saveAsModHint.
  ///
  /// In en, this message translates to:
  /// **'Copies this save\'s file and image into the selected folder so it appears as a mod.\nThe original save is kept.'**
  String get saveAsModHint;

  /// No description provided for @fileName.
  ///
  /// In en, this message translates to:
  /// **'File name'**
  String get fileName;

  /// No description provided for @saveToFolder.
  ///
  /// In en, this message translates to:
  /// **'Save to: {folder}'**
  String saveToFolder(Object folder);

  /// No description provided for @pleaseEnterAValidFileName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid file name'**
  String get pleaseEnterAValidFileName;

  /// No description provided for @hideExample.
  ///
  /// In en, this message translates to:
  /// **'Hide example'**
  String get hideExample;

  /// No description provided for @showExample.
  ///
  /// In en, this message translates to:
  /// **'Show example'**
  String get showExample;

  /// No description provided for @copyPipeSymbolToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copy | pipe symbol to clipboard'**
  String get copyPipeSymbolToClipboard;

  /// No description provided for @oldPrefix.
  ///
  /// In en, this message translates to:
  /// **'Old prefix'**
  String get oldPrefix;

  /// No description provided for @newPrefix.
  ///
  /// In en, this message translates to:
  /// **'New prefix'**
  String get newPrefix;

  /// No description provided for @renameExistingAssetFiles.
  ///
  /// In en, this message translates to:
  /// **'Rename existing asset files'**
  String get renameExistingAssetFiles;

  /// No description provided for @editsJsonFiles.
  ///
  /// In en, this message translates to:
  /// **'This action will edit your {type} JSON files'**
  String editsJsonFiles(Object type);

  /// No description provided for @statusFilter.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusFilter;

  /// No description provided for @typeFilter.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get typeFilter;

  /// No description provided for @assets.
  ///
  /// In en, this message translates to:
  /// **'Assets'**
  String get assets;

  /// No description provided for @assetsActive.
  ///
  /// In en, this message translates to:
  /// **'Assets ({count})'**
  String assetsActive(Object count);

  /// No description provided for @noFoldersAvailable.
  ///
  /// In en, this message translates to:
  /// **'No folders available'**
  String get noFoldersAvailable;

  /// No description provided for @backups.
  ///
  /// In en, this message translates to:
  /// **'Backups'**
  String get backups;

  /// No description provided for @backupsActive.
  ///
  /// In en, this message translates to:
  /// **'Backups ({count})'**
  String backupsActive(Object count);

  /// No description provided for @assetsDownloadedSomeInvalid.
  ///
  /// In en, this message translates to:
  /// **'All available assets downloaded\n{count} invalid resource URL(s)'**
  String assetsDownloadedSomeInvalid(Object count);

  /// No description provided for @allAssetsDownloaded.
  ///
  /// In en, this message translates to:
  /// **'All assets downloaded'**
  String get allAssetsDownloaded;

  /// No description provided for @audioAlwaysHiddenCard.
  ///
  /// In en, this message translates to:
  /// **'Override: hide audio assets'**
  String get audioAlwaysHiddenCard;

  /// No description provided for @backupCounts.
  ///
  /// In en, this message translates to:
  /// **'\n\nBackup asset files count: {inBackup}\nExisting asset files count: {existing}'**
  String backupCounts(Object inBackup, Object existing);

  /// No description provided for @backupDates.
  ///
  /// In en, this message translates to:
  /// **'Update: {updated}\nBackup: {backedUp}{counts}'**
  String backupDates(Object updated, Object backedUp, Object counts);

  /// No description provided for @openSteamWorkshopPage.
  ///
  /// In en, this message translates to:
  /// **'Open Steam Workshop page'**
  String get openSteamWorkshopPage;

  /// No description provided for @updateFromSteamWorkshop.
  ///
  /// In en, this message translates to:
  /// **'Update from Steam Workshop'**
  String get updateFromSteamWorkshop;

  /// No description provided for @copyName.
  ///
  /// In en, this message translates to:
  /// **'Copy Name'**
  String get copyName;

  /// No description provided for @goToBackup.
  ///
  /// In en, this message translates to:
  /// **'Go to Backup'**
  String get goToBackup;

  /// No description provided for @openBackupInFileExplorer.
  ///
  /// In en, this message translates to:
  /// **'Open Backup in File Explorer'**
  String get openBackupInFileExplorer;

  /// No description provided for @copyBackupFilename.
  ///
  /// In en, this message translates to:
  /// **'Copy Backup Filename'**
  String get copyBackupFilename;

  /// No description provided for @deleteBackup.
  ///
  /// In en, this message translates to:
  /// **'Delete Backup'**
  String get deleteBackup;

  /// No description provided for @backupGone.
  ///
  /// In en, this message translates to:
  /// **'The backup is no longer there'**
  String get backupGone;

  /// No description provided for @finishActionFirst.
  ///
  /// In en, this message translates to:
  /// **'Finish your current action before viewing images'**
  String get finishActionFirst;

  /// No description provided for @updateMod.
  ///
  /// In en, this message translates to:
  /// **'Update mod'**
  String get updateMod;

  /// No description provided for @workshopUpdateHintOne.
  ///
  /// In en, this message translates to:
  /// **'Check for updates and download newer version from Steam Workshop'**
  String get workshopUpdateHintOne;

  /// No description provided for @forceUpdateHintOne.
  ///
  /// In en, this message translates to:
  /// **'Re-download mod even if already up to date'**
  String get forceUpdateHintOne;

  /// No description provided for @deleteEntryConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete\n{name}?'**
  String deleteEntryConfirm(Object name);

  /// No description provided for @libraryPartlyLoadedNotice.
  ///
  /// In en, this message translates to:
  /// **'Library partially loaded · {count} skipped'**
  String libraryPartlyLoadedNotice(Object count);

  /// No description provided for @viewLoadIssues.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get viewLoadIssues;

  /// No description provided for @libraryLoadIssues.
  ///
  /// In en, this message translates to:
  /// **'Library load issues'**
  String get libraryLoadIssues;

  /// No description provided for @modsHelp.
  ///
  /// In en, this message translates to:
  /// **'• Left-click a {type} to see assets and actions\n• Right-click a {type} to see additional actions\n• Left-click while holding {key} to select multiple {types}\n• Hovering over the backup icon on {types} shows times and file count mismatches\n• Hovering over the Mods/Saves selector shows the number of Mods and Saves\n• Bulk actions are affected by search and filters'**
  String modsHelp(Object type, Object key, Object types);

  /// No description provided for @savedObjectsTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved Objects'**
  String get savedObjectsTitle;

  /// No description provided for @entriesSelected.
  ///
  /// In en, this message translates to:
  /// **'{count} {types} selected'**
  String entriesSelected(Object count, Object types);

  /// No description provided for @downloadBackup.
  ///
  /// In en, this message translates to:
  /// **'Download & Backup'**
  String get downloadBackup;

  /// No description provided for @updateMods.
  ///
  /// In en, this message translates to:
  /// **'Update mods'**
  String get updateMods;

  /// No description provided for @deleteAssets.
  ///
  /// In en, this message translates to:
  /// **'Delete assets'**
  String get deleteAssets;

  /// No description provided for @checkSelectedUrlsConfirm.
  ///
  /// In en, this message translates to:
  /// **'This checks every asset URL across all selected mods with a network request per asset, which may take a while.\n\nContinue?'**
  String get checkSelectedUrlsConfirm;

  /// No description provided for @accessDenied.
  ///
  /// In en, this message translates to:
  /// **'access denied'**
  String get accessDenied;

  /// No description provided for @notFound.
  ///
  /// In en, this message translates to:
  /// **'not found'**
  String get notFound;

  /// No description provided for @tooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'too many requests'**
  String get tooManyRequests;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'server error'**
  String get serverError;

  /// No description provided for @httpCode.
  ///
  /// In en, this message translates to:
  /// **'HTTP {code}'**
  String httpCode(Object code);

  /// No description provided for @httpCodeMeaning.
  ///
  /// In en, this message translates to:
  /// **'HTTP {code}, {meaning}'**
  String httpCodeMeaning(Object code, Object meaning);

  /// No description provided for @serverTooSlow.
  ///
  /// In en, this message translates to:
  /// **'the server took too long to answer'**
  String get serverTooSlow;

  /// No description provided for @serverUnreachable.
  ///
  /// In en, this message translates to:
  /// **'could not connect to the server'**
  String get serverUnreachable;

  /// No description provided for @theServerIsNotTrusted.
  ///
  /// In en, this message translates to:
  /// **'the server is not trusted'**
  String get theServerIsNotTrusted;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'cancelled'**
  String get statusCancelled;

  /// No description provided for @theDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'the download failed'**
  String get theDownloadFailed;

  /// No description provided for @info.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get info;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @detailJson.
  ///
  /// In en, this message translates to:
  /// **'JSON'**
  String get detailJson;

  /// No description provided for @detailMod.
  ///
  /// In en, this message translates to:
  /// **'Mod'**
  String get detailMod;

  /// No description provided for @copyDetails.
  ///
  /// In en, this message translates to:
  /// **'Copy details'**
  String get copyDetails;

  /// No description provided for @noLogFile.
  ///
  /// In en, this message translates to:
  /// **'There is no log file at {path}'**
  String noLogFile(Object path);

  /// No description provided for @closeTheLog.
  ///
  /// In en, this message translates to:
  /// **'Close the log'**
  String get closeTheLog;

  /// No description provided for @openTheLog.
  ///
  /// In en, this message translates to:
  /// **'Open the log'**
  String get openTheLog;

  /// No description provided for @log.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get log;

  /// No description provided for @copyWhatIsShown.
  ///
  /// In en, this message translates to:
  /// **'Copy what is shown'**
  String get copyWhatIsShown;

  /// No description provided for @clearLogHint.
  ///
  /// In en, this message translates to:
  /// **'Clear the panel. The log file stays.'**
  String get clearLogHint;

  /// No description provided for @openTheLogFile.
  ///
  /// In en, this message translates to:
  /// **'Open the log file'**
  String get openTheLogFile;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @clearTheFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear the filter'**
  String get clearTheFilter;

  /// No description provided for @nothingMatchesTheFilters.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches the filters'**
  String get nothingMatchesTheFilters;

  /// No description provided for @nothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet'**
  String get nothingYet;

  /// No description provided for @copiedTheDetails.
  ///
  /// In en, this message translates to:
  /// **'Copied the details'**
  String get copiedTheDetails;

  /// No description provided for @notInLibraryAnymore.
  ///
  /// In en, this message translates to:
  /// **'{name} is no longer in the library'**
  String notInLibraryAnymore(Object name);

  /// No description provided for @jumpToLatest.
  ///
  /// In en, this message translates to:
  /// **'Jump to latest'**
  String get jumpToLatest;

  /// No description provided for @invalidBackupsFolder.
  ///
  /// In en, this message translates to:
  /// **'Invalid Backups folder'**
  String get invalidBackupsFolder;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @interfaceSettings.
  ///
  /// In en, this message translates to:
  /// **'Interface'**
  String get interfaceSettings;

  /// No description provided for @networkSettings.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get networkSettings;

  /// No description provided for @featureSettings.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get featureSettings;

  /// No description provided for @updateUrlsPresets.
  ///
  /// In en, this message translates to:
  /// **'Update URLs Presets'**
  String get updateUrlsPresets;

  /// No description provided for @couldNotSaveSettings.
  ///
  /// In en, this message translates to:
  /// **'Could not save settings: {error}'**
  String couldNotSaveSettings(Object error);

  /// No description provided for @fontSizeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a number between 1 and 99'**
  String get fontSizeInvalid;

  /// No description provided for @resetToDefaults.
  ///
  /// In en, this message translates to:
  /// **'Reset to defaults'**
  String get resetToDefaults;

  /// No description provided for @modsFolder.
  ///
  /// In en, this message translates to:
  /// **'Mods Folder'**
  String get modsFolder;

  /// No description provided for @subfoldersIncluded.
  ///
  /// In en, this message translates to:
  /// **'All subfolders of the chosen folder are included\nData will be refreshed if saving changes to a folder'**
  String get subfoldersIncluded;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @savesFolder.
  ///
  /// In en, this message translates to:
  /// **'Saves Folder'**
  String get savesFolder;

  /// No description provided for @allowCustomSavesFolderPath.
  ///
  /// In en, this message translates to:
  /// **'Allow custom Saves folder path'**
  String get allowCustomSavesFolderPath;

  /// No description provided for @customSavesFolderHint.
  ///
  /// In en, this message translates to:
  /// **'When enabled, the Saves folder is not required to be named \"Saves\"'**
  String get customSavesFolderHint;

  /// No description provided for @backupsFolder.
  ///
  /// In en, this message translates to:
  /// **'Backups Folder'**
  String get backupsFolder;

  /// No description provided for @backupsFolderHint.
  ///
  /// In en, this message translates to:
  /// **'Backup Folder is required for Backup State feature to work after a restart or data refresh\nSubfolders are searched for backups, but linked folders are not\nData will be refreshed if saving changes to a folder'**
  String get backupsFolderHint;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @excludedSubfolders.
  ///
  /// In en, this message translates to:
  /// **'Excluded subfolders'**
  String get excludedSubfolders;

  /// No description provided for @excludedSubfoldersHint.
  ///
  /// In en, this message translates to:
  /// **'Subfolders inside Mods, Saves, and Saved Objects listed here will not be processed\nThe library refreshes when you save changes\nNames are case-sensitive'**
  String get excludedSubfoldersHint;

  /// No description provided for @addSubfolderName.
  ///
  /// In en, this message translates to:
  /// **'Add subfolder name'**
  String get addSubfolderName;

  /// No description provided for @checkForUpdatesOnStart.
  ///
  /// In en, this message translates to:
  /// **'Check for updates on start'**
  String get checkForUpdatesOnStart;

  /// No description provided for @showSavedObjects.
  ///
  /// In en, this message translates to:
  /// **'Show Saved Objects'**
  String get showSavedObjects;

  /// No description provided for @showSavedObjectsHint.
  ///
  /// In en, this message translates to:
  /// **'Show Saved Objects next to Mods and Saves. The library refreshes when you save changes.'**
  String get showSavedObjectsHint;

  /// No description provided for @forceJsonName.
  ///
  /// In en, this message translates to:
  /// **'Force JSON name in Backup filename'**
  String get forceJsonName;

  /// No description provided for @forceJsonNameHint.
  ///
  /// In en, this message translates to:
  /// **'By default, the JSON filename is included in the Mod backup filename only if the JSON filename is a number.\nThis setting has no effect on backups of Saves and Saved Objects because they already always include the JSON filename.\n\nMod backup filenames example:\nJSON file name: 1234.json + Mod name: ExampleGame => Backup name: ExampleGame (1234).ttsmod\nJSON file name: test.json + Mod name: ExampleGame => Backup name: ExampleGame.ttsmod\n\nBy enabling this setting, the JSON filename will be included even if it\'s not a number.\nJSON file name: test.json + Mod name: ExampleGame => Backup name: ExampleGame (test).ttsmod\n\nAdditionally, when this setting is enabled and the tool tries to find a matching backup file, it will first try to find it\nby name containing the JSON filename (ExampleGame (test).ttsmod). If that fails, it will try to find it without\nthe JSON filename (ExampleGame.ttsmod).'**
  String get forceJsonNameHint;

  /// No description provided for @showBackupState.
  ///
  /// In en, this message translates to:
  /// **'Show Backup State'**
  String get showBackupState;

  /// No description provided for @showBackupStateHint.
  ///
  /// In en, this message translates to:
  /// **'Backups Folder is required to show Backup State after a restart or data refresh'**
  String get showBackupStateHint;

  /// No description provided for @excludeAudioAssets.
  ///
  /// In en, this message translates to:
  /// **'Exclude audio assets'**
  String get excludeAudioAssets;

  /// No description provided for @excludeAudioHint.
  ///
  /// In en, this message translates to:
  /// **'When enabled, audio assets will not be available for download and backup unless modified on per-mod basis\nData will be refreshed after changing this setting'**
  String get excludeAudioHint;

  /// No description provided for @presetsSavedHint.
  ///
  /// In en, this message translates to:
  /// **'Presets are saved when you press the \"Save\" button'**
  String get presetsSavedHint;

  /// No description provided for @addPreset.
  ///
  /// In en, this message translates to:
  /// **'Add preset'**
  String get addPreset;

  /// No description provided for @oldPrefixOf.
  ///
  /// In en, this message translates to:
  /// **'Old prefix: {prefix}'**
  String oldPrefixOf(Object prefix);

  /// No description provided for @newPrefixOf.
  ///
  /// In en, this message translates to:
  /// **'New prefix: {prefix}'**
  String newPrefixOf(Object prefix);

  /// No description provided for @modsAsList.
  ///
  /// In en, this message translates to:
  /// **'Display mods as a list instead of grid'**
  String get modsAsList;

  /// No description provided for @backupsAsList.
  ///
  /// In en, this message translates to:
  /// **'Display backups as a list instead of grid'**
  String get backupsAsList;

  /// No description provided for @modNamesOnCards.
  ///
  /// In en, this message translates to:
  /// **'Display mod names on grid cards'**
  String get modNamesOnCards;

  /// No description provided for @pdfThumbnails.
  ///
  /// In en, this message translates to:
  /// **'Show PDF thumbnails instead of URLs'**
  String get pdfThumbnails;

  /// No description provided for @pdfThumbnailsHint.
  ///
  /// In en, this message translates to:
  /// **'Sets the default view for the PDF section when a mod is opened\nYou can still toggle between URLs and thumbnails'**
  String get pdfThumbnailsHint;

  /// No description provided for @defaultModSort.
  ///
  /// In en, this message translates to:
  /// **'Default mod sort'**
  String get defaultModSort;

  /// No description provided for @defaultBackupSort.
  ///
  /// In en, this message translates to:
  /// **'Default backup sort'**
  String get defaultBackupSort;

  /// No description provided for @assetUrlFontSize.
  ///
  /// In en, this message translates to:
  /// **'Asset URL font size'**
  String get assetUrlFontSize;

  /// No description provided for @fontSizeHelp.
  ///
  /// In en, this message translates to:
  /// **'Range: 1-99 (up to 1 decimal place)\nDefault value: 12.0'**
  String get fontSizeHelp;

  /// No description provided for @numberOfConcurrentDownloads.
  ///
  /// In en, this message translates to:
  /// **'Number of concurrent downloads'**
  String get numberOfConcurrentDownloads;

  /// No description provided for @concurrentDownloadsHint.
  ///
  /// In en, this message translates to:
  /// **'Lower the value if you experience working URLs failing to download when downloading from multiple URLs at once\nDefault value: 5'**
  String get concurrentDownloadsHint;

  /// No description provided for @checkingDomains.
  ///
  /// In en, this message translates to:
  /// **'Checking domains...'**
  String get checkingDomains;

  /// No description provided for @checkAllDomains.
  ///
  /// In en, this message translates to:
  /// **'Check all Mods and Saves domains'**
  String get checkAllDomains;

  /// No description provided for @checkAllDomainsHint.
  ///
  /// In en, this message translates to:
  /// **'Checks every unique domain referenced by Mods and Saves, including excluded domains. Any HTTP response means the domain is reachable.'**
  String get checkAllDomainsHint;

  /// No description provided for @excludedDomains.
  ///
  /// In en, this message translates to:
  /// **'Excluded domains'**
  String get excludedDomains;

  /// No description provided for @excludedDomainsHint.
  ///
  /// In en, this message translates to:
  /// **'Domains listed here are excluded from asset downloads\nExample: imgur.com\nNames are case-sensitive'**
  String get excludedDomainsHint;

  /// No description provided for @addDomainName.
  ///
  /// In en, this message translates to:
  /// **'Add domain name'**
  String get addDomainName;

  /// No description provided for @addPresetTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Preset'**
  String get addPresetTitle;

  /// No description provided for @editPreset.
  ///
  /// In en, this message translates to:
  /// **'Edit Preset'**
  String get editPreset;

  /// No description provided for @presetLabel.
  ///
  /// In en, this message translates to:
  /// **'Preset Label'**
  String get presetLabel;

  /// No description provided for @oldUrlPrefix.
  ///
  /// In en, this message translates to:
  /// **'Old URL Prefix'**
  String get oldUrlPrefix;

  /// No description provided for @newUrlPrefix.
  ///
  /// In en, this message translates to:
  /// **'New URL Prefix'**
  String get newUrlPrefix;

  /// No description provided for @sizeBytes.
  ///
  /// In en, this message translates to:
  /// **'{bytes} B'**
  String sizeBytes(Object bytes);

  /// No description provided for @unitKilobytes.
  ///
  /// In en, this message translates to:
  /// **'KB'**
  String get unitKilobytes;

  /// No description provided for @unitMegabytes.
  ///
  /// In en, this message translates to:
  /// **'MB'**
  String get unitMegabytes;

  /// No description provided for @sizeGigabytes.
  ///
  /// In en, this message translates to:
  /// **'{size} GB'**
  String sizeGigabytes(Object size);

  /// No description provided for @textCopied.
  ///
  /// In en, this message translates to:
  /// **'{text} copied to clipboard'**
  String textCopied(Object text);

  /// No description provided for @selectLocalFolder.
  ///
  /// In en, this message translates to:
  /// **'Select a folder on the local file system.'**
  String get selectLocalFolder;

  /// No description provided for @libraryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the library.\n{error}'**
  String libraryLoadFailed(Object error);

  /// No description provided for @filesChangedDuringTheCopy.
  ///
  /// In en, this message translates to:
  /// **'Files changed during the copy'**
  String get filesChangedDuringTheCopy;

  /// No description provided for @notDownloadedFromIcloud.
  ///
  /// In en, this message translates to:
  /// **'Not downloaded from iCloud'**
  String get notDownloadedFromIcloud;

  /// No description provided for @theCopyIsDifferent.
  ///
  /// In en, this message translates to:
  /// **'The copy is different'**
  String get theCopyIsDifferent;

  /// No description provided for @anotherCopyOpen.
  ///
  /// In en, this message translates to:
  /// **'Another copy of TTS Mod Vault is open. Close it first.'**
  String get anotherCopyOpen;

  /// No description provided for @theFolderIsNotThere.
  ///
  /// In en, this message translates to:
  /// **'The folder is not there'**
  String get theFolderIsNotThere;

  /// No description provided for @variableNotSet.
  ///
  /// In en, this message translates to:
  /// **'{variable} is not set'**
  String variableNotSet(Object variable);

  /// No description provided for @downloadedModSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Mod downloaded successfully: {name}'**
  String downloadedModSuccessfully(Object name);

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get unknownError;

  /// No description provided for @downloadedModsOf.
  ///
  /// In en, this message translates to:
  /// **'Downloaded {count} of {total} mods successfully'**
  String downloadedModsOf(Object count, Object total);

  /// No description provided for @downloadedList.
  ///
  /// In en, this message translates to:
  /// **'\nSuccessfully downloaded:'**
  String get downloadedList;

  /// No description provided for @failedList.
  ///
  /// In en, this message translates to:
  /// **'\nFailed:'**
  String get failedList;

  /// No description provided for @enterModIds.
  ///
  /// In en, this message translates to:
  /// **'Enter mod ID(s) separated by comma'**
  String get enterModIds;

  /// No description provided for @incompleteWorkshopJson.
  ///
  /// In en, this message translates to:
  /// **'Incomplete Workshop JSON'**
  String get incompleteWorkshopJson;

  /// No description provided for @expectedARegularFile.
  ///
  /// In en, this message translates to:
  /// **'Expected a regular file'**
  String get expectedARegularFile;

  /// No description provided for @workshopInstallUnresolved.
  ///
  /// In en, this message translates to:
  /// **'Resolve previous Workshop installation before updating'**
  String get workshopInstallUnresolved;

  /// No description provided for @workshopJsonNotReplaced.
  ///
  /// In en, this message translates to:
  /// **'Windows could not replace Workshop JSON'**
  String get workshopJsonNotReplaced;

  /// No description provided for @invalidWorkshopId.
  ///
  /// In en, this message translates to:
  /// **'Invalid Workshop ID'**
  String get invalidWorkshopId;

  /// No description provided for @workshopHttpError.
  ///
  /// In en, this message translates to:
  /// **'Workshop returned HTTP {code}'**
  String workshopHttpError(Object code);

  /// No description provided for @notATabletopMod.
  ///
  /// In en, this message translates to:
  /// **'Not an available Tabletop Simulator mod'**
  String get notATabletopMod;

  /// No description provided for @workshopUpdateTimeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Workshop update time unavailable'**
  String get workshopUpdateTimeUnavailable;

  /// No description provided for @workshopFileUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Workshop file unavailable'**
  String get workshopFileUnavailable;

  /// No description provided for @notOnWorkshop.
  ///
  /// In en, this message translates to:
  /// **'Mod is not available on the Workshop'**
  String get notOnWorkshop;

  /// No description provided for @savedRefreshReason.
  ///
  /// In en, this message translates to:
  /// **'JSON saved. Refresh the library: {reason}'**
  String savedRefreshReason(Object reason);

  /// No description provided for @savedRefreshToFinish.
  ///
  /// In en, this message translates to:
  /// **'JSON saved. Refresh the library to finish indexing.'**
  String get savedRefreshToFinish;

  /// No description provided for @bsonDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to download BSON from {url}'**
  String bsonDownloadFailed(Object url);

  /// No description provided for @emptyWorkshopData.
  ///
  /// In en, this message translates to:
  /// **'Empty Workshop data'**
  String get emptyWorkshopData;

  /// No description provided for @modCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 mod} other{{count} mods}}'**
  String modCount(int count);

  /// No description provided for @saveCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 save} other{{count} saves}}'**
  String saveCount(int count);

  /// No description provided for @savedObjectCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 saved object} other{{count} saved objects}}'**
  String savedObjectCount(int count);

  /// No description provided for @fileCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file} other{{count} files}}'**
  String fileCount(int count);

  /// No description provided for @folderCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 folder} other{{count} folders}}'**
  String folderCount(int count);

  /// No description provided for @assetFileCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 asset file} other{{count} asset files}}'**
  String assetFileCount(int count);

  /// No description provided for @existingBackupCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 existing backup} other{{count} existing backups}}'**
  String existingBackupCount(int count);

  /// No description provided for @deletionProblemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 deletion problem} other{{count} deletion problems}}'**
  String deletionProblemCount(int count);

  /// No description provided for @problemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 problem} other{{count} problems}}'**
  String problemCount(int count);

  /// No description provided for @invalidUrlCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 invalid URL} other{{count} invalid URLs}}'**
  String invalidUrlCount(int count);

  /// No description provided for @unreachableDomainCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 unreachable domain} other{{count} unreachable domains}}'**
  String unreachableDomainCount(int count);

  /// No description provided for @backupCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 backup} other{{count} backups}}'**
  String backupCount(int count);

  /// No description provided for @missingFiles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 missing file} other{{count} missing files}}'**
  String missingFiles(int count);

  /// No description provided for @copiedMissingUrls.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Copied 1 missing URL to clipboard} other{Copied {count} missing URLs to clipboard}}'**
  String copiedMissingUrls(int count);

  /// No description provided for @alsoDeleteShared.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Also delete 1 shared asset} other{Also delete {count} shared assets}}'**
  String alsoDeleteShared(int count);

  /// No description provided for @newProblems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new problem} other{{count} new problems}}'**
  String newProblems(int count);

  /// No description provided for @copiedLogEntries.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Copied 1 log entry} other{Copied {count} log entries}}'**
  String copiedLogEntries(int count);

  /// No description provided for @renameFiles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Rename 1 file} other{Rename {count} files}}'**
  String renameFiles(int count);

  /// No description provided for @deleteUnsharedAsset.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} asset file that is only used by this mod?'**
  String deleteUnsharedAsset(Object count);

  /// No description provided for @deleteUnsharedAssets.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} asset files that are only used by this mod?'**
  String deleteUnsharedAssets(Object count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
