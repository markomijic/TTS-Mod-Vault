# Graph Report - TTS-Mod-Vault  (2026-12-26)

## Corpus Check
- 226 files · ~94,822 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2609 nodes · 4634 edges · 155 communities (142 shown, 13 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- library.dart
- package:material_ui/material_ui.dart
- package:tts_mod_vault/src/library/mod.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- library_loader.dart
- storage.dart
- backups_list_item.dart
- HookConsumerWidget
- settings_dialog.dart
- settingsProvider
- download.dart
- bulk_actions.dart
- folder_listing.dart
- asset_file_map.dart
- dart:ui
- backup_state.dart
- mod.dart
- settings_state.dart
- data_folder_test.dart
- library_providers.dart
- workshop_test.dart
- backup_writer.dart
- my_application.cc
- log_test.dart
- mods_page.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- select_directories_widget_test.dart
- restore_test.dart
- win32_window.cpp
- graphify.py
- log_entry.dart
- FlutterWindow
- package:flutter_test/flutter_test.dart
- asset_folder_worker.dart
- logProvider
- zip_central_directory_reader.dart
- selected_mod_view.dart
- directories_state.dart
- workshop_install.dart
- dart:io
- help_dialog.dart
- asset_index.dart
- pdf_thumbnail.dart
- existing_backups.dart
- AppDelegate
- data_folder.dart
- log_panel_test.dart
- asset_urls.dart
- delete_assets_state.dart
- backup_target.dart
- sort_and_filter_state.dart
- delete_assets_test.dart
- app_localizations.dart
- download_validation_dialog.dart
- return
- url_check_results_dialog.dart
- log_file.dart
- log_panel.dart
- bulk_failure_test.dart
- List
- delete_assets.dart
- StatelessWidget
- modsProvider
- Win32Window
- log.dart
- debug_console.dart
- asset_folder_worker_test.dart
- asset_index_state.dart
- backup_providers.dart
- utils.cpp
- asset_lists.dart
- backup_lookup.dart
- library_urls.dart
- log_panel_state.dart
- directories.dart
- download_by_id_result.dart
- bulk_backup_test.dart
- library_identity_test.dart
- backup_cache.dart
- dart:typed_data
- bulk_actions_state.dart
- sidebar.dart
- backup_sort_and_filter_state.dart
- package:hooks_riverpod/legacy.dart
- mod_update_result.dart
- selected_mod_actions_menu.dart
- mods_grid.dart
- sorted_search_test.dart
- backup_sort_and_filter.dart
- cleanup.dart
- Fake
- import_backup.dart
- bulk_url_check_results_dialog.dart
- pdf_thumbnail_test.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- pdf_thumbnail_renderer.dart
- backup_thumbnail_test.dart
- int get
- asset_name.dart
- asset_deletion.dart
- existing_backup.dart
- desktop_picker.dart
- package:path/path.dart
- backup_catalog_test.dart
- download_validation_result.dart
- ConsumerWidget
- startup_update.dart
- existing_backups_state.dart
- bulk_results.dart
- bulk_update_results_dialog.dart
- library_state.dart
- reveal_mod.dart
- log_entry_row.dart
- editable_list.dart
- confirmation.dart
- .MessageHandler
- String?
- BulkActionsNotifier
- files.dart
- String get
- package:tts_mod_vault/src/logging/log_entry.dart
- package:tts_mod_vault/src/assets/asset_name.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- fixture_adapter.dart
- data_folder_error.dart
- cleanup_state.dart
- bulkActionsProvider
- zip_asset_counter.dart
- mod_url_check_result.dart
- bundled_pdfium.dart
- Log
- grid_cover.dart
- message_progress_indicator.dart
- links.dart
- asset_extension.dart
- backup_status.dart
- section_header.dart
- Size
- theme.dart
- url_help.dart
- clickable_popup_menu_item.dart
- snack_bar.dart
- AssetFileMap
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh
- SendPort

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 58 edges
2. `settingsProvider` - 44 edges
3. `logProvider` - 41 edges
4. `actionInProgressProvider` - 39 edges
5. `directoriesProvider` - 34 edges
6. `selectedModTypeProvider` - 31 edges
7. `Win32Window` - 26 edges
8. `ModsStateNotifier` - 19 edges
9. `downloadProvider` - 18 edges
10. `libraryUrlsProvider` - 18 edges

## Surprising Connections (you probably didn't know these)
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/library/sorted_search_test.dart → lib/src/library/library.dart
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/assets/asset_index.dart

## Import Cycles
- None detected.

## Communities (155 total, 13 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, assetKeys, assets, _assetUrlRegex, before, buffer, buildAssetListsFromUrls, bytes (+89 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "library.dart"
Cohesion: 0.05
Nodes (46): startCleanup, getModsSharingAsset, _plan, updateUrlPrefixesAllMods, checkAllModAndSaveDomains, addSingleMod, build, deleteMod (+38 more)

### Community 3 - "package:material_ui/material_ui.dart"
Cohesion: 0.11
Nodes (9): initialModsDirExists, initialSavesDirExists, fixed, fixFilename, index, original, RenameData, save (+1 more)

### Community 4 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.07
Nodes (18): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+10 more)

