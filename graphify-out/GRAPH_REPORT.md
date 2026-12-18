# Graph Report - TTS-Mod-Vault  (2026-12-18)

## Corpus Check
- 196 files · ~72,203 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2097 nodes · 3708 edges · 128 communities (111 shown, 17 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- zip_central_directory_reader.dart
- package:material_ui/material_ui.dart
- existing_backups.dart
- storage.dart
- app_localizations.dart
- backup_state.dart
- library_loader.dart
- bulk_url_check_results_dialog.dart
- mod_context_menu.dart
- bulk_actions.dart
- download.dart
- settings_dialog.dart
- pdf_thumbnail.dart
- mod.dart
- package:tts_mod_vault/src/library/mod.dart
- settingsProvider
- settings_state.dart
- actionInProgressProvider
- selected_mod_view.dart
- my_application.cc
- sort_and_filter.dart
- library.dart
- backup_writer.dart
- select_directories_widget_test.dart
- graphify.py
- dart:ui
- library_providers.dart
- delete_assets_test.dart
- package:tts_mod_vault/src/library/library_providers.dart
- directories_state.dart
- modsProvider
- backup.dart
- workshop_install.dart
- AppDelegate
- HookConsumerWidget
- delete_assets_state.dart
- sort_and_filter_state.dart
- workshop_test.dart
- sidebar.dart
- download_validation_dialog.dart
- debug_console.dart
- List
- workshop_file.dart
- bulk_actions_state.dart
- utils.cpp
- StatelessWidget
- asset_index.dart
- delete_assets.dart
- backup_lookup.dart
- directories.dart
- download_by_id_result.dart
- Win32Window
- win32_window.cpp
- backup_cache.dart
- package:tts_mod_vault/src/storage/storage_providers.dart
- help_dialog.dart
- backup_sort_and_filter_state.dart
- mod_update_result.dart
- url_check_results_dialog.dart
- selected_mod_actions_menu.dart
- dart:io
- release_check.dart
- cleanup.dart
- asset_deletion.dart
- storageProvider
- bulkActionsProvider
- restore_test.dart
- return
- custom_tooltip.dart
- desktop_picker_test.dart
- library_identity_test.dart
- .MessageHandler
- url_replacement_preset.dart
- app_providers.dart
- asset_name.dart
- backups_page.dart
- existing_backups_state.dart
- import_backup.dart
- settings.dart
- desktop_picker.dart
- WindowClassRegistrar
- ConsumerWidget
- FlutterWindow
- Sidebar
- editable_list.dart
- confirmation.dart
- backup_catalog_test.dart
- .MessageHandler
- backup_writer_test.dart
- package:hive_ce_flutter/hive_flutter.dart
- asset_index_state.dart
- library_state.dart
- files.dart
- dart:typed_data
- startup_update.dart
- main.dart
- app.dart
- asset_lists.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- Storage
- package:flutter_test/flutter_test.dart
- cleanup_state.dart
- update_dialog.dart
- rename_old_backups_dialog.dart
- error_message.dart
- changelog.dart
- mods_list.dart
- message_progress_indicator.dart
- links.dart
- String?
- asset_extension.dart
- section_header.dart
- clipboard.dart
- Size
- backup_status.dart
- url_help.dart
- _PresetEditorDialog
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 57 edges
2. `settingsProvider` - 44 edges
3. `actionInProgressProvider` - 37 edges
4. `directoriesProvider` - 36 edges
5. `selectedModTypeProvider` - 30 edges
6. `Win32Window` - 26 edges
7. `storageProvider` - 24 edges
8. `downloadProvider` - 18 edges
9. `ModsStateNotifier` - 15 edges
10. `Mod` - 15 edges

## Surprising Connections (you probably didn't know these)
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/library/library.dart
- `_Storage` --inherits--> `Storage`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/storage/storage.dart
- `_Storage` --inherits--> `Storage`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/storage/storage.dart
- `_buildHeader` --references--> `actionInProgressProvider`  [EXTRACTED]
  lib/src/library/ui/details/selected_mod_view.dart → lib/src/app/app_providers.dart

## Import Cycles
- None detected.

## Communities (128 total, 17 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, allProcessedMods, allStorageUpdates, assetKeys, assets, _assetUrlRegex, batches, buildAssetListsFromUrls (+89 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "zip_central_directory_reader.dart"
Cohesion: 0.04
Nodes (38): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+30 more)

### Community 3 - "package:material_ui/material_ui.dart"
Cohesion: 0.08
Nodes (11): initialModsDirExists, initialSavesDirExists, darkTheme, cleanUpNotifier, cleanUpState, message, mod, showUpdateUrlsDialog (+3 more)

### Community 4 - "existing_backups.dart"
Cohesion: 0.05
Nodes (33): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+25 more)

### Community 5 - "storage.dart"
Cohesion: 0.05
Nodes (42): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+34 more)

### Community 6 - "app_localizations.dart"
Cohesion: 0.05
Nodes (28): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter, copyWith, filename, filepath, fileSize (+20 more)

### Community 7 - "backup_state.dart"
Cohesion: 0.05
Nodes (37): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+29 more)

