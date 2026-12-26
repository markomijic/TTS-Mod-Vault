# Graph Report - TTS-Mod-Vault  (2026-12-26)

## Corpus Check
- 233 files · ~121,782 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4182 nodes · 6421 edges · 135 communities (128 shown, 7 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- backups_section_test.dart
- package:material_ui/material_ui.dart
- backup_restore.dart
- backup_actions.dart
- actionInProgressProvider
- package:path/path.dart
- settingsProvider
- sidebar.dart
- library_loader.dart
- package:hooks_riverpod/hooks_riverpod.dart
- bulk_actions.dart
- selectedModTypeProvider
- data_folder_test.dart
- mod.dart
- download.dart
- storage.dart
- backup_state.dart
- folder_listing.dart
- selected_backup_view.dart
- settings_dialog.dart
- asset_file_map.dart
- package:tts_mod_vault/src/library/mod.dart
- pdf_thumbnail.dart
- restore_test.dart
- library_identity_test.dart
- library.dart
- settings_state.dart
- delete_assets_test.dart
- backup_catalog_test.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- workshop_test.dart
- backup_writer.dart
- my_application.cc
- modsProvider
- zip_central_directory_reader.dart
- library_providers.dart
- select_directories_widget_test.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- log_entry.dart
- asset_folder_worker.dart
- asset_index.dart
- win32_window.cpp
- selected_mod_view.dart
- graphify.py
- desktop_picker.dart
- FlutterWindow
- dart:io
- package:flutter_test/flutter_test.dart
- HookConsumerWidget
- data_folder_error_test.dart
- sort_and_filter_state.dart
- mods_page.dart
- bulk_results.dart
- directories_state.dart
- dart:convert
- String?
- asset_folder_worker_test.dart
- workshop_install.dart
- AppDelegate
- download_validation_dialog.dart
- package:tts_mod_vault/src/settings/settings_providers.dart
- asset_urls.dart
- existing_backups.dart
- backup_target.dart
- bulk_url_check_results_dialog.dart
- selected_mod_actions_menu.dart
- log_panel.dart
- log.dart
- delete_assets.dart
- bulk_actions_state.dart
- log_file.dart
- bulk_failure_test.dart
- backup_sort_and_filter_state.dart
- return
- log_panel_state.dart
- directories.dart
- Win32Window
- debug_console.dart
- StatelessWidget
- select_backup.dart
- package:hooks_riverpod/legacy.dart
- utils.cpp
- asset_lists.dart
- backup_lookup.dart
- url_check_results_dialog.dart
- library_urls.dart
- log_providers.dart
- confirmation.dart
- download_by_id_result.dart
- bulk_backup_test.dart
- backup_cache.dart
- delete_assets_state.dart
- asset_index_state.dart
- List
- custom_tooltip.dart
- asset_name.dart
- asset_deletion.dart
- mod_update_result.dart
- download_validation_result.dart
- backup_sort_and_filter.dart
- int get
- String get
- existing_backups_state.dart
- library_state.dart
- log_entry_row.dart
- editable_list.dart
- .MessageHandler
- backup_contents.dart
- files.dart
- package:tts_mod_vault/src/logging/log_entry.dart
- dart:typed_data
- package:tts_mod_vault/src/assets/asset_name.dart
- shared_asset_helpers.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- AppLocalizations
- usual_data_folder.dart
- cleanup_state.dart
- zip_asset_counter.dart
- formatting.dart
- bundled_pdfium.dart
- message_progress_indicator.dart
- links.dart
- asset_extension.dart
- section_header.dart
- Size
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
10. `libraryUrlsProvider` - 17 edges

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

## Communities (135 total, 7 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (730): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+722 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (723): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+715 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, assetKeys, assets, _assetUrlRegex, before, buffer, buildAssetListsFromUrls, bytes (+89 more)

### Community 3 - "backups_section_test.dart"
Cohesion: 0.04
Nodes (42): App, build, backups, BackupsGrid, build, crossAxisCount, _Grid, backups (+34 more)

### Community 4 - "package:material_ui/material_ui.dart"
Cohesion: 0.07
Nodes (22): CHANGE, getChangelog, showChangelogDialog, darkTheme, build, BackupLocationChoice, confirmed, _confirmReplacing (+14 more)

### Community 5 - "backup_restore.dart"
Cohesion: 0.04
Nodes (49): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+41 more)

### Community 6 - "backup_actions.dart"
Cohesion: 0.04
Nodes (42): _askHowToImport, chosen, confirmed, container, context, _delete, deleteAllBackups, deleteBackup (+34 more)

### Community 7 - "actionInProgressProvider"
Cohesion: 0.06
Nodes (40): actionInProgressProvider, backupContentsProvider, backupSortAndFilter, backupSortAndFilterProvider, backupsSearchQueryProvider, BackupVersion, byPath, catalog (+32 more)

### Community 8 - "package:path/path.dart"
Cohesion: 0.05
Nodes (29): build, cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, filesToDelete (+21 more)

### Community 9 - "settingsProvider"
Cohesion: 0.10
Nodes (40): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+32 more)

