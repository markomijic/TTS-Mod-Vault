# Graph Report - TTS-Mod-Vault  (2026-12-26)

## Corpus Check
- 237 files · ~124,229 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4280 nodes · 6573 edges · 138 communities (131 shown, 7 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- package:material_ui/material_ui.dart
- library.dart
- backups_section_test.dart
- backup_restore.dart
- dart:io
- workshop_test.dart
- HookConsumerWidget
- actionInProgressProvider
- library_loader.dart
- storage.dart
- restore_test.dart
- existing_backups.dart
- package:tts_mod_vault/src/library/mod.dart
- data_folder_test.dart
- download.dart
- mod.dart
- backup_actions.dart
- asset_file_map.dart
- settings_dialog.dart
- backup_state.dart
- folder_listing.dart
- select_directories_widget_test.dart
- package:tts_mod_vault/src/localization/app_text.dart
- backups_list_item.dart
- startup_update.dart
- modsProvider
- settings_state.dart
- pdf_thumbnail_test.dart
- mods_page.dart
- backup_writer.dart
- my_application.cc
- asset_index.dart
- zip_central_directory_reader.dart
- library_providers.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- win32_window.cpp
- log_entry.dart
- library_identity_test.dart
- asset_folder_worker_test.dart
- asset_folder_worker.dart
- package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart
- package:hooks_riverpod/legacy.dart
- bulk_actions.dart
- selected_mod_view.dart
- graphify.py
- desktop_picker.dart
- data_folder.dart
- backup_providers.dart
- sort_and_filter_state.dart
- package:path/path.dart
- directories_state.dart
- pdf_thumbnail.dart
- ModsStateNotifier
- AppDelegate
- download_validation_dialog.dart
- backup_thumbnail_test.dart
- asset_urls.dart
- delete_assets_state.dart
- backup_target.dart
- bulk_actions_state.dart
- log_panel.dart
- log.dart
- package:tts_mod_vault/src/assets/asset.dart
- delete_assets.dart
- selected_backup_view.dart
- log_providers.dart
- log_file.dart
- log_panel_state.dart
- delete_assets_test.dart
- sidebar.dart
- bulk_failure_test.dart
- url_extraction_test.dart
- debug_console.dart
- backup_sort_and_filter_state.dart
- utils.cpp
- asset_lists.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- images_viewer_grid_card.dart
- backup_lookup.dart
- selectedModTypeProvider
- library_urls.dart
- directories.dart
- confirmation.dart
- download_by_id_result.dart
- Win32Window
- bulk_backup_test.dart
- backup_cache.dart
- import_backups_dialog.dart
- mod_update_result.dart
- List
- backup_sort_and_filter.dart
- StatelessWidget
- bulk_url_check_results_dialog.dart
- custom_tooltip.dart
- .MessageHandler
- int get
- release_check.dart
- asset_name.dart
- cleanup.dart
- asset_deletion.dart
- existing_backup.dart
- bulk_results.dart
- mod_context_menu.dart
- settings.dart
- download_validation_result.dart
- FlutterWindow
- asset_index_state.dart
- String get
- existing_backups_state.dart
- bulk_update_results_dialog.dart
- library_state.dart
- log_entry_row.dart
- editable_list.dart
- .MessageHandler
- String?
- files.dart
- package:tts_mod_vault/src/logging/log_entry.dart
- shared_asset_helpers.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- AppLocalizations
- data_folder_error.dart
- bulkActionsProvider
- zip_asset_counter.dart
- formatting.dart
- message_progress_indicator.dart
- links.dart
- section_header.dart
- Size
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 60 edges
2. `actionInProgressProvider` - 45 edges
3. `settingsProvider` - 44 edges
4. `logProvider` - 39 edges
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

## Communities (138 total, 7 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (756): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+748 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (749): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+741 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, assetKeys, assets, _assetUrlRegex, before, buffer, buildAssetListsFromUrls, bytes (+89 more)

### Community 3 - "package:material_ui/material_ui.dart"
Cohesion: 0.07
Nodes (16): darkTheme, build, fixed, fixFilename, index, original, RenameData, selectedMod (+8 more)

### Community 4 - "library.dart"
Cohesion: 0.04
Nodes (53): existingAssetListsProvider, CleanupNotifier, startCleanup, getModsSharingAsset, _plan, BackupSortAndFilterNotifier, BackupSortAndFilterState, ImportBackupNotifier (+45 more)

### Community 5 - "backups_section_test.dart"
Cohesion: 0.04
Nodes (37): App, build, build, crossAxisCount, _Grid, mods, ModsGrid, build (+29 more)

### Community 6 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 7 - "dart:io"
Cohesion: 0.05
Nodes (34): main, failureReason, add, addMod, backups, catalog, container, _linkFolder (+26 more)

### Community 8 - "workshop_test.dart"
Cohesion: 0.05
Nodes (34): dio, dioProvider, bytes, _convert, decodedData, _detailsUrl, entries, error (+26 more)

### Community 9 - "HookConsumerWidget"
Cohesion: 0.08
Nodes (44): build, HelpMenu, build, Sidebar, build, ToolsMenu, build, StartupUpdatePrompt (+36 more)

### Community 10 - "actionInProgressProvider"
Cohesion: 0.08
Nodes (41): actionInProgressProvider, backupSortAndFilterProvider, backupsSearchQueryProvider, filteredBackupsProvider, matchedBackupsProvider, selectedBackupPathsProvider, _publish, BackupBulkActionsMenu (+33 more)

### Community 11 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 12 - "storage.dart"
Cohesion: 0.05
Nodes (39): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+31 more)

