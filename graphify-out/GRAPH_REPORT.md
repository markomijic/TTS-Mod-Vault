# Graph Report - TTS-Mod-Vault  (2026-12-26)

## Corpus Check
- 236 files · ~100,701 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2753 nodes · 4941 edges · 156 communities (143 shown, 13 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- dart:io
- package:material_ui/material_ui.dart
- backup_restore.dart
- actionInProgressProvider
- package:tts_mod_vault/src/library/mod.dart
- HookConsumerWidget
- library_loader.dart
- storage.dart
- modsProvider
- bulk_actions.dart
- bulk_actions_state.dart
- download.dart
- backup_actions.dart
- asset_file_map.dart
- settings_dialog.dart
- folder_listing.dart
- log_panel.dart
- mod.dart
- backup_state.dart
- library.dart
- settings_state.dart
- package:path/path.dart
- delete_assets_test.dart
- backup_writer.dart
- my_application.cc
- zip_central_directory_reader.dart
- library_providers.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- select_directories_widget_test.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- pdf_thumbnail_test.dart
- selected_backup_view.dart
- win32_window.cpp
- graphify.py
- log_entry.dart
- backups_section_test.dart
- FlutterWindow
- asset_folder_worker.dart
- mods_page.dart
- selected_mod_view.dart
- asset_folder_worker_test.dart
- directories_state.dart
- asset_index.dart
- StatelessWidget
- pdf_thumbnail.dart
- existing_backups.dart
- workshop_install.dart
- AppDelegate
- download_validation_dialog.dart
- log_entry_row.dart
- log.dart
- backup.dart
- help_dialog.dart
- asset_urls.dart
- delete_assets_state.dart
- backup_target.dart
- workshop_test.dart
- images_viewer_grid_card.dart
- restore_test.dart
- sort_and_filter_state.dart
- log_file.dart
- debug_console.dart
- delete_assets.dart
- backup_providers.dart
- data_folder.dart
- Win32Window
- bulk_failure_test.dart
- asset_index_state.dart
- selectedModProvider
- select_backup.dart
- log_panel_state.dart
- confirmation.dart
- single_backup_dialog_test.dart
- utils.cpp
- asset_lists.dart
- sidebar.dart
- import_backup.dart
- backup_lookup.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- url_check_results_dialog.dart
- library_urls.dart
- mods_grid.dart
- directories.dart
- data_folder_error_test.dart
- download_by_id_result.dart
- data_folder_test.dart
- bulk_backup_test.dart
- backup_cache.dart
- url_extraction_test.dart
- package:hooks_riverpod/legacy.dart
- mod_update_result.dart
- List
- selected_mod_actions_menu.dart
- app_localizations.dart
- backup_sort_and_filter.dart
- dart:convert
- return
- Fake
- error_message.dart
- String?
- backup_sort_and_filter_state.dart
- bulk_url_check_results_dialog.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- import_backups_dialog.dart
- backup_thumbnail_test.dart
- int get
- release_check.dart
- asset_name.dart
- cleanup.dart
- asset_deletion.dart
- rename_old_backups_dialog.dart
- existing_backup.dart
- existing_backups_state.dart
- desktop_picker.dart
- sorted_search_test.dart
- download_validation_result.dart
- backups_view.dart
- library_state.dart
- editable_list.dart
- .MessageHandler
- backups_list_item.dart
- backup_contents.dart
- files.dart
- AppLocalizations
- dart:typed_data
- startup_update.dart
- bulkActionsProvider
- backup_filename.dart
- download_state.dart
- usual_data_folder.dart
- app.dart
- asset_file_map_test.dart
- cleanup_state.dart
- shared_asset_helpers.dart
- zip_asset_counter.dart
- formatting.dart
- String get
- grid_cover.dart
- message_progress_indicator.dart
- links.dart
- backup_status.dart
- Size
- CopyFailed
- theme.dart
- url_help.dart
- clickable_popup_menu_item.dart
- snack_bar.dart
- context_menu_action.dart
- DataFolder
- build_appimage.sh
- build_dmg.sh

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 60 edges
2. `actionInProgressProvider` - 45 edges
3. `settingsProvider` - 44 edges
4. `logProvider` - 42 edges
5. `directoriesProvider` - 39 edges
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

## Communities (156 total, 13 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, assetKeys, assets, _assetUrlRegex, before, buffer, buildAssetListsFromUrls, bytes (+89 more)

### Community 1 - "dart:io"
Cohesion: 0.04
Nodes (50): main, bundledPdfiumPath, contents, setUpPdfium, add, addMod, backups, catalog (+42 more)

### Community 2 - "package:material_ui/material_ui.dart"
Cohesion: 0.09
Nodes (12): initialModsDirExists, initialSavesDirExists, backup, Mod, mod, save, showUpdateUrlsDialog, mod (+4 more)

### Community 3 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 4 - "actionInProgressProvider"
Cohesion: 0.08
Nodes (42): actionInProgressProvider, HelpMenu, ToolsMenu, backupSortAndFilterProvider, BackupFilterButton, build, BackupSortButton, build (+34 more)

### Community 5 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.06
Nodes (20): bulkActionLimited, selectedMod, estimatedParentMenuWidth, estimatedSubmenuWidth, horizontalOffset, screenSize, _showBackupSubmenu, submenuPosition (+12 more)

### Community 6 - "HookConsumerWidget"
Cohesion: 0.09
Nodes (41): build, build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build (+33 more)

### Community 7 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 8 - "storage.dart"
Cohesion: 0.05
Nodes (39): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+31 more)

