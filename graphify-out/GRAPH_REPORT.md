# Graph Report - TTS-Mod-Vault  (2026-12-26)

## Corpus Check
- 236 files · ~123,563 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4252 nodes · 6530 edges · 139 communities (133 shown, 6 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- modsProvider
- backup_restore.dart
- library.dart
- delete_assets.dart
- backup_actions.dart
- package:material_ui/material_ui.dart
- selected_backup_view.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- library_loader.dart
- package:path/path.dart
- package:hooks_riverpod/hooks_riverpod.dart
- Win32Window
- storage.dart
- existing_backups.dart
- bulk_actions.dart
- mod.dart
- download.dart
- selected_mod_action_buttons.dart
- sidebar.dart
- log_test.dart
- settings_dialog.dart
- asset_file_map.dart
- package:hooks_riverpod/legacy.dart
- actionInProgressProvider
- backup_catalog_test.dart
- backup_state.dart
- settings_state.dart
- select_directories_widget_test.dart
- HookConsumerWidget
- backups_section_test.dart
- backup_writer.dart
- my_application.cc
- zip_central_directory_reader.dart
- library_providers.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- log_entry.dart
- data_folder_error_test.dart
- asset_index.dart
- selected_mod_actions_menu.dart
- selected_mod_view.dart
- graphify.py
- desktop_picker.dart
- FlutterWindow
- data_folder.dart
- asset_folder_worker.dart
- sort_and_filter_state.dart
- pdf_thumbnail.dart
- mods_page.dart
- directories_state.dart
- folder_listing.dart
- workshop_install.dart
- AppDelegate
- download_validation_dialog.dart
- dart:typed_data
- log_panel_test.dart
- asset_urls.dart
- delete_assets_state.dart
- backup_target.dart
- log_panel.dart
- directories.dart
- workshop_test.dart
- sorted_search_test.dart
- log.dart
- String?
- pdf_thumbnail_test.dart
- bulk_actions_state.dart
- log_providers.dart
- log_file.dart
- log_panel_state.dart
- delete_assets_test.dart
- dart:io
- package:flutter_hooks/flutter_hooks.dart
- bulk_failure_test.dart
- dart:convert
- debug_console.dart
- backup_sort_and_filter_state.dart
- startup_update.dart
- StatelessWidget
- backup_sort_and_filter.dart
- workshop_file.dart
- utils.cpp
- asset_lists.dart
- asset_folder_worker_test.dart
- backup_lookup.dart
- url_check_results_dialog.dart
- library_urls.dart
- mods_grid.dart
- confirmation.dart
- download_by_id_result.dart
- bulk_backup_test.dart
- library_identity_test.dart
- backup_cache.dart
- mod_update_result.dart
- release_check_test.dart
- release_check.dart
- asset_index_state.dart
- asset_deletion.dart
- bulk_url_check_results_dialog.dart
- custom_tooltip.dart
- int get
- asset_name.dart
- existing_backup.dart
- existing_backups_state.dart
- download_validation_result.dart
- String get
- bulk_update_results_dialog.dart
- library_state.dart
- log_entry_row.dart
- editable_list.dart
- backup_contents.dart
- files.dart
- package:tts_mod_vault/src/logging/log_entry.dart
- package:dio/dio.dart
- package:tts_mod_vault/src/assets/asset_name.dart
- bulkActionsProvider
- backup_filename.dart
- download_state.dart
- AppLocalizations
- WindowClassRegistrar
- data_folder_error.dart
- zip_asset_counter.dart
- List
- mod_url_check_result.dart
- library_column.dart
- formatting.dart
- message_progress_indicator.dart
- links.dart
- asset_extension.dart
- section_header.dart
- Size
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh
- SendPort

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 58 edges
2. `actionInProgressProvider` - 45 edges
3. `settingsProvider` - 44 edges
4. `logProvider` - 39 edges
5. `directoriesProvider` - 37 edges
6. `selectedModTypeProvider` - 34 edges
7. `Win32Window` - 26 edges
8. `ModsStateNotifier` - 19 edges
9. `downloadProvider` - 18 edges
10. `libraryUrlsProvider` - 18 edges

## Surprising Connections (you probably didn't know these)
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/assets/asset_index.dart
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/assets/asset_index.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/library/library.dart

## Import Cycles
- None detected.

## Communities (139 total, 6 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (746): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+738 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (739): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+731 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, assetKeys, assets, _assetUrlRegex, before, buffer, buildAssetListsFromUrls, bytes (+89 more)

### Community 3 - "modsProvider"
Cohesion: 0.07
Nodes (60): build, HelpMenu, build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage (+52 more)

### Community 4 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 5 - "library.dart"
Cohesion: 0.05
Nodes (48): getModsSharingAsset, _plan, updateUrlPrefixesAllMods, checkAllModAndSaveDomains, addSingleMod, build, deleteMod, _findAffectedModsStatic (+40 more)

### Community 6 - "delete_assets.dart"
Cohesion: 0.05
Nodes (38): build, Vault, assetType, cancel, directoryPath, DirectoryProcessData, executeDelete, _fail (+30 more)

### Community 7 - "backup_actions.dart"
Cohesion: 0.04
Nodes (42): _askHowToImport, chosen, confirmed, container, context, _delete, deleteAllBackups, deleteBackup (+34 more)

### Community 8 - "package:material_ui/material_ui.dart"
Cohesion: 0.06
Nodes (23): CHANGE, getChangelog, showChangelogDialog, initialModsDirExists, initialSavesDirExists, darkTheme, build, assetSharedWith (+15 more)

### Community 9 - "selected_backup_view.dart"
Cohesion: 0.05
Nodes (33): JsonConflictChoice, result, showJsonConflictDialog, backups, BackupsGrid, build, backup, crossAxisCount (+25 more)

### Community 10 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.08
Nodes (21): Asset, type, fileExists, filePath, AssetTypeEnum, url, asset, type (+13 more)

### Community 11 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 12 - "package:path/path.dart"
Cohesion: 0.06
Nodes (26): backup, main, write, main, root, send, source, target (+18 more)

### Community 13 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.11
Nodes (11): BackupLocationChoice, confirmed, _confirmReplacing, mod, Mod, mod, save, showUpdateUrlsDialog (+3 more)

### Community 14 - "Win32Window"
Cohesion: 0.10
Nodes (14): FlutterWindow::OnCreate(), Win32Window::Destroy(), Win32Window::GetClientArea(), Win32Window::GetHandle(), Win32Window::OnCreate(), Win32Window::Show(), EnableFullDpiSupportIfAvailable(), EnableNonClientDpiScaling (+6 more)

### Community 15 - "storage.dart"
Cohesion: 0.05
Nodes (39): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+31 more)