### Community 13 - "restore_test.dart"
Cohesion: 0.06
Nodes (25): backup, main, write, main, root, send, source, target (+17 more)

### Community 14 - "existing_backups.dart"
Cohesion: 0.06
Nodes (27): build, Vault, createBackup, ref, _resolveSources, _runWriter, addBackup, _countAssetsForFiles (+19 more)

### Community 15 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.06
Nodes (31): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+23 more)

### Community 16 - "data_folder_test.dart"
Cohesion: 0.06
Nodes (29): DataFolder, checkDocuments, documents, folder, _name, supportFolder, usualDataFolder, emptyError (+21 more)

### Community 17 - "download.dart"
Cohesion: 0.05
Nodes (33): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+25 more)

### Community 18 - "mod.dart"
Cohesion: 0.05
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 19 - "backup_actions.dart"
Cohesion: 0.06
Nodes (32): _askHowToImport, chosen, confirmed, container, context, _delete, deleteAllBackups, deleteBackup (+24 more)

### Community 20 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, AssetFileMap, _bytes, _candidate, containsKey, _current, empty (+24 more)

### Community 21 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, build, checkForUpdatesOnStartBox, defaultBackupSortOption (+22 more)

### Community 22 - "backup_state.dart"
Cohesion: 0.06
Nodes (32): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+24 more)

### Community 23 - "folder_listing.dart"
Cohesion: 0.06
Nodes (28): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+20 more)

### Community 24 - "select_directories_widget_test.dart"
Cohesion: 0.06
Nodes (25): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+17 more)

### Community 25 - "package:tts_mod_vault/src/localization/app_text.dart"
Cohesion: 0.10
Nodes (15): CHANGE, getChangelog, showChangelogDialog, result, showBackupConfirmDialog, BackupLocationChoice, confirmed, _confirmReplacing (+7 more)

### Community 26 - "backups_list_item.dart"
Cohesion: 0.07
Nodes (19): JsonConflictChoice, result, showJsonConflictDialog, backups, BackupsGrid, build, backup, crossAxisCount (+11 more)

### Community 27 - "startup_update.dart"
Cohesion: 0.08
Nodes (19): build, _HelpListTile, icon, onTap, showHelpDialog, title, _checkingManually, child (+11 more)

### Community 28 - "modsProvider"
Cohesion: 0.11
Nodes (30): deleteAssetsProvider, showAssetContextMenu, build, ImagesViewerGridCard, build, ImagesViewerPage, backupProvider, BackupProgressBar (+22 more)

### Community 29 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 30 - "pdf_thumbnail_test.dart"
Cohesion: 0.08
Nodes (19): bundledPdfiumPath, contents, setUpPdfium, _maxHeight, _maxWidth, PdfThumbnailRenderer, _ready, render (+11 more)

### Community 31 - "mods_page.dart"
Cohesion: 0.08
Nodes (4): initialModsDirExists, initialSavesDirExists, BackupsColumn, build

