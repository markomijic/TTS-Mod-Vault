# Graph Report - TTS-Mod-Vault  (2026-12-26)

## Corpus Check
- 234 files · ~122,902 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4236 nodes · 6486 edges · 139 communities (129 shown, 10 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- package:path/path.dart
- backup_restore.dart
- package:material_ui/material_ui.dart
- settingsProvider
- backup_actions.dart
- library.dart
- existing_backups.dart
- bulk_actions.dart
- actionInProgressProvider
- library_loader.dart
- backups_list_item.dart
- storage.dart
- log_test.dart
- download.dart
- mod.dart
- package:flutter_test/flutter_test.dart
- select_directories_widget_test.dart
- sidebar.dart
- backup_state.dart
- package:tts_mod_vault/src/library/mod.dart
- folder_listing.dart
- asset_file_map.dart
- backups_section_test.dart
- settings_dialog.dart
- selected_backup_view.dart
- settings_state.dart
- HookConsumerWidget
- backup_writer.dart
- my_application.cc
- zip_central_directory_reader.dart
- package:tts_mod_vault/src/localization/app_text.dart
- library_providers.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- log_entry.dart
- sorted_search_test.dart
- asset_index.dart
- delete_assets_test.dart
- selected_mod_actions_menu.dart
- selectedModTypeProvider
- win32_window.cpp
- selected_mod_view.dart
- graphify.py
- data_folder_error_test.dart
- FlutterWindow
- data_folder.dart
- asset_folder_worker.dart
- backup_providers.dart
- sort_and_filter_state.dart
- asset_folder_worker_test.dart
- directories_state.dart
- workshop_install.dart
- workshop_test.dart
- modsProvider
- mods_page.dart
- AppDelegate
- download_validation_dialog.dart
- String?
- List
- asset_urls.dart
- delete_assets_state.dart
- backup_target.dart
- bulk_actions_state.dart
- log_panel_state.dart
- log_panel.dart
- log.dart
- delete_assets.dart
- package:hooks_riverpod/legacy.dart
- log_providers.dart
- log_file.dart
- Win32Window
- bulk_failure_test.dart
- debug_console.dart
- backup_sort_and_filter_state.dart
- utils.cpp
- backup_thumbnail_test.dart
- asset_lists.dart
- pdf_thumbnail_renderer.dart
- pdf_thumbnail_test.dart
- backup_lookup.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- url_check_results_dialog.dart
- library_urls.dart
- mods_grid.dart
- directories.dart
- confirmation.dart
- library_identity_test.dart
- backup_cache.dart
- dart:io
- mod_update_result.dart
- backup_sort_and_filter.dart
- package:dio/dio.dart
- startup_update.dart
- release_check.dart
- asset_index_state.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- int get
- asset_name.dart
- asset_deletion.dart
- existing_backup.dart
- existing_backups_state.dart
- bulk_results.dart
- desktop_picker.dart
- backup_catalog_test.dart
- download_validation_result.dart
- String get
- bulk_update_results_dialog.dart
- library_state.dart
- log_entry_row.dart
- editable_list.dart
- .MessageHandler
- backup_contents.dart
- package:tts_mod_vault/src/logging/log_entry.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- AppLocalizations
- data_folder_error.dart
- asset_file_map_test.dart
- cleanup_state.dart
- zip_asset_counter.dart
- formatting.dart
- message_progress_indicator.dart
- links.dart
- asset_extension.dart
- return
- section_header.dart
- Size
- theme.dart
- snack_bar.dart
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 56 edges
2. `actionInProgressProvider` - 43 edges
3. `settingsProvider` - 42 edges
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

## Communities (139 total, 10 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (741): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+733 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (734): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+726 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, assetKeys, assets, _assetUrlRegex, before, buffer, buildAssetListsFromUrls, bytes (+89 more)

### Community 3 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.05
Nodes (37): Asset, type, fileExists, filePath, AssetTypeEnum, url, asset, type (+29 more)

### Community 4 - "package:path/path.dart"
Cohesion: 0.05
Nodes (33): createBackup, ref, _resolveSources, _runWriter, backup, main, write, main (+25 more)

### Community 5 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 6 - "package:material_ui/material_ui.dart"
Cohesion: 0.09
Nodes (7): initialModsDirExists, initialSavesDirExists, selectedMod, showUpdateUrlsDialog, ClickablePopupMenuItem, main, main

### Community 7 - "settingsProvider"
Cohesion: 0.08
Nodes (46): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+38 more)

