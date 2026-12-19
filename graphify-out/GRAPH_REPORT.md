# Graph Report - TTS-Mod-Vault  (2026-12-19)

## Corpus Check
- 197 files · ~73,194 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2124 nodes · 3758 edges · 129 communities (110 shown, 19 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- storage.dart
- mods_page.dart
- package:material_ui/material_ui.dart
- modsProvider
- bulk_actions.dart
- zip_central_directory_reader.dart
- library_loader.dart
- selected_mod_view.dart
- bulk_actions_state.dart
- download.dart
- settings_dialog.dart
- package:path/path.dart
- mod.dart
- startup_update.dart
- backup_state.dart
- settings_state.dart
- directoriesProvider
- backups_list_item.dart
- dart:ui
- my_application.cc
- sort_and_filter.dart
- library.dart
- backup_writer.dart
- delete_assets_test.dart
- select_directories_widget_test.dart
- HookConsumerWidget
- storageProvider
- win32_window.cpp
- graphify.py
- FlutterWindow
- library_providers.dart
- library_identity_test.dart
- restore_test.dart
- directories_state.dart
- pdf_thumbnail.dart
- workshop_install.dart
- AppDelegate
- package:tts_mod_vault/src/library/mod.dart
- sort_and_filter_state.dart
- workshop_test.dart
- download_validation_dialog.dart
- dart:io
- sidebar.dart
- delete_assets_state.dart
- selected_mod_actions_menu.dart
- directories.dart
- package:tts_mod_vault/src/storage/storage_providers.dart
- Win32Window
- debug_console.dart
- StatelessWidget
- backup_providers.dart
- existing_backups.dart
- return
- workshop_file.dart
- utils.cpp
- asset_index.dart
- delete_assets.dart
- backup_lookup.dart
- download_by_id_result.dart
- app_localizations.dart
- backup_cache.dart
- bulkActionsProvider
- package:tts_mod_vault/src/assets/asset_type.dart
- backup_sort_and_filter_state.dart
- mod_update_result.dart
- url_check_results_dialog.dart
- asset_deletion.dart
- backup_sort_and_filter.dart
- bulk_url_check_results_dialog.dart
- selected_mod_action_buttons.dart
- pdf_thumbnail_test.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- url_replacement_preset.dart
- app_providers.dart
- release_check.dart
- asset_name.dart
- existing_backup.dart
- existing_backups_state.dart
- desktop_picker.dart
- download_validation_result.dart
- List
- editable_list.dart
- confirmation.dart
- backup_catalog_test.dart
- backup_thumbnail_test.dart
- .MessageHandler
- backup_writer_test.dart
- pdf_thumbnail_renderer.dart
- main.dart
- asset_index_state.dart
- library_state.dart
- files.dart
- dart:typed_data
- app.dart
- asset_lists.dart
- backup_filename.dart
- import_backup.dart
- import_backup_state.dart
- download_state.dart
- app_localizations_en.dart
- log_entry.dart
- cleanup_state.dart
- zip_asset_counter.dart
- shared_asset_helpers.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- search.dart
- Fake
- AppLocalizations
- message_progress_indicator.dart
- links.dart
- String?
- asset_extension.dart
- section_header.dart
- Size
- theme.dart
- backup_status.dart
- url_help.dart
- clickable_popup_menu_item.dart
- snack_bar.dart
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

## Communities (129 total, 19 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, allProcessedMods, allStorageUpdates, assetKeys, assets, _assetUrlRegex, batches, buildAssetListsFromUrls (+89 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "storage.dart"
Cohesion: 0.05
Nodes (42): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+34 more)

### Community 3 - "mods_page.dart"
Cohesion: 0.05
Nodes (18): filteredBackupsProvider, BackupsPage, _BackupsTitle, build, BackupsView, build, backups, BackupsList (+10 more)

### Community 4 - "package:material_ui/material_ui.dart"
Cohesion: 0.11
Nodes (9): fixed, fixFilename, index, original, RenameData, message, mod, save (+1 more)

### Community 5 - "modsProvider"
Cohesion: 0.13
Nodes (39): actionInProgressProvider, build, ToolsMenu, cleanupProvider, useCleanupSnackbar, build, _BulkActionsDropDownButton, BulkActionsMenu (+31 more)

### Community 6 - "bulk_actions.dart"
Cohesion: 0.07
Nodes (36): deleteAssetsProvider, backupProvider, BackupProgressBar, useBackupSnackbar, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll (+28 more)