### Community 32 - "backup_writer.dart"
Cohesion: 0.08
Nodes (22): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+14 more)

### Community 33 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 34 - "asset_index.dart"
Cohesion: 0.08
Nodes (22): FolderNames, add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel (+14 more)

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

### Community 39 - "win32_window.cpp"
Cohesion: 0.11
Nodes (8): Win32Window::Destroy(), Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 40 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 41 - "library_identity_test.dart"
Cohesion: 0.09
Nodes (22): BackupCache, Storage, _Storage, _Cache, _Directory, _Storage, byPath, clearAllModData (+14 more)

### Community 42 - "asset_folder_worker_test.dart"
Cohesion: 0.09
Nodes (14): ExistingAssetsNotifier, ExistingAssetsListsState, _CannotBeSent, find, folder, main, port, _resolve (+6 more)

### Community 43 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (21): add, AssetFolderResult, AssetFolderWorker, cancel, _cancelled, _countAssets, existing, _fail (+13 more)

### Community 44 - "package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart"
Cohesion: 0.12
Nodes (10): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue, refreshingSharedAssets (+2 more)

### Community 45 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.10
Nodes (12): backups, isHidden, path, selection, true, isHidden, mod, modToRevealProvider (+4 more)

### Community 46 - "bulk_actions.dart"
Cohesion: 0.10
Nodes (22): cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll, _cancelImportingBackups, _cancelUpdateModsAll, _cancelUpdateUrls, deleteAssetsAllMods (+14 more)

### Community 47 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+7 more)

### Community 48 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 49 - "desktop_picker.dart"
Cohesion: 0.09
Nodes (17): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+9 more)

### Community 50 - "data_folder.dart"
Cohesion: 0.10
Nodes (19): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataInUse, _expectSame (+11 more)

### Community 51 - "backup_providers.dart"
Cohesion: 0.10
Nodes (16): backupContentsProvider, backupSortAndFilter, BackupVersion, byPath, catalog, entries, existingBackups, filtered (+8 more)

### Community 52 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (18): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+10 more)

### Community 53 - "package:path/path.dart"
Cohesion: 0.12
Nodes (10): main, main, mod, root, target, files, main, root (+2 more)

### Community 54 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 55 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (16): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+8 more)

### Community 56 - "ModsStateNotifier"
Cohesion: 0.14
Nodes (17): build, SelectDirectoriesWidget, build, SplashPage, backupCacheProvider, ExistingBackupsStateNotifier, loadExistingBackups, ModsStateNotifier (+9 more)

### Community 57 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 58 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 59 - "backup_thumbnail_test.dart"
Cohesion: 0.11
Nodes (12): build, GridCover, path, bytes, decodedSize, image, main, picture (+4 more)

### Community 60 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 61 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 62 - "backup_target.dart"
Cohesion: 0.12
Nodes (17): BulkBackupPlan, file, FileVersion, folder, isKnown, isPathTaken, _isUnchanged, KeepBackup (+9 more)

### Community 63 - "bulk_actions_state.dart"
Cohesion: 0.11
Nodes (14): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+6 more)

### Community 64 - "log_panel.dart"
Cohesion: 0.11
Nodes (13): child, count, icon, isOn, isOpen, level, onDone, onDrag (+5 more)

### Community 65 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 66 - "package:tts_mod_vault/src/assets/asset.dart"
Cohesion: 0.12
Nodes (12): Asset, type, fileExists, filePath, AssetTypeEnum, fileLabel, folderName, label (+4 more)

### Community 67 - "delete_assets.dart"
Cohesion: 0.12
Nodes (14): build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _listAgain, _logDeleted (+6 more)

### Community 68 - "selected_backup_view.dart"
Cohesion: 0.12
Nodes (15): backup, backups, file, _FileFilters, _FileRow, files, _Message, onSearch (+7 more)

### Community 69 - "log_providers.dart"
Cohesion: 0.15
Nodes (14): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+6 more)

### Community 70 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 71 - "log_panel_state.dart"
Cohesion: 0.12
Nodes (14): copyWith, height, isOpen, levels, LogPanelNotifier, LogPanelState, maxHeight, minHeight (+6 more)

### Community 72 - "delete_assets_test.dart"
Cohesion: 0.12
Nodes (15): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+7 more)