### Community 16 - "existing_backups.dart"
Cohesion: 0.05
Nodes (33): backupContentsProvider, backupSortAndFilter, BackupVersion, byPath, catalog, entries, existingBackups, filtered (+25 more)

### Community 17 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (37): backupProvider, build, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+29 more)

### Community 18 - "mod.dart"
Cohesion: 0.05
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 19 - "download.dart"
Cohesion: 0.06
Nodes (32): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+24 more)

### Community 20 - "selected_mod_action_buttons.dart"
Cohesion: 0.08
Nodes (11): BulkResult, bulkActionLimited, navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results (+3 more)

### Community 21 - "sidebar.dart"
Cohesion: 0.06
Nodes (21): build, _HelpListTile, icon, onTap, showHelpDialog, title, _GradientDivider, icon (+13 more)

### Community 22 - "log_test.dart"
Cohesion: 0.07
Nodes (26): _Directory, backups, container, entries, image, library, lines, log (+18 more)

### Community 23 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 24 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 25 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.08
Nodes (23): selectedBackupPathsProvider, BackupsGridCard, build, backups, backupToRevealProvider, isHidden, onBackupPointerDown, path (+15 more)

### Community 26 - "actionInProgressProvider"
Cohesion: 0.10
Nodes (31): actionInProgressProvider, backupSortAndFilterProvider, backupsSearchQueryProvider, filteredBackupsProvider, matchedBackupsProvider, _publish, BackupBulkActionsMenu, build (+23 more)

### Community 27 - "backup_catalog_test.dart"
Cohesion: 0.07
Nodes (20): main, ref, resetToDefaultSettings, saveSettings, add, addMod, backups, catalog (+12 more)

### Community 28 - "backup_state.dart"
Cohesion: 0.06
Nodes (30): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupStatusEnum, cancelled (+22 more)

### Community 29 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 30 - "select_directories_widget_test.dart"
Cohesion: 0.07
Nodes (17): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+9 more)