### Community 7 - "zip_central_directory_reader.dart"
Cohesion: 0.05
Nodes (33): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+25 more)

### Community 8 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 9 - "selected_mod_view.dart"
Cohesion: 0.06
Nodes (30): type, fileExists, filePath, AssetTypeEnum, url, assetType, _deleteFiles, directoryPath (+22 more)

### Community 10 - "bulk_actions_state.dart"
Cohesion: 0.06
Nodes (27): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+19 more)

### Community 11 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 12 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 13 - "package:path/path.dart"
Cohesion: 0.09
Nodes (14): asset, showBackupContextMenu, showDownloadResultsDialog, estimatedParentMenuWidth, estimatedSubmenuWidth, horizontalOffset, screenSize, _showBackupSubmenu (+6 more)

### Community 14 - "mod.dart"
Cohesion: 0.06
Nodes (32): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, cacheUpdate, createdAtTimestamp (+24 more)

### Community 15 - "startup_update.dart"
Cohesion: 0.07
Nodes (21): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, HelpMenu (+13 more)

### Community 16 - "backup_state.dart"
Cohesion: 0.06
Nodes (29): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+21 more)

### Community 17 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 18 - "directoriesProvider"
Cohesion: 0.11
Nodes (27): build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt, updateChecksProvider, createBackup (+19 more)

### Community 19 - "backups_list_item.dart"
Cohesion: 0.11
Nodes (14): backup, build, backup, _BackupCover, BackupsListItem, build, hashCode, loadImage (+6 more)

### Community 20 - "dart:ui"
Cohesion: 0.10
Nodes (14): CHANGE, getChangelog, showChangelogDialog, initialModsDirExists, initialSavesDirExists, result, showBackupConfirmDialog, BackupLocationChoice (+6 more)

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

### Community 25 - "delete_assets_test.dart"
Cohesion: 0.08
Nodes (22): Storage, _Storage, build, bundle, container, deleteUnshared, duplicate, getAllModUrls (+14 more)

### Community 26 - "select_directories_widget_test.dart"
Cohesion: 0.08
Nodes (18): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+10 more)

### Community 27 - "HookConsumerWidget"
Cohesion: 0.10
Nodes (23): selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage (+15 more)

### Community 28 - "storageProvider"
Cohesion: 0.10
Nodes (22): ExistingAssetsNotifier, existingAssetListsProvider, CleanupNotifier, DeleteAssetsNotifier, getModsSharingAsset, DeleteAssetsState, BackupSortAndFilterNotifier, ImportBackupNotifier (+14 more)

### Community 29 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 30 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 31 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 32 - "library_providers.dart"
Cohesion: 0.10
Nodes (18): allMods, data, filteredMods, list, map, modsByPath, modsState, modType (+10 more)

### Community 33 - "library_identity_test.dart"
Cohesion: 0.11
Nodes (13): _Directory, byPath, container, failWrites, fixture, main, restart, root (+5 more)

### Community 34 - "restore_test.dart"
Cohesion: 0.11
Nodes (15): archive, container, image, importer, main, mods, newer, older (+7 more)

### Community 35 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 36 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 37 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 38 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 39 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.17
Nodes (5): ref, resetMessage, _resolveSources, _runWriter, bulkActionLimited

### Community 40 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 41 - "workshop_test.dart"
Cohesion: 0.11
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 42 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, icon (+7 more)

### Community 43 - "dart:io"
Cohesion: 0.14
Nodes (8): build, path, header, main, main, read, root, main

### Community 44 - "sidebar.dart"
Cohesion: 0.12
Nodes (9): icon, isDisabled, isExpanded, label, onPressed, width, JsonConflictChoice, result (+1 more)

### Community 45 - "delete_assets_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, currentFile, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo (+8 more)

### Community 46 - "selected_mod_actions_menu.dart"
Cohesion: 0.12
Nodes (13): cleanUpNotifier, cleanUpState, allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets (+5 more)

### Community 47 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 48 - "package:tts_mod_vault/src/storage/storage_providers.dart"
Cohesion: 0.15
Nodes (7): initializeSettings, ref, resetToDefaultSettings, saveSettings, container, main, root

### Community 49 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 50 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 51 - "StatelessWidget"
Cohesion: 0.13
Nodes (13): _GradientDivider, _SidebarItem, build, HelpTooltip, _PlaceholderTile, _GroupedResult, _MissingFilesButton, _OpenImagesViewerButton (+5 more)