### Community 9 - "modsProvider"
Cohesion: 0.08
Nodes (37): existingAssetListsProvider, CleanupNotifier, startCleanup, getModsSharingAsset, _plan, BackupSortAndFilterNotifier, BackupSortAndFilterState, ImportBackupNotifier (+29 more)

### Community 10 - "bulk_actions.dart"
Cohesion: 0.07
Nodes (38): backupProvider, BackupProgressBar, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+30 more)

### Community 11 - "bulk_actions_state.dart"
Cohesion: 0.05
Nodes (27): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+19 more)

### Community 12 - "download.dart"
Cohesion: 0.06
Nodes (32): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+24 more)

### Community 13 - "backup_actions.dart"
Cohesion: 0.06
Nodes (32): _askHowToImport, chosen, confirmed, container, context, _delete, deleteAllBackups, deleteBackup (+24 more)

### Community 14 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, AssetFileMap, _bytes, _candidate, containsKey, _current, empty (+24 more)

### Community 15 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 16 - "folder_listing.dart"
Cohesion: 0.06
Nodes (28): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+20 more)

### Community 17 - "log_panel.dart"
Cohesion: 0.08
Nodes (26): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+18 more)

### Community 18 - "mod.dart"
Cohesion: 0.06
Nodes (30): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, createdAtTimestamp, dateTimeStamp (+22 more)

### Community 19 - "backup_state.dart"
Cohesion: 0.06
Nodes (30): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupStatusEnum, cancelled (+22 more)

### Community 20 - "library.dart"
Cohesion: 0.06
Nodes (29): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetMapByType, _getAssetsByType, getCompleteMod, getModBackupStatus (+21 more)

### Community 21 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 22 - "package:path/path.dart"
Cohesion: 0.10
Nodes (14): CHANGE, getChangelog, showChangelogDialog, result, showBackupConfirmDialog, BackupLocationChoice, confirmed, _confirmReplacing (+6 more)

### Community 23 - "delete_assets_test.dart"
Cohesion: 0.07
Nodes (23): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue, refreshingSharedAssets (+15 more)

### Community 24 - "backup_writer.dart"
Cohesion: 0.08
Nodes (22): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+14 more)

### Community 25 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 26 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 27 - "library_providers.dart"
Cohesion: 0.08
Nodes (22): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+14 more)