### Community 5 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.08
Nodes (21): Asset, AssetTypeEnum, asset, type, asset, showBackupContextMenu, asset, assetType (+13 more)

### Community 6 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 7 - "storage.dart"
Cohesion: 0.05
Nodes (39): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+31 more)

### Community 8 - "backups_list_item.dart"
Cohesion: 0.07
Nodes (21): JsonConflictChoice, result, showJsonConflictDialog, backup, BackupsGridCard, build, backup, _BackupCover (+13 more)

### Community 9 - "HookConsumerWidget"
Cohesion: 0.09
Nodes (38): actionInProgressProvider, deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard (+30 more)

### Community 10 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (31): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+23 more)

### Community 11 - "settingsProvider"
Cohesion: 0.11
Nodes (35): HelpMenu, build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build (+27 more)

### Community 12 - "download.dart"
Cohesion: 0.06
Nodes (32): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+24 more)

### Community 13 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (34): backupProvider, build, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+26 more)

### Community 14 - "folder_listing.dart"
Cohesion: 0.06
Nodes (28): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+20 more)

### Community 15 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 16 - "dart:ui"
Cohesion: 0.07
Nodes (21): CHANGE, getChangelog, showChangelogDialog, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog (+13 more)

### Community 17 - "backup_state.dart"
Cohesion: 0.06
Nodes (31): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+23 more)

### Community 18 - "mod.dart"
Cohesion: 0.06
Nodes (30): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, createdAtTimestamp, dateTimeStamp (+22 more)

### Community 19 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 20 - "data_folder_test.dart"
Cohesion: 0.07
Nodes (23): DataFolder, emptyError, error, _Folder, initializeStorage, main, opened, path (+15 more)

### Community 21 - "library_providers.dart"
Cohesion: 0.08
Nodes (23): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+15 more)

### Community 22 - "workshop_test.dart"
Cohesion: 0.08
Nodes (18): dio, main, main, adapter, container, dio, fields, fileStatus (+10 more)

### Community 23 - "backup_writer.dart"
Cohesion: 0.08
Nodes (22): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+14 more)

### Community 24 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 25 - "log_test.dart"
Cohesion: 0.08
Nodes (16): main, entries, folder, levels, query, text, backups, container (+8 more)

### Community 26 - "mods_page.dart"
Cohesion: 0.09
Nodes (5): filteredBackupsProvider, BackupsPage, _BackupsTitle, build, build

### Community 27 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 28 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 29 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (18): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+10 more)

### Community 30 - "restore_test.dart"
Cohesion: 0.09
Nodes (17): main, root, send, source, target, write, archive, container (+9 more)

### Community 31 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 32 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 33 - "log_entry.dart"
Cohesion: 0.09
Nodes (19): ModTypeEnum, _clock, contains, _date, details, id, _indent, isProblem (+11 more)

### Community 34 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 35 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.11
Nodes (12): main, mod, root, target, main, read, root, files (+4 more)

### Community 36 - "asset_folder_worker.dart"
Cohesion: 0.10
Nodes (19): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, files (+11 more)

### Community 37 - "logProvider"
Cohesion: 0.14
Nodes (20): selectedPageProvider, build, Vault, deleteBackup, _indexImport, deleteAssetsAllMods, logFailedRenames, _logLoaded (+12 more)

### Community 38 - "zip_central_directory_reader.dart"
Cohesion: 0.10
Nodes (18): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+10 more)

### Community 39 - "selected_mod_view.dart"
Cohesion: 0.11
Nodes (14): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+6 more)

### Community 40 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 41 - "workshop_install.dart"
Cohesion: 0.10
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 42 - "dart:io"
Cohesion: 0.12
Nodes (11): failureReason, container, entry, file, main, container, main, root (+3 more)

### Community 43 - "help_dialog.dart"
Cohesion: 0.12
Nodes (10): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, latestVersion (+2 more)

### Community 44 - "asset_index.dart"
Cohesion: 0.11
Nodes (18): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+10 more)

### Community 45 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 46 - "existing_backups.dart"
Cohesion: 0.11
Nodes (17): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+9 more)

