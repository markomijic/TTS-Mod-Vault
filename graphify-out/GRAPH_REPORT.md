# Graph Report - TTS-Mod-Vault  (2026-12-25)

## Corpus Check
- 215 files · ~83,604 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2392 nodes · 4176 edges · 141 communities (128 shown, 13 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- zip_central_directory_reader.dart
- backup_state.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- library_loader.dart
- package:material_ui/material_ui.dart
- startup_update.dart
- storage.dart
- dart:ui
- bulk_actions.dart
- download.dart
- settings_dialog.dart
- asset_file_map.dart
- folder_listing.dart
- mod.dart
- asset_lists.dart
- package:path/path.dart
- library.dart
- settings_state.dart
- asset_folder_worker_test.dart
- package:tts_mod_vault/src/library/library_providers.dart
- settingsProvider
- data_folder_test.dart
- library_providers.dart
- my_application.cc
- backup_writer.dart
- package:flutter_hooks/flutter_hooks.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- win32_window.cpp
- select_directories_widget_test.dart
- asset_folder_worker.dart
- modsProvider
- graphify.py
- HookConsumerWidget
- mods_page.dart
- restore_test.dart
- selected_mod_view.dart
- directories_state.dart
- workshop_install.dart
- asset_index.dart
- pdf_thumbnail.dart
- AppDelegate
- asset_urls.dart
- delete_assets_state.dart
- sort_and_filter_state.dart
- selected_mod_actions_menu.dart
- delete_assets_test.dart
- dart:io
- data_folder.dart
- sidebar.dart
- workshop_test.dart
- download_validation_dialog.dart
- SplashPage
- existing_backups.dart
- debug_console.dart
- app_providers.dart
- StatelessWidget
- backup_providers.dart
- library_identity_test.dart
- return
- utils.cpp
- pdf_thumbnail_test.dart
- backup_lookup.dart
- url_check_results_dialog.dart
- library_urls.dart
- directories.dart
- download_by_id_result.dart
- Win32Window
- backup_cache.dart
- dart:convert
- bulk_actions_state.dart
- Sidebar
- asset_index_state.dart
- delete_assets.dart
- backup_sort_and_filter_state.dart
- package:hooks_riverpod/legacy.dart
- mod_update_result.dart
- sorted_search_test.dart
- app_localizations.dart
- backup_sort_and_filter.dart
- ConsumerWidget
- release_check.dart
- cleanup.dart
- bulk_url_check_results_dialog.dart
- custom_tooltip.dart
- Fake
- desktop_picker_test.dart
- .MessageHandler
- url_replacement_preset.dart
- asset_name.dart
- existing_backup.dart
- existing_backups_state.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- desktop_picker.dart
- FlutterWindow
- libraryUrlsProvider
- bulk_results.dart
- bulk_update_results_dialog.dart
- library_state.dart
- editable_list.dart
- confirmation.dart
- backup_thumbnail_test.dart
- .MessageHandler
- main.dart
- List
- files.dart
- grid_cover.dart
- app.dart
- asset_file_map_test.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- usual_data_folder.dart
- String get
- fixture_adapter.dart
- String?
- cleanup_state.dart
- shared_asset_helpers.dart
- zip_asset_counter.dart
- bulkActionsProvider
- import_backup.dart
- log_panel.dart
- bulk_results_test.dart
- mod_url_check_result.dart
- storageProvider
- mods_list.dart
- AppLocalizations
- message_progress_indicator.dart
- links.dart
- asset_extension.dart
- section_header.dart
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
7. `downloadProvider` - 18 edges
8. `libraryUrlsProvider` - 18 edges
9. `ModsStateNotifier` - 17 edges
10. `Mod` - 15 edges

## Surprising Connections (you probably didn't know these)
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/assets/asset_index.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/library/sorted_search_test.dart → lib/src/library/library.dart
- `_CountingMod` --implements--> `Mod`  [EXTRACTED]
  test/library/sorted_search_test.dart → lib/src/library/mod.dart

## Import Cycles
- None detected.

## Communities (141 total, 13 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (95): allAssets, assetKeys, assets, _assetUrlRegex, buffer, buildAssetListsFromUrls, bytes, chunkSize (+87 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "zip_central_directory_reader.dart"
Cohesion: 0.04
Nodes (38): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+30 more)