### Community 28 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 29 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 30 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (17): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+9 more)

### Community 31 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.10
Nodes (16): Asset, type, filePath, getExtensionByType, fileExists, filePath, AssetTypeEnum, url (+8 more)

### Community 32 - "pdf_thumbnail_test.dart"
Cohesion: 0.10
Nodes (16): _maxHeight, _maxWidth, PdfThumbnailRenderer, _ready, render, _render, _tail, dispose (+8 more)

### Community 33 - "selected_backup_view.dart"
Cohesion: 0.09
Nodes (20): backupContentsProvider, selectedBackupsProvider, backup, _BackupDetails, backups, build, file, _FileFilters (+12 more)

### Community 34 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 35 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 36 - "log_entry.dart"
Cohesion: 0.09
Nodes (19): ModTypeEnum, _clock, contains, _date, details, id, _indent, isProblem (+11 more)

### Community 37 - "backups_section_test.dart"
Cohesion: 0.09
Nodes (18): copyToClipboard, setData, showSnackBarAfterCopying, backupFile, card, container, finishAction, json (+10 more)

### Community 38 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 39 - "asset_folder_worker.dart"
Cohesion: 0.10
Nodes (19): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, files (+11 more)

### Community 40 - "mods_page.dart"
Cohesion: 0.10
Nodes (3): BackupsColumn, build, ModsPage

### Community 41 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+7 more)

### Community 42 - "asset_folder_worker_test.dart"
Cohesion: 0.11
Nodes (11): AssetFolderWorker, find, folder, main, port, Extension on AssetFolderWorker, _resolve, root (+3 more)

### Community 43 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 44 - "asset_index.dart"
Cohesion: 0.11
Nodes (18): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+10 more)

### Community 45 - "StatelessWidget"
Cohesion: 0.11
Nodes (16): build, HelpTooltip, _Title, _MissingFilesButton, _OpenImagesViewerButton, _LevelButton, _ResizeHandle, _ToolButton (+8 more)

### Community 46 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (16): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+8 more)

### Community 47 - "existing_backups.dart"
Cohesion: 0.11
Nodes (18): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+10 more)

### Community 48 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 49 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 50 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 51 - "log_entry_row.dart"
Cohesion: 0.11
Nodes (12): LogEntry, LogLevel, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod (+4 more)

### Community 52 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 53 - "backup.dart"
Cohesion: 0.12
Nodes (11): createBackup, ref, _resolveSources, _runWriter, main, _ProgressPort, root, send (+3 more)

### Community 54 - "help_dialog.dart"
Cohesion: 0.13
Nodes (9): build, _HelpListTile, icon, onTap, showHelpDialog, title, latestVersion, result (+1 more)

### Community 55 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 56 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 57 - "backup_target.dart"
Cohesion: 0.12
Nodes (17): BulkBackupPlan, file, FileVersion, folder, isKnown, isPathTaken, _isUnchanged, KeepBackup (+9 more)

### Community 58 - "workshop_test.dart"
Cohesion: 0.11
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 59 - "images_viewer_grid_card.dart"
Cohesion: 0.20
Nodes (3): asset, showBackupContextMenu, showDownloadResultsDialog

### Community 60 - "restore_test.dart"
Cohesion: 0.12
Nodes (14): JsonConflictChoice, result, showJsonConflictDialog, archive, container, image, importer, main (+6 more)

### Community 61 - "sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+8 more)

### Community 62 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 63 - "debug_console.dart"
Cohesion: 0.13
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 64 - "delete_assets.dart"
Cohesion: 0.12
Nodes (14): build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _listAgain, _logDeleted (+6 more)

### Community 65 - "backup_providers.dart"
Cohesion: 0.12
Nodes (11): backupSortAndFilter, BackupVersion, byPath, catalog, entries, existingBackups, filtered, forceJsonName (+3 more)