### Community 8 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 9 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.05
Nodes (30): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains, navigator, presentDownloads, presentUpdates (+22 more)

### Community 10 - "mod_context_menu.dart"
Cohesion: 0.09
Nodes (16): Asset, asset, type, asset, showBackupContextMenu, asset, assetType, mod (+8 more)

### Community 11 - "bulk_actions.dart"
Cohesion: 0.07
Nodes (36): deleteAssetsProvider, DeleteAssetsNotifier, backupProvider, BackupProgressBar, useBackupSnackbar, backupAllMods, _cancelAllBackups, cancelBulkAction (+28 more)

### Community 12 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 13 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 14 - "pdf_thumbnail.dart"
Cohesion: 0.06
Nodes (21): _acquire, _active, completer, doc, _maxConcurrent, _release, _renderDpi, renderPdfFirstPage (+13 more)

### Community 15 - "mod.dart"
Cohesion: 0.06
Nodes (31): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, cacheUpdate, createdAtTimestamp (+23 more)

### Community 16 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.12
Nodes (12): ExistingBackup, BackupLocationChoice, mod, backup, build, backup, BackupsListItem, build (+4 more)

### Community 17 - "settingsProvider"
Cohesion: 0.13
Nodes (29): build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt, updateChecksProvider, existingAssetListsProvider (+21 more)

### Community 18 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 19 - "actionInProgressProvider"
Cohesion: 0.12
Nodes (29): actionInProgressProvider, backupSortAndFilterProvider, _publish, BackupFilterButton, build, BackupSortButton, build, build (+21 more)

### Community 20 - "selected_mod_view.dart"
Cohesion: 0.08
Nodes (19): type, fileExists, filePath, AssetTypeEnum, url, asset, _AssetItem, assets (+11 more)

### Community 21 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 22 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 23 - "library.dart"
Cohesion: 0.08
Nodes (24): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetListsFromUrls, _getAssetMapByType, _getAssetsByType, getCompleteMod (+16 more)

### Community 24 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 25 - "select_directories_widget_test.dart"
Cohesion: 0.08
Nodes (18): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+10 more)

### Community 26 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 27 - "dart:ui"
Cohesion: 0.11
Nodes (13): buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog, summaryParts, result, showBackupConfirmDialog, PostBackupDeletionEnum (+5 more)

### Community 28 - "library_providers.dart"
Cohesion: 0.10
Nodes (18): allMods, data, filteredMods, list, map, modsByPath, modsState, modType (+10 more)

### Community 29 - "delete_assets_test.dart"
Cohesion: 0.10
Nodes (18): build, bundle, container, deleteUnshared, duplicate, getAllModUrls, getModUrlsBulk, image (+10 more)

### Community 31 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 32 - "modsProvider"
Cohesion: 0.16
Nodes (17): ExistingAssetsNotifier, CleanupNotifier, BackupSortAndFilterNotifier, BulkActionsNotifier, SortAndFilterNotifier, modsProvider, multiModsProvider, build (+9 more)

### Community 33 - "backup.dart"
Cohesion: 0.16
Nodes (6): ref, resetMessage, _resolveSources, _runWriter, bulkActionLimited, main

### Community 34 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 35 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 36 - "HookConsumerWidget"
Cohesion: 0.14
Nodes (17): selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage (+9 more)

### Community 37 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 38 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 39 - "workshop_test.dart"
Cohesion: 0.11
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 40 - "sidebar.dart"
Cohesion: 0.12
Nodes (9): icon, isDisabled, isExpanded, label, onPressed, width, JsonConflictChoice, result (+1 more)

### Community 41 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+7 more)

### Community 42 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 43 - "List"
Cohesion: 0.14
Nodes (8): label, subtypes, backups, BackupsGrid, build, backups, BackupsList, build

### Community 44 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 45 - "bulk_actions_state.dart"
Cohesion: 0.14
Nodes (12): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+4 more)

### Community 46 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 47 - "StatelessWidget"
Cohesion: 0.14
Nodes (12): _GradientDivider, _SidebarItem, build, HelpTooltip, _ResultHeading, _MissingFilesButton, _OpenImagesViewerButton, SettingsFeaturesColumn (+4 more)

### Community 48 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 49 - "delete_assets.dart"
Cohesion: 0.14
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _ownershipWarning (+3 more)

### Community 50 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 51 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 52 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 53 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 54 - "win32_window.cpp"
Cohesion: 0.19
Nodes (4): Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 55 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 56 - "package:tts_mod_vault/src/storage/storage_providers.dart"
Cohesion: 0.17
Nodes (7): container, entry, file, main, container, main, root

### Community 57 - "help_dialog.dart"
Cohesion: 0.17
Nodes (8): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, HelpMenu

### Community 58 - "backup_sort_and_filter_state.dart"
Cohesion: 0.15
Nodes (11): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel (+3 more)

### Community 59 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 60 - "url_check_results_dialog.dart"
Cohesion: 0.15
Nodes (12): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, showUrlCheckResults (+4 more)

### Community 61 - "selected_mod_actions_menu.dart"
Cohesion: 0.15
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 62 - "dart:io"
Cohesion: 0.18
Nodes (7): build, path, header, main, main, read, root