### Community 31 - "HookConsumerWidget"
Cohesion: 0.10
Nodes (20): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+12 more)

### Community 32 - "backups_section_test.dart"
Cohesion: 0.07
Nodes (22): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover (+14 more)

### Community 33 - "backup_writer.dart"
Cohesion: 0.08
Nodes (22): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+14 more)

### Community 34 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 35 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 36 - "library_providers.dart"
Cohesion: 0.08
Nodes (22): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+14 more)

### Community 37 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 38 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 39 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 40 - "data_folder_error_test.dart"
Cohesion: 0.09
Nodes (20): BackupCache, DataFolder, Storage, emptyError, error, _Folder, initializeStorage, main (+12 more)

### Community 41 - "asset_index.dart"
Cohesion: 0.09
Nodes (23): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+15 more)

### Community 42 - "selected_mod_actions_menu.dart"
Cohesion: 0.09
Nodes (19): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue, refreshingSharedAssets (+11 more)

### Community 43 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+7 more)

### Community 44 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 45 - "desktop_picker.dart"
Cohesion: 0.09
Nodes (17): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+9 more)

### Community 46 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 47 - "data_folder.dart"
Cohesion: 0.10
Nodes (19): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataInUse, _expectSame (+11 more)

### Community 48 - "asset_folder_worker.dart"
Cohesion: 0.10
Nodes (19): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, files (+11 more)

### Community 49 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (18): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+10 more)

### Community 50 - "pdf_thumbnail.dart"
Cohesion: 0.10
Nodes (16): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+8 more)

### Community 51 - "mods_page.dart"
Cohesion: 0.11
Nodes (3): BackupsColumn, build, ModsColumn

### Community 52 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 53 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 54 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 55 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 56 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 57 - "dart:typed_data"
Cohesion: 0.12
Nodes (10): compare, main, main, read, root, header, left, main (+2 more)

### Community 58 - "log_panel_test.dart"
Cohesion: 0.12
Nodes (12): App, build, container, log, main, mods, named, open (+4 more)

### Community 59 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 60 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 61 - "backup_target.dart"
Cohesion: 0.12
Nodes (17): BulkBackupPlan, file, FileVersion, folder, isKnown, isPathTaken, _isUnchanged, KeepBackup (+9 more)

### Community 62 - "log_panel.dart"
Cohesion: 0.11
Nodes (13): child, count, icon, isOn, isOpen, level, onDone, onDrag (+5 more)

### Community 63 - "directories.dart"
Cohesion: 0.11
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 64 - "workshop_test.dart"
Cohesion: 0.11
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 65 - "sorted_search_test.dart"
Cohesion: 0.11
Nodes (12): main, mod, root, target, build, container, main, _mod (+4 more)

### Community 66 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 67 - "String?"
Cohesion: 0.12
Nodes (14): UpdateChecks, CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status, cancelled (+6 more)

### Community 68 - "pdf_thumbnail_test.dart"
Cohesion: 0.12
Nodes (11): bundledPdfiumPath, contents, setUpPdfium, dispose, disposed, _Document, heights, main (+3 more)

### Community 69 - "bulk_actions_state.dart"
Cohesion: 0.12
Nodes (13): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, deleteAllAssets (+5 more)

### Community 70 - "log_providers.dart"
Cohesion: 0.15
Nodes (14): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+6 more)

### Community 71 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 72 - "log_panel_state.dart"
Cohesion: 0.12
Nodes (14): copyWith, height, isOpen, levels, LogPanelNotifier, LogPanelState, maxHeight, minHeight (+6 more)

### Community 73 - "delete_assets_test.dart"
Cohesion: 0.12
Nodes (15): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+7 more)

### Community 74 - "dart:io"
Cohesion: 0.12
Nodes (10): failureReason, build, GridCover, path, checkDocuments, documents, folder, _name (+2 more)

### Community 75 - "package:flutter_hooks/flutter_hooks.dart"
Cohesion: 0.17
Nodes (4): createBackup, ref, _resolveSources, _runWriter

### Community 76 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (15): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, lines (+7 more)

### Community 77 - "dart:convert"
Cohesion: 0.13
Nodes (9): _maxHeight, _maxWidth, PdfThumbnailRenderer, _ready, render, _render, _tail, main (+1 more)