### Community 52 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 53 - "existing_backups.dart"
Cohesion: 0.13
Nodes (13): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+5 more)

### Community 54 - "return"
Cohesion: 0.15
Nodes (4): dio, dioProvider, dio, main

### Community 55 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 56 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 57 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 58 - "delete_assets.dart"
Cohesion: 0.14
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _ownershipWarning (+3 more)

### Community 59 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 60 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 61 - "app_localizations.dart"
Cohesion: 0.15
Nodes (9): appTitle, delegate, isSupported, load, localeName, localizationsDelegates, lookupAppLocalizations, shouldReload (+1 more)

### Community 62 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 63 - "bulkActionsProvider"
Cohesion: 0.22
Nodes (13): selectedPageProvider, build, Sidebar, build, Vault, BackupNotifier, importBackupProvider, bulkActionsProvider (+5 more)

### Community 64 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.19
Nodes (7): Asset, asset, type, asset, assetType, mod, showReplaceUrlDialog

### Community 65 - "backup_sort_and_filter_state.dart"
Cohesion: 0.15
Nodes (11): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel (+3 more)

### Community 66 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 67 - "url_check_results_dialog.dart"
Cohesion: 0.15
Nodes (12): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, showUrlCheckResults (+4 more)

### Community 68 - "asset_deletion.dart"
Cohesion: 0.17
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 69 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 70 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 72 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 73 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 74 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 75 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 76 - "app_providers.dart"
Cohesion: 0.18
Nodes (9): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+1 more)

### Community 77 - "release_check.dart"
Cohesion: 0.18
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 78 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 79 - "existing_backup.dart"
Cohesion: 0.18
Nodes (10): copyWith, ExistingBackup, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath (+2 more)

### Community 80 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 81 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 82 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 83 - "List"
Cohesion: 0.20
Nodes (7): label, subtypes, cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 84 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 85 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 86 - "backup_catalog_test.dart"
Cohesion: 0.20
Nodes (8): add, addMod, backups, catalog, container, main, paths, root

### Community 87 - "backup_thumbnail_test.dart"
Cohesion: 0.20
Nodes (8): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover

### Community 89 - "backup_writer_test.dart"
Cohesion: 0.22
Nodes (6): main, root, send, source, target, write

### Community 90 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.22
Nodes (5): _maxHeight, _maxWidth, render, _render, _tail

### Community 91 - "main.dart"
Cohesion: 0.22
Nodes (6): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize

### Community 92 - "asset_index_state.dart"
Cohesion: 0.22
Nodes (7): assetBundles, audio, copyWith, ExistingAssetsListsState, images, models, pdf

### Community 93 - "library_state.dart"
Cohesion: 0.22
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 94 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 96 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 98 - "asset_lists.dart"
Cohesion: 0.25
Nodes (7): assetBundles, AssetLists, audio, copyWith, images, models, pdf

### Community 99 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 100 - "import_backup.dart"
Cohesion: 0.25
Nodes (4): importBackupFromPath, importJson, _indexImport, ref

### Community 101 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 102 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 104 - "log_entry.dart"
Cohesion: 0.29
Nodes (5): level, LogEntry, LogLevel, message, timestamp

### Community 106 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 107 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 108 - "shared_asset_helpers.dart"
Cohesion: 0.33
Nodes (5): buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog, summaryParts

### Community 109 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.33
Nodes (3): backups, BackupsGrid, build

### Community 111 - "Fake"
Cohesion: 0.40
Nodes (4): PdfThumbnailRenderer, BackupCache, _Cache, _RecordingRenderer

### Community 112 - "AppLocalizations"
Cohesion: 0.40
Nodes (4): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of

### Community 113 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 114 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 117 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 118 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1244 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1239 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1414 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **19 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DirectoriesNotifier` connect `storageProvider` to `directories_state.dart`, `settings_dialog.dart`, `modsProvider`, `directories.dart`?**
  _High betweenness centrality (0.039) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1244 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `storageProvider`?**
  _High betweenness centrality (0.028) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `Win32Window` connect `Win32Window` to `Size`, `.MessageHandler`, `FlutterWindow`, `win32_window.cpp`, `flutter_window.h`?**
  _High betweenness centrality (0.028) - this node is a cross-community bridge._
- **Should `storage.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.046511627906976744 - nodes in this community are weakly interconnected._