### Community 3 - "backup_state.dart"
Cohesion: 0.05
Nodes (39): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+31 more)

### Community 4 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.08
Nodes (17): Asset, AssetTypeEnum, asset, type, asset, showBackupContextMenu, asset, assetType (+9 more)

### Community 5 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 6 - "package:material_ui/material_ui.dart"
Cohesion: 0.07
Nodes (13): initialModsDirExists, initialSavesDirExists, darkTheme, fixed, fixFilename, index, original, RenameData (+5 more)

### Community 7 - "startup_update.dart"
Cohesion: 0.06
Nodes (26): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, HelpMenu (+18 more)

### Community 8 - "storage.dart"
Cohesion: 0.05
Nodes (37): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+29 more)

### Community 9 - "dart:ui"
Cohesion: 0.07
Nodes (19): CHANGE, getChangelog, showChangelogDialog, result, showBackupConfirmDialog, backup, build, backup (+11 more)

### Community 10 - "bulk_actions.dart"
Cohesion: 0.09
Nodes (34): DeleteAssetsNotifier, backupProvider, useBackupSnackbar, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll (+26 more)

### Community 11 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 12 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 13 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 14 - "folder_listing.dart"
Cohesion: 0.06
Nodes (28): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+20 more)

### Community 15 - "mod.dart"
Cohesion: 0.06
Nodes (30): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, createdAtTimestamp, dateTimeStamp (+22 more)

### Community 16 - "asset_lists.dart"
Cohesion: 0.06
Nodes (22): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+14 more)

### Community 17 - "package:path/path.dart"
Cohesion: 0.09
Nodes (17): main, add, addMod, backups, catalog, container, main, paths (+9 more)

### Community 18 - "library.dart"
Cohesion: 0.07
Nodes (28): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetListsFromUrls, _getAssetMapByType, _getAssetsByType, getCompleteMod (+20 more)

### Community 19 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 20 - "asset_folder_worker_test.dart"
Cohesion: 0.08
Nodes (19): ref, resetMessage, _resolveSources, _runWriter, find, folder, main, port (+11 more)

### Community 21 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.12
Nodes (5): Mod, selectedMod, mod, save, mod

### Community 22 - "settingsProvider"
Cohesion: 0.12
Nodes (26): ExistingAssetsNotifier, existingAssetListsProvider, CleanupNotifier, BackupNotifier, existingBackupsProvider, BackupSortAndFilterNotifier, ImportBackupNotifier, build (+18 more)

### Community 23 - "data_folder_test.dart"
Cohesion: 0.08
Nodes (22): DataFolder, error, _Folder, initializeStorage, main, opened, path, prepare (+14 more)

### Community 24 - "library_providers.dart"
Cohesion: 0.07
Nodes (24): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+16 more)

### Community 25 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 26 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 27 - "package:flutter_hooks/flutter_hooks.dart"
Cohesion: 0.14
Nodes (8): BackupLocationChoice, mod, PostBackupDeletionEnum, bulkActionLimited, initialBehavior, title, build, title

### Community 28 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 29 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 30 - "win32_window.cpp"
Cohesion: 0.11
Nodes (8): Win32Window::Destroy(), Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 31 - "select_directories_widget_test.dart"
Cohesion: 0.08
Nodes (18): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+10 more)

### Community 32 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (21): add, AssetFolderResult, AssetFolderWorker, cancel, _cancelled, _countAssets, existing, _fail (+13 more)

### Community 33 - "modsProvider"
Cohesion: 0.19
Nodes (22): actionInProgressProvider, build, BulkActionsMenu, modsProvider, modsSearchQueryProvider, multiModsProvider, sortAndFilterProvider, build (+14 more)

### Community 34 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 35 - "HookConsumerWidget"
Cohesion: 0.13
Nodes (21): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+13 more)

### Community 36 - "mods_page.dart"
Cohesion: 0.11
Nodes (5): filteredBackupsProvider, _BackupsTitle, build, BackupsView, build

### Community 37 - "restore_test.dart"
Cohesion: 0.11
Nodes (15): archive, container, image, importer, main, mods, newer, older (+7 more)

### Community 38 - "selected_mod_view.dart"
Cohesion: 0.11
Nodes (14): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+6 more)