### Community 47 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 48 - "data_folder.dart"
Cohesion: 0.12
Nodes (16): _boxes, cause, _copy, CopyFailed, DataInUse, _expectSame, _filesToCopy, _isReady (+8 more)

### Community 49 - "log_panel_test.dart"
Cohesion: 0.12
Nodes (12): App, build, container, log, main, mods, named, open (+4 more)

### Community 50 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 51 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 52 - "backup_target.dart"
Cohesion: 0.12
Nodes (17): BulkBackupPlan, file, FileVersion, folder, isKnown, isPathTaken, _isUnchanged, KeepBackup (+9 more)

### Community 53 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 54 - "delete_assets_test.dart"
Cohesion: 0.11
Nodes (16): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+8 more)

### Community 55 - "app_localizations.dart"
Cohesion: 0.13
Nodes (13): AppLocalizations, _AppLocalizationsDelegate, appTitle, delegate, AppLocalizationsEn, isSupported, load, localeName (+5 more)

### Community 56 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, icon (+7 more)

### Community 57 - "return"
Cohesion: 0.12
Nodes (10): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag (+2 more)

### Community 58 - "url_check_results_dialog.dart"
Cohesion: 0.12
Nodes (15): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+7 more)

### Community 59 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 60 - "log_panel.dart"
Cohesion: 0.12
Nodes (12): child, count, icon, isOn, isOpen, level, onDone, onDrag (+4 more)

### Community 61 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (16): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, _Library (+8 more)

### Community 62 - "List"
Cohesion: 0.13
Nodes (9): fileLabel, label, subtypes, backups, BackupsGrid, build, backups, BackupsList (+1 more)

### Community 63 - "delete_assets.dart"
Cohesion: 0.12
Nodes (14): build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _listAgain, _logDeleted (+6 more)

### Community 64 - "StatelessWidget"
Cohesion: 0.12
Nodes (14): build, HelpTooltip, _PlaceholderTile, _GroupedResult, _MissingFilesButton, _OpenImagesViewerButton, _LevelButton, _ResizeHandle (+6 more)

### Community 65 - "modsProvider"
Cohesion: 0.20
Nodes (15): validateModAfterDownload, modsProvider, multiModsProvider, build, build, build, build, build (+7 more)

### Community 66 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 67 - "log.dart"
Cohesion: 0.13
Nodes (13): build, clear, counts, _dropped, entries, error, info, markSeen (+5 more)

### Community 68 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 69 - "asset_folder_worker_test.dart"
Cohesion: 0.13
Nodes (11): AssetFolderWorker, find, folder, main, port, Extension on AssetFolderWorker, _resolve, root (+3 more)

### Community 70 - "asset_index_state.dart"
Cohesion: 0.13
Nodes (13): ExistingAssetsNotifier, assetBundles, audio, empty, ExistingAssetsListsState, images, models, ofType (+5 more)

### Community 71 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 72 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 73 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 74 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 75 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 76 - "log_panel_state.dart"
Cohesion: 0.14
Nodes (12): copyWith, height, isOpen, levels, maxHeight, minHeight, query, _save (+4 more)

### Community 77 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 78 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 79 - "bulk_backup_test.dart"
Cohesion: 0.14
Nodes (13): addBackup, addMod, backups, container, load, main, names, newContents (+5 more)

### Community 80 - "library_identity_test.dart"
Cohesion: 0.14
Nodes (13): byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults, loadExistingAssetsLists (+5 more)

### Community 81 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 82 - "dart:typed_data"
Cohesion: 0.18
Nodes (7): compare, main, header, left, main, path, readIntoSync

### Community 83 - "bulk_actions_state.dart"
Cohesion: 0.15
Nodes (11): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, label (+3 more)

### Community 84 - "sidebar.dart"
Cohesion: 0.15
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 85 - "backup_sort_and_filter_state.dart"
Cohesion: 0.15
Nodes (11): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel (+3 more)

### Community 86 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.18
Nodes (3): ref, resetToDefaultSettings, saveSettings

### Community 87 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 88 - "selected_mod_actions_menu.dart"
Cohesion: 0.15
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 89 - "mods_grid.dart"
Cohesion: 0.15
Nodes (8): build, crossAxisCount, _Grid, mods, ModsGrid, build, mods, ModsList

### Community 90 - "sorted_search_test.dart"
Cohesion: 0.15
Nodes (9): build, container, _Library, main, _mod, mods, name, read (+1 more)

### Community 91 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 92 - "cleanup.dart"
Cohesion: 0.17
Nodes (10): assetType, cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, filesToDelete (+2 more)

### Community 93 - "Fake"
Cohesion: 0.18
Nodes (10): BackupCache, Storage, _Storage, _Cache, _Directory, _Storage, _Storage, _CountingMod (+2 more)