### Community 66 - "data_folder.dart"
Cohesion: 0.12
Nodes (14): _boxes, cause, _copy, _expectSame, _filesToCopy, _isReady, _last, _lockBoxes (+6 more)

### Community 67 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 68 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (15): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, lines (+7 more)

### Community 69 - "asset_index_state.dart"
Cohesion: 0.13
Nodes (13): ExistingAssetsNotifier, assetBundles, audio, empty, ExistingAssetsListsState, images, models, ofType (+5 more)

### Community 70 - "selectedModProvider"
Cohesion: 0.16
Nodes (15): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+7 more)

### Community 71 - "select_backup.dart"
Cohesion: 0.15
Nodes (13): selectedBackupPathsProvider, BackupsGridCard, build, BackupsListItem, build, backups, backupToRevealProvider, isHidden (+5 more)

### Community 72 - "log_panel_state.dart"
Cohesion: 0.14
Nodes (14): copyWith, height, isOpen, levels, LogPanelNotifier, LogPanelState, maxHeight, minHeight (+6 more)

### Community 73 - "confirmation.dart"
Cohesion: 0.13
Nodes (11): askToConfirm, checkboxValue, confirmed, confirmLabel, false, message, result, showConfirmDialog (+3 more)

### Community 74 - "single_backup_dialog_test.dart"
Cohesion: 0.14
Nodes (8): main, mod, root, target, files, main, root, start

### Community 75 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 76 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 77 - "sidebar.dart"
Cohesion: 0.14
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 78 - "import_backup.dart"
Cohesion: 0.15
Nodes (6): build, Vault, importBackupFromPath, importJson, _indexImport, ref

### Community 79 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 80 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.15
Nodes (8): backups, BackupsGrid, build, crossAxisCount, _Grid, backups, BackupsList, build

### Community 81 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 82 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 83 - "mods_grid.dart"
Cohesion: 0.15
Nodes (8): build, crossAxisCount, _Grid, mods, ModsGrid, build, mods, ModsList

### Community 84 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 85 - "data_folder_error_test.dart"
Cohesion: 0.15
Nodes (9): emptyError, error, initializeStorage, main, opened, path, prepare, startEmpty (+1 more)

### Community 86 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 87 - "data_folder_test.dart"
Cohesion: 0.14
Nodes (12): contents, current, expectEverything, folder, lock, main, makeEarlier, old (+4 more)

### Community 88 - "bulk_backup_test.dart"
Cohesion: 0.14
Nodes (13): addBackup, addMod, backups, container, load, main, names, newContents (+5 more)

### Community 89 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 90 - "url_extraction_test.dart"
Cohesion: 0.17
Nodes (7): compare, main, header, left, main, path, readIntoSync

### Community 91 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.18
Nodes (3): ref, resetToDefaultSettings, saveSettings

### Community 92 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 93 - "List"
Cohesion: 0.15
Nodes (9): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains, build, child, LibraryColumn (+1 more)

### Community 94 - "selected_mod_actions_menu.dart"
Cohesion: 0.15
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 95 - "app_localizations.dart"
Cohesion: 0.17
Nodes (9): appTitle, delegate, isSupported, load, localeName, localizationsDelegates, lookupAppLocalizations, shouldReload (+1 more)

### Community 96 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 97 - "dart:convert"
Cohesion: 0.17
Nodes (4): main, backup, main, write

### Community 98 - "return"
Cohesion: 0.18
Nodes (5): failureReason, dio, dioProvider, dio, main

### Community 99 - "Fake"
Cohesion: 0.18
Nodes (10): BackupCache, Storage, _Storage, _Cache, _Directory, _Storage, _Storage, _CountingMod (+2 more)

### Community 100 - "error_message.dart"
Cohesion: 0.17
Nodes (9): build, DataFolderError, error, onRetry, onStartWithout, build, e, ErrorMessage (+1 more)