### Community 39 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 40 - "workshop_install.dart"
Cohesion: 0.10
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 41 - "asset_index.dart"
Cohesion: 0.11
Nodes (18): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+10 more)

### Community 42 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 43 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 44 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 45 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 46 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 47 - "selected_mod_actions_menu.dart"
Cohesion: 0.11
Nodes (14): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+6 more)

### Community 48 - "delete_assets_test.dart"
Cohesion: 0.11
Nodes (16): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+8 more)

### Community 49 - "dart:io"
Cohesion: 0.12
Nodes (10): bundledPdfiumPath, contents, main, read, root, header, left, main (+2 more)

### Community 50 - "data_folder.dart"
Cohesion: 0.12
Nodes (14): _boxes, _copy, DataInUse, _expectSame, _filesToCopy, _isReady, _last, _lockBoxes (+6 more)

### Community 51 - "sidebar.dart"
Cohesion: 0.12
Nodes (9): icon, isDisabled, isExpanded, label, onPressed, width, JsonConflictChoice, result (+1 more)

### Community 52 - "workshop_test.dart"
Cohesion: 0.12
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 53 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (14): build, color, confirmBackupAfterCancellation, confirmed, description, _DownloadValidationResultsDialog, icon, issueResults (+6 more)

### Community 54 - "SplashPage"
Cohesion: 0.16
Nodes (16): build, SelectDirectoriesWidget, build, SplashPage, backupCacheProvider, backupSortAndFilterProvider, ExistingBackupsStateNotifier, loadExistingBackups (+8 more)

### Community 55 - "existing_backups.dart"
Cohesion: 0.12
Nodes (14): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+6 more)

### Community 56 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 57 - "app_providers.dart"
Cohesion: 0.13
Nodes (12): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+4 more)

### Community 58 - "StatelessWidget"
Cohesion: 0.13
Nodes (13): _GradientDivider, _SidebarItem, build, HelpTooltip, _PlaceholderTile, _DomainReachabilityResultsDialog, _GroupedResult, _MissingFilesButton (+5 more)

### Community 59 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 60 - "library_identity_test.dart"
Cohesion: 0.13
Nodes (14): _AssetIndex, byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults (+6 more)

### Community 61 - "return"
Cohesion: 0.15
Nodes (4): dio, dioProvider, dio, main

### Community 62 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 63 - "pdf_thumbnail_test.dart"
Cohesion: 0.15
Nodes (10): PdfThumbnailRenderer, dispose, disposed, _Document, heights, main, _page, readPages (+2 more)

### Community 64 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 65 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 66 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 67 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 68 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 69 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 70 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 71 - "dart:convert"
Cohesion: 0.15
Nodes (7): _maxHeight, _maxWidth, render, _render, _tail, compare, main

### Community 72 - "bulk_actions_state.dart"
Cohesion: 0.15
Nodes (11): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, label (+3 more)

### Community 73 - "Sidebar"
Cohesion: 0.22
Nodes (13): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, StartupUpdatePrompt, updateChecksProvider (+5 more)

### Community 74 - "asset_index_state.dart"
Cohesion: 0.15
Nodes (11): AssetFileMap, assetBundles, audio, empty, ExistingAssetsListsState, images, models, ofType (+3 more)

### Community 75 - "delete_assets.dart"
Cohesion: 0.15
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _ownershipWarning (+3 more)

### Community 76 - "backup_sort_and_filter_state.dart"
Cohesion: 0.15
Nodes (11): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel (+3 more)

### Community 77 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.18
Nodes (3): ref, resetToDefaultSettings, saveSettings

### Community 78 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 79 - "sorted_search_test.dart"
Cohesion: 0.15
Nodes (9): build, container, _Library, main, _mod, mods, name, read (+1 more)

### Community 80 - "app_localizations.dart"
Cohesion: 0.17
Nodes (9): appTitle, delegate, isSupported, load, localeName, localizationsDelegates, lookupAppLocalizations, shouldReload (+1 more)

### Community 81 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 82 - "ConsumerWidget"
Cohesion: 0.17
Nodes (10): BackupsPage, _BulkActionsDropDownButton, DownloadProgressBar, build, UrlCheckProgressBar, filteredModsProvider, _AudioAssetsButton, ModsColumn (+2 more)