### Community 78 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 79 - "backup_sort_and_filter_state.dart"
Cohesion: 0.13
Nodes (12): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName, initial (+4 more)

### Community 80 - "startup_update.dart"
Cohesion: 0.14
Nodes (11): _checkingManually, child, clear, manual, start, _startup, PostBackupDeletionEnum, initialBehavior (+3 more)

### Community 81 - "StatelessWidget"
Cohesion: 0.13
Nodes (14): HelpTooltip, _FileFilters, _FileRow, _Message, _Title, _MissingFilesButton, _OpenImagesViewerButton, _LevelButton (+6 more)

### Community 82 - "backup_sort_and_filter.dart"
Cohesion: 0.14
Nodes (12): addFilteredFolder, addFilteredMatchStatus, BackupSortAndFilterNotifier, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus (+4 more)

### Community 83 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 84 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 85 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 86 - "asset_folder_worker_test.dart"
Cohesion: 0.14
Nodes (11): AssetFolderWorker, find, folder, main, port, Extension on AssetFolderWorker, _resolve, root (+3 more)

### Community 87 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 88 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 89 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 90 - "mods_grid.dart"
Cohesion: 0.15
Nodes (8): build, crossAxisCount, _Grid, mods, ModsGrid, build, mods, ModsList

### Community 91 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 92 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 93 - "bulk_backup_test.dart"
Cohesion: 0.14
Nodes (13): addBackup, addMod, backups, container, load, main, names, newContents (+5 more)

### Community 94 - "library_identity_test.dart"
Cohesion: 0.14
Nodes (13): byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults, loadExistingAssetsLists (+5 more)

### Community 95 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 96 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 97 - "release_check_test.dart"
Cohesion: 0.17
Nodes (4): dio, dioProvider, dio, main

### Community 98 - "release_check.dart"
Cohesion: 0.17
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 99 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (9): AssetFileMap, assetBundles, audio, empty, images, models, ofType, pdf (+1 more)

### Community 100 - "asset_deletion.dart"
Cohesion: 0.17
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 101 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 102 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 103 - "int get"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 104 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 105 - "existing_backup.dart"
Cohesion: 0.18
Nodes (10): copyWith, ExistingBackup, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath (+2 more)

### Community 106 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 107 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 109 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 110 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 111 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 112 - "log_entry_row.dart"
Cohesion: 0.20
Nodes (8): LogEntry, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod, onToggle

### Community 113 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 114 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): BackupFile, entries, name, parts, readBackupContents, size, type, _typeOf

### Community 115 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 116 - "package:tts_mod_vault/src/logging/log_entry.dart"
Cohesion: 0.25
Nodes (4): LogLevel, color, icon, LogLevelStyle

### Community 117 - "package:dio/dio.dart"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 118 - "package:tts_mod_vault/src/assets/asset_name.dart"
Cohesion: 0.25
Nodes (4): FolderNames, find, main, mapOf

### Community 119 - "bulkActionsProvider"
Cohesion: 0.29
Nodes (8): DeleteAssetsNotifier, deleteBackup, bulkActionsProvider, build, BulkActionsProgressBar, selectedModsListProvider, build, MultiSelectView

### Community 120 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 121 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 122 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 123 - "WindowClassRegistrar"
Cohesion: 0.25
Nodes (3): WindowClassRegistrar, class_registered_, instance_

### Community 124 - "data_folder_error.dart"
Cohesion: 0.29
Nodes (6): build, DataFolderError, _describe, error, onRetry, onStartWithout

### Community 125 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 126 - "List"
Cohesion: 0.33
Nodes (4): fileLabel, folderName, label, subtypes

### Community 127 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 128 - "library_column.dart"
Cohesion: 0.33
Nodes (4): build, child, LibraryColumn, toolbar

### Community 129 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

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
- **3191 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3186 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3377 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **6 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DirectoriesNotifier` connect `modsProvider` to `settings_dialog.dart`, `directories_state.dart`, `library.dart`, `directories.dart`?**
  _High betweenness centrality (0.015) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3191 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0026702269692923898 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `modsProvider`?**
  _High betweenness centrality (0.014) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002699055330634278 - nodes in this community are weakly interconnected._
- **Why does `Win32Window` connect `Win32Window` to `Size`, `flutter_window.h`, `FlutterWindow`?**
  _High betweenness centrality (0.007) - this node is a cross-community bridge._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