### Community 94 - "import_backup.dart"
Cohesion: 0.18
Nodes (3): importBackupFromPath, importJson, ref

### Community 95 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 96 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 97 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 98 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 99 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.18
Nodes (8): _maxHeight, _maxWidth, PdfThumbnailRenderer, _ready, render, _render, _tail, _RecordingRenderer

### Community 100 - "backup_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover

### Community 101 - "int get"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 102 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 103 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 104 - "existing_backup.dart"
Cohesion: 0.18
Nodes (10): copyWith, ExistingBackup, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath (+2 more)

### Community 105 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 106 - "package:path/path.dart"
Cohesion: 0.18
Nodes (7): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder, main

### Community 107 - "backup_catalog_test.dart"
Cohesion: 0.18
Nodes (9): add, addMod, backups, catalog, container, _linkFolder, main, paths (+1 more)

### Community 108 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 109 - "ConsumerWidget"
Cohesion: 0.20
Nodes (9): BackupsView, _BulkActionsDropDownButton, DownloadProgressBar, UrlCheckProgressBar, filteredModsProvider, _AudioAssetsButton, ModsColumn, build (+1 more)

### Community 110 - "startup_update.dart"
Cohesion: 0.20
Nodes (6): _checkingManually, child, clear, manual, start, _startup

### Community 111 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 112 - "bulk_results.dart"
Cohesion: 0.20
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 113 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 114 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 115 - "reveal_mod.dart"
Cohesion: 0.20
Nodes (7): isHidden, mod, modToRevealProvider, true, path, scroll, useRevealScroll

### Community 116 - "log_entry_row.dart"
Cohesion: 0.20
Nodes (8): LogEntry, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod, onToggle

### Community 117 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 118 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 120 - "String?"
Cohesion: 0.22
Nodes (5): UpdateChecks, type, fileExists, filePath, url

### Community 121 - "BulkActionsNotifier"
Cohesion: 0.25
Nodes (8): existingAssetListsProvider, CleanupNotifier, BackupSortAndFilterNotifier, ImportBackupNotifier, BulkActionsNotifier, DownloadNotifier, SortAndFilterNotifier, _getAssetMapByType

### Community 122 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 123 - "String get"
Cohesion: 0.25
Nodes (3): appTitle, countOf, formatTimestamp

### Community 124 - "package:tts_mod_vault/src/logging/log_entry.dart"
Cohesion: 0.25
Nodes (4): LogLevel, color, icon, LogLevelStyle

### Community 126 - "package:tts_mod_vault/src/assets/asset_name.dart"
Cohesion: 0.25
Nodes (4): FolderNames, find, main, mapOf

### Community 127 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 128 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 129 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 130 - "fixture_adapter.dart"
Cohesion: 0.29
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 131 - "data_folder_error.dart"
Cohesion: 0.29
Nodes (5): build, DataFolderError, error, onRetry, onStartWithout

### Community 133 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 134 - "bulkActionsProvider"
Cohesion: 0.33
Nodes (7): DeleteAssetsNotifier, bulkActionsProvider, build, BulkActionsProgressBar, selectedModsListProvider, build, MultiSelectView

### Community 135 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 136 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 137 - "bundled_pdfium.dart"
Cohesion: 0.40
Nodes (3): bundledPdfiumPath, contents, setUpPdfium

### Community 138 - "Log"
Cohesion: 0.40
Nodes (4): Log, LogState, LogPanelNotifier, LogPanelState

### Community 139 - "grid_cover.dart"
Cohesion: 0.40
Nodes (3): build, GridCover, path

### Community 140 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 141 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 143 - "backup_status.dart"
Cohesion: 0.50
Nodes (3): ExistingBackupStatusEnum, isBackupOutOfDate, label

### Community 144 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 145 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1609 isolated node(s):** `main`, `build`, `AppPage`, `modsAsyncValue`, `downloadBusy` (+1604 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1782 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **13 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `FlutterWindow`, `Size`, `.MessageHandler`, `flutter_window.h`, `win32_window.cpp`?**
  _High betweenness centrality (0.016) - this node is a cross-community bridge._
- **What connects `main`, `build`, `AppPage` to the rest of the system?**
  _1609 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `PostBackupDeletionEnum` connect `dart:ui` to `bulk_actions_state.dart`?**
  _High betweenness centrality (0.015) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.038461538461538464 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `library.dart` to `modsProvider`, `directories_state.dart`, `settings_dialog.dart`, `directories.dart`, `BulkActionsNotifier`?**
  _High betweenness centrality (0.008) - this node is a cross-community bridge._
- **Should `library.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.047872340425531915 - nodes in this community are weakly interconnected._