### Community 10 - "sidebar.dart"
Cohesion: 0.05
Nodes (27): build, _HelpListTile, icon, onTap, showHelpDialog, title, _GradientDivider, icon (+19 more)

### Community 11 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 12 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.08
Nodes (14): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue, refreshingSharedAssets (+6 more)

### Community 13 - "bulk_actions.dart"
Cohesion: 0.07
Nodes (40): Vault, backupProvider, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDownloadAll, _cancelDownloadAndBackupAll (+32 more)

### Community 14 - "selectedModTypeProvider"
Cohesion: 0.08
Nodes (34): deleteBackup, bulkActionsProvider, _cancelDeleteAssetsAll, build, _BulkActionsDropDownButton, BulkActionsMenu, build, BulkActionsProgressBar (+26 more)

### Community 15 - "data_folder_test.dart"
Cohesion: 0.06
Nodes (33): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataFolder, DataInUse (+25 more)

### Community 16 - "mod.dart"
Cohesion: 0.05
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 17 - "download.dart"
Cohesion: 0.06
Nodes (32): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+24 more)

### Community 18 - "storage.dart"
Cohesion: 0.06
Nodes (35): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteMod, _entryMigrationKey, getAllModAudioPreferences (+27 more)

### Community 19 - "backup_state.dart"
Cohesion: 0.06
Nodes (32): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+24 more)

### Community 20 - "folder_listing.dart"
Cohesion: 0.06
Nodes (28): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+20 more)

### Community 21 - "selected_backup_view.dart"
Cohesion: 0.07
Nodes (24): ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backup, backup, _BackupCover, hashCode (+16 more)

### Community 22 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 23 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 24 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.12
Nodes (7): bulkActionLimited, isHidden, mod, modToRevealProvider, true, mod, mod

### Community 25 - "pdf_thumbnail.dart"
Cohesion: 0.07
Nodes (23): PdfThumbnailRenderer, asset, build, cancel, _cancelled, fileName, PdfThumbnail, _PlaceholderTile (+15 more)

### Community 26 - "restore_test.dart"
Cohesion: 0.07
Nodes (20): backup, main, write, main, root, send, source, target (+12 more)

### Community 27 - "library_identity_test.dart"
Cohesion: 0.07
Nodes (25): Storage, _Storage, _Storage, byPath, clearAllModData, container, failClear, failReads (+17 more)

### Community 28 - "library.dart"
Cohesion: 0.07
Nodes (28): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetListsFromUrls, _getAssetsByType, getCompleteMod, getModBackupStatus (+20 more)

### Community 29 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 30 - "delete_assets_test.dart"
Cohesion: 0.07
Nodes (25): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+17 more)

### Community 31 - "backup_catalog_test.dart"
Cohesion: 0.08
Nodes (17): main, add, addMod, backups, catalog, container, _linkFolder, main (+9 more)

### Community 32 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.12
Nodes (10): Asset, AssetTypeEnum, asset, type, asset, showBackupContextMenu, asset, assetType (+2 more)

### Community 33 - "workshop_test.dart"
Cohesion: 0.08
Nodes (17): dio, main, adapter, container, dio, fields, fileStatus, main (+9 more)

### Community 34 - "backup_writer.dart"
Cohesion: 0.08
Nodes (22): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+14 more)

### Community 35 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 36 - "modsProvider"
Cohesion: 0.13
Nodes (25): CleanupNotifier, startCleanup, DeleteAssetsNotifier, getModsSharingAsset, _plan, updateUrlPrefixesAllMods, checkAllModAndSaveDomains, deleteMod (+17 more)

### Community 37 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 38 - "library_providers.dart"
Cohesion: 0.08
Nodes (22): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+14 more)

### Community 39 - "select_directories_widget_test.dart"
Cohesion: 0.08
Nodes (20): BackupCache, _Cache, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize (+12 more)

### Community 40 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 41 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 42 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 43 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (21): add, AssetFolderResult, AssetFolderWorker, cancel, _cancelled, _countAssets, existing, _fail (+13 more)

### Community 44 - "asset_index.dart"
Cohesion: 0.09
Nodes (22): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+14 more)

### Community 45 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 46 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+7 more)

### Community 47 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 48 - "desktop_picker.dart"
Cohesion: 0.09
Nodes (17): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+9 more)

### Community 49 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 50 - "dart:io"
Cohesion: 0.10
Nodes (13): failureReason, build, GridCover, path, bytes, decodedSize, image, main (+5 more)

### Community 51 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.11
Nodes (12): _Directory, main, mod, root, target, main, read, root (+4 more)

### Community 52 - "HookConsumerWidget"
Cohesion: 0.14
Nodes (20): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+12 more)

### Community 53 - "data_folder_error_test.dart"
Cohesion: 0.10
Nodes (15): build, DataFolderError, _describe, error, onRetry, onStartWithout, emptyError, error (+7 more)

### Community 54 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (18): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+10 more)

### Community 56 - "bulk_results.dart"
Cohesion: 0.10
Nodes (14): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results, build, _buildModItem (+6 more)