### Community 83 - "release_check.dart"
Cohesion: 0.17
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 84 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 85 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 86 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 87 - "Fake"
Cohesion: 0.20
Nodes (9): BackupCache, Storage, _Storage, _Cache, _Directory, _Storage, _Storage, _CountingMod (+1 more)

### Community 88 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 90 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 91 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 92 - "existing_backup.dart"
Cohesion: 0.18
Nodes (10): copyWith, ExistingBackup, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath (+2 more)

### Community 93 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 94 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.18
Nodes (6): backups, BackupsGrid, build, backups, BackupsList, build

### Community 95 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 96 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 98 - "libraryUrlsProvider"
Cohesion: 0.20
Nodes (10): getModsSharingAsset, _plan, updateUrlPrefixesAllMods, checkAllModAndSaveDomains, getUrlsByMod, _indexEntry, libraryUrlsProvider, updateModInvalidUrls (+2 more)

### Community 99 - "bulk_results.dart"
Cohesion: 0.20
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 100 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 101 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 102 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 103 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 104 - "backup_thumbnail_test.dart"
Cohesion: 0.20
Nodes (8): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover

### Community 106 - "main.dart"
Cohesion: 0.22
Nodes (4): _configurePdfiumModulePath, main, pdfium, pdfrxInitialize

### Community 107 - "List"
Cohesion: 0.22
Nodes (5): label, subtypes, build, mods, ModsGrid

### Community 108 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 109 - "grid_cover.dart"
Cohesion: 0.25
Nodes (4): build, GridCover, path, main

### Community 111 - "asset_file_map_test.dart"
Cohesion: 0.25
Nodes (4): FolderNames, find, main, mapOf

### Community 112 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 113 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 114 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 115 - "usual_data_folder.dart"
Cohesion: 0.25
Nodes (6): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder

### Community 117 - "fixture_adapter.dart"
Cohesion: 0.29
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 118 - "String?"
Cohesion: 0.29
Nodes (5): UpdateChecks, type, fileExists, filePath, url

### Community 119 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 120 - "shared_asset_helpers.dart"
Cohesion: 0.29
Nodes (6): buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 121 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 122 - "bulkActionsProvider"
Cohesion: 0.33
Nodes (7): createBackup, bulkActionsProvider, build, BulkActionsProgressBar, selectedModsListProvider, build, MultiSelectView

### Community 123 - "import_backup.dart"
Cohesion: 0.29
Nodes (4): importBackupFromPath, importJson, _indexImport, ref

### Community 124 - "log_panel.dart"
Cohesion: 0.33
Nodes (4): filteredLogProvider, build, height, LogPanel

### Community 126 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 127 - "storageProvider"
Cohesion: 0.33
Nodes (6): deleteMod, setAudioVisibility, initializeDirectories, saveDirectories, initializeSettings, storageProvider

### Community 128 - "mods_list.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsList

### Community 129 - "AppLocalizations"
Cohesion: 0.40
Nodes (4): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of

### Community 130 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 131 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 133 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 134 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1454 isolated node(s):** `pdfium`, `main`, `pdfrxInitialize`, `_configurePdfiumModulePath`, `build` (+1449 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1631 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **13 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `FlutterWindow`, `flutter_window.h`, `Size`, `.MessageHandler`, `win32_window.cpp`?**
  _High betweenness centrality (0.031) - this node is a cross-community bridge._
- **What connects `pdfium`, `main`, `pdfrxInitialize` to the rest of the system?**
  _1454 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.020833333333333332 - nodes in this community are weakly interconnected._
- **Why does `FlutterWindow` connect `FlutterWindow` to `.MessageHandler`, `Win32Window`, `flutter_window.h`?**
  _High betweenness centrality (0.018) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `ModsStateNotifier` connect `settingsProvider` to `modsProvider`, `libraryUrlsProvider`, `library_state.dart`, `sorted_search_test.dart`, `delete_assets_test.dart`, `library.dart`, `SplashPage`, `library_providers.dart`, `select_directories_widget_test.dart`, `storageProvider`?**
  _High betweenness centrality (0.014) - this node is a cross-community bridge._
- **Should `zip_central_directory_reader.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0425531914893617 - nodes in this community are weakly interconnected._