### Community 73 - "sidebar.dart"
Cohesion: 0.13
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 74 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (15): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, lines (+7 more)

### Community 75 - "url_extraction_test.dart"
Cohesion: 0.14
Nodes (8): compare, main, header, left, main, path, readIntoSync, _SlowFile

### Community 76 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 77 - "backup_sort_and_filter_state.dart"
Cohesion: 0.13
Nodes (12): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName, initial (+4 more)

### Community 78 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 79 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 80 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.14
Nodes (10): filePath, getExtensionByType, BackupFile, entries, name, parts, readBackupContents, size (+2 more)

### Community 82 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 83 - "selectedModTypeProvider"
Cohesion: 0.20
Nodes (13): _cancelAllBackups, selectedModTypeProvider, build, ShowBackups, showBackupsProvider, showMods, build, ReplaceUrlDialog (+5 more)

### Community 84 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 85 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 86 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 87 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 88 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 89 - "bulk_backup_test.dart"
Cohesion: 0.14
Nodes (13): addBackup, addMod, backups, container, load, main, names, newContents (+5 more)

### Community 90 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 91 - "import_backups_dialog.dart"
Cohesion: 0.15
Nodes (10): ask, build, hasOthers, ImportBackupsDialog, importedCount, ImportOptions, label, NewerFiles (+2 more)

### Community 92 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 93 - "List"
Cohesion: 0.15
Nodes (9): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains, build, child, LibraryColumn (+1 more)

### Community 94 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 95 - "StatelessWidget"
Cohesion: 0.17
Nodes (11): HelpTooltip, _GroupHeader, _MissingFilesButton, _OpenImagesViewerButton, _LevelButton, _ResizeHandle, _ToolButton, SettingsFeaturesColumn (+3 more)

### Community 96 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 97 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 99 - "int get"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 100 - "release_check.dart"
Cohesion: 0.18
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 101 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 102 - "cleanup.dart"
Cohesion: 0.18
Nodes (10): assetType, cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, filesToDelete (+2 more)

### Community 103 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 104 - "existing_backup.dart"
Cohesion: 0.18
Nodes (10): copyWith, ExistingBackup, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath (+2 more)

### Community 105 - "bulk_results.dart"
Cohesion: 0.18
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 106 - "mod_context_menu.dart"
Cohesion: 0.18
Nodes (7): estimatedParentMenuWidth, estimatedSubmenuWidth, horizontalOffset, screenSize, _showBackupSubmenu, submenuPosition, submenuX

### Community 107 - "settings.dart"
Cohesion: 0.20
Nodes (3): ref, resetToDefaultSettings, saveSettings

### Community 108 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 109 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 111 - "asset_index_state.dart"
Cohesion: 0.20
Nodes (8): assetBundles, audio, empty, images, models, ofType, pdf, withType

### Community 112 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 113 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 114 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 115 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 116 - "log_entry_row.dart"
Cohesion: 0.20
Nodes (8): LogEntry, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod, onToggle

### Community 117 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 119 - "String?"
Cohesion: 0.22
Nodes (7): UpdateChecks, CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 120 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 121 - "package:tts_mod_vault/src/logging/log_entry.dart"
Cohesion: 0.25
Nodes (4): LogLevel, color, icon, LogLevelStyle

### Community 122 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 123 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 124 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 125 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 126 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 127 - "data_folder_error.dart"
Cohesion: 0.29
Nodes (6): build, DataFolderError, _describe, error, onRetry, onStartWithout

### Community 128 - "bulkActionsProvider"
Cohesion: 0.33
Nodes (7): DeleteAssetsNotifier, deleteBackup, bulkActionsProvider, BulkActionsProgressBar, selectedModsListProvider, build, MultiSelectView

### Community 129 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 130 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 131 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 132 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 133 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 134 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **3216 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3211 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3402 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **7 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DirectoriesNotifier` connect `library.dart` to `settings_dialog.dart`, `modsProvider`, `directories.dart`, `directories_state.dart`?**
  _High betweenness centrality (0.034) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3216 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002635046113306983 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `library.dart`?**
  _High betweenness centrality (0.034) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002663115845539281 - nodes in this community are weakly interconnected._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Should `package:material_ui/material_ui.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.06649616368286446 - nodes in this community are weakly interconnected._