### Community 63 - "release_check.dart"
Cohesion: 0.17
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 64 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 65 - "asset_deletion.dart"
Cohesion: 0.17
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 66 - "storageProvider"
Cohesion: 0.17
Nodes (12): getModsSharingAsset, updateUrlPrefixesAllMods, checkAllModAndSaveDomains, deleteMod, getUrlsByMod, _indexEntry, setAudioVisibility, updateSelectedMod (+4 more)

### Community 67 - "bulkActionsProvider"
Cohesion: 0.18
Nodes (12): BackupNotifier, createBackup, existingBackupsProvider, build, RenameOldBackupsDialog, bulkActionsProvider, _BulkActionsDropDownButton, build (+4 more)

### Community 68 - "restore_test.dart"
Cohesion: 0.17
Nodes (11): archive, container, image, importer, main, mods, newer, older (+3 more)

### Community 69 - "return"
Cohesion: 0.20
Nodes (4): dio, dioProvider, dio, main

### Community 70 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 71 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 72 - "library_identity_test.dart"
Cohesion: 0.18
Nodes (9): byPath, container, failWrites, fixture, main, restart, root, saveModCache (+1 more)

### Community 74 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 75 - "app_providers.dart"
Cohesion: 0.18
Nodes (9): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+1 more)

### Community 76 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 77 - "backups_page.dart"
Cohesion: 0.20
Nodes (5): filteredBackupsProvider, _BackupsTitle, build, BackupsView, build

### Community 78 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 79 - "import_backup.dart"
Cohesion: 0.18
Nodes (5): importBackupFromPath, importJson, _indexImport, ref, height

### Community 80 - "settings.dart"
Cohesion: 0.20
Nodes (4): initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 81 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 82 - "WindowClassRegistrar"
Cohesion: 0.18
Nodes (4): Win32Window::Destroy(), WindowClassRegistrar, class_registered_, instance_

### Community 83 - "ConsumerWidget"
Cohesion: 0.20
Nodes (7): BackupsPage, DownloadProgressBar, UrlCheckProgressBar, build, mods, ModsGrid, ModsColumn

### Community 84 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 85 - "Sidebar"
Cohesion: 0.29
Nodes (10): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, Vault, cleanupProvider (+2 more)

### Community 87 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 88 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 89 - "backup_catalog_test.dart"
Cohesion: 0.20
Nodes (8): add, addMod, backups, catalog, container, main, paths, root

### Community 91 - "backup_writer_test.dart"
Cohesion: 0.22
Nodes (6): main, root, send, source, target, write

### Community 92 - "package:hive_ce_flutter/hive_flutter.dart"
Cohesion: 0.22
Nodes (4): _Directory, main, openStorage, root

### Community 93 - "asset_index_state.dart"
Cohesion: 0.22
Nodes (7): assetBundles, audio, copyWith, ExistingAssetsListsState, images, models, pdf

### Community 94 - "library_state.dart"
Cohesion: 0.22
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 95 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 97 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 98 - "startup_update.dart"
Cohesion: 0.25
Nodes (6): _checkingManually, child, clear, manual, start, _startup

### Community 99 - "main.dart"
Cohesion: 0.25
Nodes (6): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize

### Community 101 - "asset_lists.dart"
Cohesion: 0.25
Nodes (7): assetBundles, AssetLists, audio, copyWith, images, models, pdf

### Community 102 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 103 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 104 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 106 - "Storage"
Cohesion: 0.29
Nodes (6): BackupCache, Storage, _Cache, _Storage, _Storage, _Storage

### Community 108 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 109 - "update_dialog.dart"
Cohesion: 0.33
Nodes (3): latestVersion, result, showDownloadLatestVersionDialog

### Community 110 - "rename_old_backups_dialog.dart"
Cohesion: 0.33
Nodes (5): fixed, fixFilename, index, original, RenameData

### Community 111 - "error_message.dart"
Cohesion: 0.33
Nodes (4): build, e, ErrorMessage, onRetry

### Community 112 - "changelog.dart"
Cohesion: 0.40
Nodes (3): CHANGE, getChangelog, showChangelogDialog

### Community 113 - "mods_list.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsList

### Community 114 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 115 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 118 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 119 - "clipboard.dart"
Cohesion: 0.50
Nodes (3): copyToClipboard, setData, showSnackBarAfterCopying

### Community 120 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1223 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1218 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1397 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **17 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DirectoriesNotifier` connect `modsProvider` to `storageProvider`, `directories.dart`, `settings_dialog.dart`, `directories_state.dart`?**
  _High betweenness centrality (0.030) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1223 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `Win32Window` connect `Win32Window` to `flutter_window.h`, `WindowClassRegistrar`, `FlutterWindow`, `win32_window.cpp`, `Size`, `.MessageHandler`?**
  _High betweenness centrality (0.029) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `modsProvider`?**
  _High betweenness centrality (0.028) - this node is a cross-community bridge._
- **Should `zip_central_directory_reader.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0425531914893617 - nodes in this community are weakly interconnected._