### Community 101 - "String?"
Cohesion: 0.17
Nodes (8): UpdateChecks, cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 102 - "backup_sort_and_filter_state.dart"
Cohesion: 0.17
Nodes (10): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel, initial (+2 more)

### Community 103 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 104 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 105 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 106 - "import_backups_dialog.dart"
Cohesion: 0.18
Nodes (9): build, hasOthers, ImportBackupsDialog, importedCount, ImportOptions, label, NewerFiles, title (+1 more)

### Community 107 - "backup_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover

### Community 108 - "int get"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 109 - "release_check.dart"
Cohesion: 0.18
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 110 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 111 - "cleanup.dart"
Cohesion: 0.18
Nodes (10): assetType, cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, filesToDelete (+2 more)

### Community 112 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 113 - "rename_old_backups_dialog.dart"
Cohesion: 0.20
Nodes (10): BackupNotifier, existingBackupsProvider, BackupState, build, fixed, fixFilename, index, original (+2 more)

### Community 114 - "existing_backup.dart"
Cohesion: 0.18
Nodes (10): copyWith, ExistingBackup, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath (+2 more)

### Community 115 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 116 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 117 - "sorted_search_test.dart"
Cohesion: 0.18
Nodes (8): build, container, main, _mod, mods, name, read, reads

### Community 118 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 119 - "backups_view.dart"
Cohesion: 0.27
Nodes (7): backupsSearchQueryProvider, filteredBackupsProvider, matchedBackupsProvider, BackupBulkActionsMenu, build, BackupsView, build

### Community 120 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 121 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 123 - "backups_list_item.dart"
Cohesion: 0.22
Nodes (7): backup, _BackupCover, hashCode, loadImage, operator, side, _thumbnailSide

### Community 124 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): BackupFile, entries, name, parts, readBackupContents, size, type, _typeOf

### Community 125 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 126 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, appTitle, of

### Community 128 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 129 - "startup_update.dart"
Cohesion: 0.25
Nodes (6): _checkingManually, child, clear, manual, start, _startup

### Community 130 - "bulkActionsProvider"
Cohesion: 0.29
Nodes (8): DeleteAssetsNotifier, deleteBackup, bulkActionsProvider, build, BulkActionsProgressBar, selectedModsListProvider, build, MultiSelectView

### Community 131 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 132 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 133 - "usual_data_folder.dart"
Cohesion: 0.25
Nodes (6): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder

### Community 135 - "asset_file_map_test.dart"
Cohesion: 0.29
Nodes (4): FolderNames, find, main, mapOf

### Community 136 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 137 - "shared_asset_helpers.dart"
Cohesion: 0.29
Nodes (6): buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 138 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 139 - "formatting.dart"
Cohesion: 0.33
Nodes (4): countOf, formatSize, formatTimestamp, size

### Community 140 - "String get"
Cohesion: 0.40
Nodes (3): fileLabel, label, subtypes

### Community 141 - "grid_cover.dart"
Cohesion: 0.40
Nodes (3): build, GridCover, path

### Community 142 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 143 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 144 - "backup_status.dart"
Cohesion: 0.50
Nodes (3): ExistingBackupStatusEnum, isBackupOutOfDate, label

### Community 145 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1703 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+1698 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1878 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **13 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `win32_window.cpp`, `FlutterWindow`, `Size`, `.MessageHandler`, `flutter_window.h`?**
  _High betweenness centrality (0.029) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _1703 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `FlutterWindow` connect `FlutterWindow` to `Win32Window`, `flutter_window.h`?**
  _High betweenness centrality (0.017) - this node is a cross-community bridge._
- **Should `dart:io` be split into smaller, more focused modules?**
  _Cohesion score 0.03850931677018633 - nodes in this community are weakly interconnected._
- **Why does `Size` connect `Size` to `win32_window.cpp`, `Win32Window`?**
  _High betweenness centrality (0.011) - this node is a cross-community bridge._
- **Should `package:material_ui/material_ui.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.09117475160724722 - nodes in this community are weakly interconnected._