### Community 57 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 58 - "dart:convert"
Cohesion: 0.11
Nodes (9): _maxHeight, _maxWidth, _ready, render, _render, _tail, main, compare (+1 more)

### Community 59 - "String?"
Cohesion: 0.11
Nodes (14): UpdateChecks, type, fileExists, filePath, url, copyWith, filename, filepath (+6 more)

### Community 60 - "asset_folder_worker_test.dart"
Cohesion: 0.11
Nodes (9): find, folder, main, port, _resolve, root, show, summarize (+1 more)

### Community 61 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 62 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 63 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 64 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.12
Nodes (5): initialModsDirExists, initialSavesDirExists, container, main, root

### Community 65 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 66 - "existing_backups.dart"
Cohesion: 0.11
Nodes (17): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+9 more)

### Community 67 - "backup_target.dart"
Cohesion: 0.12
Nodes (17): BulkBackupPlan, file, FileVersion, folder, isKnown, isPathTaken, _isUnchanged, KeepBackup (+9 more)

### Community 68 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.11
Nodes (16): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains, build, _buildSummary, _buildSummaryItem (+8 more)

### Community 69 - "selected_mod_actions_menu.dart"
Cohesion: 0.11
Nodes (14): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+6 more)

### Community 70 - "log_panel.dart"
Cohesion: 0.11
Nodes (13): child, count, icon, isOn, isOpen, level, onDone, onDrag (+5 more)

### Community 71 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 72 - "delete_assets.dart"
Cohesion: 0.12
Nodes (14): build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _listAgain, _logDeleted (+6 more)

### Community 73 - "bulk_actions_state.dart"
Cohesion: 0.12
Nodes (13): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, deleteAllAssets (+5 more)

### Community 74 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 75 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (16): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, _Library (+8 more)

### Community 76 - "backup_sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (13): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName (+5 more)

### Community 77 - "return"
Cohesion: 0.13
Nodes (10): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag (+2 more)

### Community 78 - "log_panel_state.dart"
Cohesion: 0.12
Nodes (14): build, copyWith, height, isOpen, levels, LogPanelState, maxHeight, minHeight (+6 more)

### Community 79 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 80 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 81 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 82 - "StatelessWidget"
Cohesion: 0.13
Nodes (14): HelpTooltip, _FileFilters, _FileRow, _Message, _Title, _MissingFilesButton, _OpenImagesViewerButton, _LevelButton (+6 more)

### Community 83 - "select_backup.dart"
Cohesion: 0.15
Nodes (13): selectedBackupPathsProvider, BackupsGridCard, build, BackupsListItem, build, backups, backupToRevealProvider, isHidden (+5 more)

### Community 84 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.15
Nodes (4): initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 85 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 86 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 87 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 88 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 89 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 90 - "log_providers.dart"
Cohesion: 0.20
Nodes (11): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+3 more)

### Community 91 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 92 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 93 - "bulk_backup_test.dart"
Cohesion: 0.14
Nodes (13): addBackup, addMod, backups, container, load, main, names, newContents (+5 more)

### Community 94 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 95 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 96 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (9): AssetFileMap, assetBundles, audio, empty, images, models, ofType, pdf (+1 more)

### Community 97 - "List"
Cohesion: 0.17
Nodes (8): fileLabel, folderName, label, subtypes, build, child, LibraryColumn, toolbar

### Community 98 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 99 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 100 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 101 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 102 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 103 - "backup_sort_and_filter.dart"
Cohesion: 0.20
Nodes (8): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption

### Community 104 - "int get"
Cohesion: 0.20
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 105 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 106 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 107 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 108 - "log_entry_row.dart"
Cohesion: 0.20
Nodes (8): LogEntry, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod, onToggle

### Community 109 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 111 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): BackupFile, entries, name, parts, readBackupContents, size, type, _typeOf

### Community 112 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 113 - "package:tts_mod_vault/src/logging/log_entry.dart"
Cohesion: 0.25
Nodes (4): LogLevel, color, icon, LogLevelStyle

### Community 115 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 116 - "package:tts_mod_vault/src/assets/asset_name.dart"
Cohesion: 0.25
Nodes (4): FolderNames, find, main, mapOf

### Community 117 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 118 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 119 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 120 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 121 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 122 - "usual_data_folder.dart"
Cohesion: 0.25
Nodes (6): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder

### Community 123 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 124 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 125 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 126 - "bundled_pdfium.dart"
Cohesion: 0.40
Nodes (3): bundledPdfiumPath, contents, setUpPdfium

### Community 127 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 128 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 130 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 131 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **3129 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3124 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3318 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **7 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `Size`, `win32_window.cpp`, `.MessageHandler`, `FlutterWindow`, `flutter_window.h`?**
  _High betweenness centrality (0.022) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3129 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002728512960436562 - nodes in this community are weakly interconnected._
- **Why does `FlutterWindow` connect `FlutterWindow` to `Win32Window`, `flutter_window.h`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002758620689655172 - nodes in this community are weakly interconnected._
- **Why does `Size` connect `Size` to `Win32Window`, `win32_window.cpp`?**
  _High betweenness centrality (0.011) - this node is a cross-community bridge._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