### Community 8 - "backup_actions.dart"
Cohesion: 0.04
Nodes (42): _askHowToImport, chosen, confirmed, container, context, _delete, deleteAllBackups, deleteBackup (+34 more)

### Community 9 - "library.dart"
Cohesion: 0.05
Nodes (43): startCleanup, getModsSharingAsset, _plan, checkAllModAndSaveDomains, addSingleMod, build, deleteMod, _findAffectedModsStatic (+35 more)

### Community 10 - "existing_backups.dart"
Cohesion: 0.05
Nodes (33): build, Vault, assetType, cancel, directoryPath, DirectoryProcessData, executeDelete, _fail (+25 more)

### Community 11 - "bulk_actions.dart"
Cohesion: 0.07
Nodes (42): DeleteAssetsNotifier, backupProvider, deleteBackup, BackupProgressBar, bulkActionsProvider, backupAllMods, _cancelAllBackups, cancelBulkAction (+34 more)

### Community 12 - "actionInProgressProvider"
Cohesion: 0.08
Nodes (41): actionInProgressProvider, backupSortAndFilterProvider, backupsSearchQueryProvider, filteredBackupsProvider, matchedBackupsProvider, selectedBackupPathsProvider, _publish, BackupBulkActionsMenu (+33 more)

### Community 13 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 14 - "backups_list_item.dart"
Cohesion: 0.06
Nodes (22): build, JsonConflictChoice, result, showJsonConflictDialog, backup, backup, _BackupCover, hashCode (+14 more)

### Community 15 - "storage.dart"
Cohesion: 0.05
Nodes (39): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+31 more)

### Community 16 - "log_test.dart"
Cohesion: 0.06
Nodes (31): _Directory, addBackup, addMod, backups, container, load, main, names (+23 more)

### Community 17 - "download.dart"
Cohesion: 0.05
Nodes (33): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+25 more)

### Community 18 - "mod.dart"
Cohesion: 0.05
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 19 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.07
Nodes (23): main, compare, main, main, read, root, header, left (+15 more)

### Community 20 - "select_directories_widget_test.dart"
Cohesion: 0.06
Nodes (18): main, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage (+10 more)

### Community 21 - "sidebar.dart"
Cohesion: 0.06
Nodes (21): build, _HelpListTile, icon, onTap, showHelpDialog, title, _GradientDivider, icon (+13 more)

### Community 22 - "backup_state.dart"
Cohesion: 0.06
Nodes (32): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+24 more)

### Community 23 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.11
Nodes (14): BackupLocationChoice, confirmed, _confirmReplacing, mod, PostBackupDeletionEnum, bulkActionLimited, initialBehavior, title (+6 more)

### Community 24 - "folder_listing.dart"
Cohesion: 0.06
Nodes (28): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+20 more)

### Community 25 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 26 - "backups_section_test.dart"
Cohesion: 0.06
Nodes (26): App, build, backupFile, card, container, finishAction, json, logged (+18 more)

### Community 27 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+20 more)

### Community 28 - "selected_backup_view.dart"
Cohesion: 0.08
Nodes (27): HelpTooltip, backup, backups, file, _FileFilters, _FileRow, files, _GroupHeader (+19 more)

### Community 29 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 30 - "HookConsumerWidget"
Cohesion: 0.08
Nodes (27): selectedUrlProvider, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage, build (+19 more)

### Community 31 - "backup_writer.dart"
Cohesion: 0.08
Nodes (22): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+14 more)

### Community 32 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 33 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 34 - "package:tts_mod_vault/src/localization/app_text.dart"
Cohesion: 0.10
Nodes (13): CHANGE, getChangelog, showChangelogDialog, assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown (+5 more)

### Community 35 - "library_providers.dart"
Cohesion: 0.08
Nodes (22): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+14 more)

### Community 36 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 37 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 38 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 39 - "sorted_search_test.dart"
Cohesion: 0.09
Nodes (19): BackupCache, DataFolder, Storage, _Folder, _Storage, _Cache, _Storage, _Storage (+11 more)

### Community 40 - "asset_index.dart"
Cohesion: 0.09
Nodes (23): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+15 more)

### Community 41 - "delete_assets_test.dart"
Cohesion: 0.08
Nodes (19): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+11 more)

### Community 42 - "selected_mod_actions_menu.dart"
Cohesion: 0.09
Nodes (19): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue, refreshingSharedAssets (+11 more)

### Community 43 - "selectedModTypeProvider"
Cohesion: 0.11
Nodes (21): selectedModsListProvider, selectedModTypeProvider, build, showBackupsProvider, showMods, isHidden, mod, modToRevealProvider (+13 more)

### Community 44 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 45 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+7 more)

### Community 46 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 47 - "data_folder_error_test.dart"
Cohesion: 0.10
Nodes (15): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder, emptyError, error (+7 more)

### Community 48 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 49 - "data_folder.dart"
Cohesion: 0.10
Nodes (19): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataInUse, _expectSame (+11 more)

### Community 50 - "asset_folder_worker.dart"
Cohesion: 0.10
Nodes (19): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, files (+11 more)

### Community 51 - "backup_providers.dart"
Cohesion: 0.10
Nodes (16): backupContentsProvider, backupSortAndFilter, BackupVersion, byPath, catalog, entries, existingBackups, filtered (+8 more)

### Community 52 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (18): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+10 more)

### Community 53 - "asset_folder_worker_test.dart"
Cohesion: 0.11
Nodes (11): AssetFolderWorker, find, folder, main, port, Extension on AssetFolderWorker, _resolve, root (+3 more)

### Community 54 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 55 - "workshop_install.dart"
Cohesion: 0.10
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 56 - "workshop_test.dart"
Cohesion: 0.11
Nodes (16): FixtureAdapter, adapter, container, dio, fields, fileStatus, main, metadataStatus (+8 more)

### Community 57 - "modsProvider"
Cohesion: 0.16
Nodes (18): deleteAssetsProvider, showAssetContextMenu, modsProvider, multiModsProvider, resetSelectedMod, setSelectedMod, build, SelectedModActionButtons (+10 more)

### Community 59 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 60 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 61 - "String?"
Cohesion: 0.11
Nodes (14): UpdateChecks, DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName (+6 more)

### Community 62 - "List"
Cohesion: 0.11
Nodes (13): fileLabel, folderName, label, subtypes, cancelled, invalidUrls, modName, ModUrlCheckResult (+5 more)

### Community 63 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 64 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 65 - "backup_target.dart"
Cohesion: 0.12
Nodes (17): BulkBackupPlan, file, FileVersion, folder, isKnown, isPathTaken, _isUnchanged, KeepBackup (+9 more)

### Community 66 - "bulk_actions_state.dart"
Cohesion: 0.11
Nodes (14): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+6 more)

### Community 67 - "log_panel_state.dart"
Cohesion: 0.12
Nodes (15): ShowBackups, copyWith, height, isOpen, levels, LogPanelNotifier, LogPanelState, maxHeight (+7 more)

### Community 68 - "log_panel.dart"
Cohesion: 0.11
Nodes (13): child, count, icon, isOn, isOpen, level, _LevelButton, onDone (+5 more)

### Community 69 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 70 - "delete_assets.dart"
Cohesion: 0.12
Nodes (14): build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _listAgain, _logDeleted (+6 more)

### Community 71 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.14
Nodes (6): ref, resetToDefaultSettings, saveSettings, container, main, root

### Community 72 - "log_providers.dart"
Cohesion: 0.15
Nodes (14): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+6 more)

### Community 73 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 74 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 75 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (15): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, lines (+7 more)

### Community 76 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 77 - "backup_sort_and_filter_state.dart"
Cohesion: 0.13
Nodes (12): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName, initial (+4 more)

### Community 78 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 79 - "backup_thumbnail_test.dart"
Cohesion: 0.14
Nodes (9): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover (+1 more)

### Community 80 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 81 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.14
Nodes (9): bundledPdfiumPath, contents, setUpPdfium, _maxHeight, _maxWidth, _ready, render, _render (+1 more)

### Community 82 - "pdf_thumbnail_test.dart"
Cohesion: 0.15
Nodes (10): PdfThumbnailRenderer, dispose, disposed, _Document, heights, main, _page, readPages (+2 more)

### Community 83 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 84 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.15
Nodes (8): backups, BackupsGrid, build, crossAxisCount, _Grid, backups, BackupsList, build

### Community 85 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 86 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 87 - "mods_grid.dart"
Cohesion: 0.15
Nodes (8): build, crossAxisCount, _Grid, mods, ModsGrid, build, mods, ModsList

### Community 88 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 89 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 90 - "library_identity_test.dart"
Cohesion: 0.14
Nodes (13): byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults, loadExistingAssetsLists (+5 more)

### Community 91 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 92 - "dart:io"
Cohesion: 0.15
Nodes (8): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl, build, path

### Community 93 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 94 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 95 - "package:dio/dio.dart"
Cohesion: 0.18
Nodes (5): failureReason, dio, dioProvider, dio, main

### Community 96 - "startup_update.dart"
Cohesion: 0.17
Nodes (6): _checkingManually, child, clear, manual, start, _startup

### Community 97 - "release_check.dart"
Cohesion: 0.17
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 98 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (9): AssetFileMap, assetBundles, audio, empty, images, models, ofType, pdf (+1 more)

### Community 99 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 100 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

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

### Community 105 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 106 - "bulk_results.dart"
Cohesion: 0.18
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 107 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 108 - "backup_catalog_test.dart"
Cohesion: 0.18
Nodes (9): add, addMod, backups, catalog, container, _linkFolder, main, paths (+1 more)

### Community 109 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 110 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 111 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 112 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 113 - "log_entry_row.dart"
Cohesion: 0.20
Nodes (8): LogEntry, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod, onToggle

### Community 114 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 116 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): BackupFile, entries, name, parts, readBackupContents, size, type, _typeOf

### Community 117 - "package:tts_mod_vault/src/logging/log_entry.dart"
Cohesion: 0.25
Nodes (4): LogLevel, color, icon, LogLevelStyle

### Community 119 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 120 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 121 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 122 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 123 - "data_folder_error.dart"
Cohesion: 0.29
Nodes (6): build, DataFolderError, _describe, error, onRetry, onStartWithout

### Community 124 - "asset_file_map_test.dart"
Cohesion: 0.29
Nodes (4): FolderNames, find, main, mapOf

### Community 125 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 126 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 127 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 128 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 129 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 132 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 133 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **3181 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3176 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3369 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **10 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `Size`, `win32_window.cpp`, `FlutterWindow`, `.MessageHandler`, `flutter_window.h`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3181 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002688172043010753 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `library.dart` to `settingsProvider`, `directories_state.dart`, `directories.dart`, `modsProvider`, `settings_dialog.dart`?**
  _High betweenness centrality (0.005) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002717391304347826 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `library.dart`?**
  _High betweenness centrality (0.004) - this node is a cross-community bridge._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
