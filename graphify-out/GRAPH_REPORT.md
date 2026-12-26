# Graph Report - TTS-Mod-Vault  (2026-12-26)

## Corpus Check
- 232 files · ~122,580 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4182 nodes · 6419 edges · 143 communities (136 shown, 7 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- backup_restore.dart
- backup_actions.dart
- package:material_ui/material_ui.dart
- selected_mod_view.dart
- package:tts_mod_vault/src/localization/app_text.dart
- settingsProvider
- package:path/path.dart
- delete_assets.dart
- library_loader.dart
- modsProvider
- mod.dart
- download.dart
- bulk_actions.dart
- package:tts_mod_vault/src/library/mod.dart
- storage.dart
- log_panel.dart
- actionInProgressProvider
- startup_update.dart
- backup_providers.dart
- settings_dialog.dart
- asset_file_map.dart
- library.dart
- workshop_test.dart
- backup_state.dart
- dart:ui
- restore_test.dart
- settings_state.dart
- select_directories_widget_test.dart
- dart:io
- backup_writer.dart
- my_application.cc
- zip_central_directory_reader.dart
- library_providers.dart
- pdf_thumbnail_test.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- log_entry.dart
- data_folder_error_test.dart
- backup_catalog_test.dart
- asset_folder_worker.dart
- selected_mod_actions_menu.dart
- asset_index.dart
- backup_target.dart
- win32_window.cpp
- graphify.py
- data_folder_test.dart
- FlutterWindow
- data_folder.dart
- HookConsumerWidget
- mods_page.dart
- directories_state.dart
- workshop_install.dart
- sort_and_filter_state.dart
- asset_folder_worker_test.dart
- folder_listing.dart
- StatelessWidget
- existing_backups.dart
- mods_grid.dart
- package:hooks_riverpod/legacy.dart
- AppDelegate
- download_validation_dialog.dart
- backup_thumbnail_test.dart
- log_panel_test.dart
- log_entry_row.dart
- asset_urls.dart
- bulk_actions_state.dart
- log.dart
- pdf_thumbnail.dart
- log_file.dart
- Win32Window
- bulk_backup_test.dart
- bulk_failure_test.dart
- backup_sort_and_filter_state.dart
- backups_section_test.dart
- workshop_file.dart
- utils.cpp
- asset_lists.dart
- backup_lookup.dart
- library_urls.dart
- log_panel_state.dart
- directories.dart
- confirmation.dart
- download_by_id_result.dart
- library_identity_test.dart
- backup_cache.dart
- dart:typed_data
- sidebar.dart
- delete_assets_state.dart
- String?
- asset_index_state.dart
- List
- bulk_url_check_results_dialog.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- release_check.dart
- asset_name.dart
- mod_update_result.dart
- bulk_results.dart
- settings.dart
- desktop_picker.dart
- sorted_search_test.dart
- download_validation_result.dart
- backup_sort_and_filter.dart
- url_extraction_test.dart
- int get
- cleanup.dart
- String get
- existing_backup.dart
- existing_backups_state.dart
- bulk_update_results_dialog.dart
- library_state.dart
- editable_list.dart
- .MessageHandler
- theme.dart
- backup_contents.dart
- bulkActionsProvider
- files.dart
- package:tts_mod_vault/src/logging/log_entry.dart
- shared_asset_helpers.dart
- backup_filename.dart
- showBackupsProvider
- AppLocalizations
- usual_data_folder.dart
- asset_file_map_test.dart
- cleanup_state.dart
- zip_asset_counter.dart
- backups_grid.dart
- mod_url_check_result.dart
- library_column.dart
- formatting.dart
- asset.dart
- message_progress_indicator.dart
- links.dart
- asset_extension.dart
- Size
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh
- SendPort

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 56 edges
2. `actionInProgressProvider` - 43 edges
3. `settingsProvider` - 41 edges
4. `logProvider` - 39 edges
5. `directoriesProvider` - 37 edges
6. `selectedModTypeProvider` - 34 edges
7. `Win32Window` - 26 edges
8. `ModsStateNotifier` - 19 edges
9. `downloadProvider` - 18 edges
10. `libraryUrlsProvider` - 17 edges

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

## Communities (143 total, 7 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (734): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+726 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (727): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+719 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, assetKeys, assets, _assetUrlRegex, before, buffer, buildAssetListsFromUrls, bytes (+89 more)

### Community 3 - "backup_restore.dart"
Cohesion: 0.04
Nodes (49): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+41 more)

### Community 4 - "backup_actions.dart"
Cohesion: 0.04
Nodes (42): _askHowToImport, chosen, confirmed, container, context, _delete, deleteAllBackups, deleteBackup (+34 more)

### Community 5 - "package:material_ui/material_ui.dart"
Cohesion: 0.10
Nodes (4): build, selectedMod, main, main

### Community 6 - "selected_mod_view.dart"
Cohesion: 0.05
Nodes (33): Asset, AssetTypeEnum, counts, deleted, deletePlannedAssets, details, exclusive, owners (+25 more)

### Community 7 - "package:tts_mod_vault/src/localization/app_text.dart"
Cohesion: 0.08
Nodes (18): initialModsDirExists, initialSavesDirExists, createBackup, ref, _resolveSources, _runWriter, BackupLocationChoice, confirmed (+10 more)

### Community 8 - "settingsProvider"
Cohesion: 0.08
Nodes (42): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+34 more)

### Community 9 - "package:path/path.dart"
Cohesion: 0.06
Nodes (27): ExistingBackup, showBackupContextMenu, backup, backup, _BackupCover, hashCode, loadImage, operator (+19 more)

### Community 10 - "delete_assets.dart"
Cohesion: 0.05
Nodes (30): build, Vault, build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic (+22 more)

### Community 11 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 12 - "modsProvider"
Cohesion: 0.09
Nodes (37): existingAssetListsProvider, CleanupNotifier, startCleanup, DeleteAssetsNotifier, getModsSharingAsset, _plan, ExistingBackupsStateNotifier, ImportBackupNotifier (+29 more)

### Community 13 - "mod.dart"
Cohesion: 0.05
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 14 - "download.dart"
Cohesion: 0.06
Nodes (32): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+24 more)

### Community 15 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (35): backupProvider, backupAllMods, _backupFilename, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+27 more)

### Community 16 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.07
Nodes (23): JsonConflictChoice, result, showJsonConflictDialog, Mod, mod, save, mod, mod (+15 more)

### Community 17 - "storage.dart"
Cohesion: 0.06
Nodes (35): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteMod, _entryMigrationKey, getAllModAudioPreferences (+27 more)

### Community 18 - "log_panel.dart"
Cohesion: 0.07
Nodes (26): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+18 more)

### Community 19 - "actionInProgressProvider"
Cohesion: 0.09
Nodes (32): actionInProgressProvider, backupSortAndFilterProvider, _publish, BackupFilterButton, build, BackupSortButton, build, _SeveralBackups (+24 more)

### Community 20 - "startup_update.dart"
Cohesion: 0.07
Nodes (22): build, _HelpListTile, icon, onTap, showHelpDialog, title, _checkingManually, child (+14 more)

### Community 21 - "backup_providers.dart"
Cohesion: 0.07
Nodes (30): backupContentsProvider, backupSortAndFilter, backupsSearchQueryProvider, BackupVersion, byPath, catalog, entries, existingBackups (+22 more)

### Community 22 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 23 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 24 - "library.dart"
Cohesion: 0.06
Nodes (31): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetListsFromUrls, _getAssetMapByType, _getAssetsByType, getCompleteMod (+23 more)

### Community 25 - "workshop_test.dart"
Cohesion: 0.07
Nodes (20): failureReason, dio, dioProvider, dio, main, adapter, container, dio (+12 more)

### Community 26 - "backup_state.dart"
Cohesion: 0.06
Nodes (30): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupStatusEnum, cancelled (+22 more)

### Community 27 - "dart:ui"
Cohesion: 0.08
Nodes (18): CHANGE, getChangelog, showChangelogDialog, asset, showDownloadResultsDialog, build, cached, index (+10 more)

### Community 28 - "restore_test.dart"
Cohesion: 0.07
Nodes (20): backup, main, write, main, root, send, source, target (+12 more)

### Community 29 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 30 - "select_directories_widget_test.dart"
Cohesion: 0.07
Nodes (17): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+9 more)

### Community 31 - "dart:io"
Cohesion: 0.10
Nodes (15): bundledPdfiumPath, contents, setUpPdfium, main, main, mod, root, target (+7 more)

### Community 32 - "backup_writer.dart"
Cohesion: 0.08
Nodes (22): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+14 more)

### Community 33 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 34 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 35 - "library_providers.dart"
Cohesion: 0.08
Nodes (22): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+14 more)

### Community 36 - "pdf_thumbnail_test.dart"
Cohesion: 0.09
Nodes (16): _maxHeight, _maxWidth, PdfThumbnailRenderer, _ready, render, _render, _tail, dispose (+8 more)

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

### Community 41 - "backup_catalog_test.dart"
Cohesion: 0.09
Nodes (14): main, add, addMod, backups, catalog, container, _linkFolder, main (+6 more)

### Community 42 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (21): add, AssetFolderResult, AssetFolderWorker, cancel, _cancelled, _countAssets, existing, _fail (+13 more)

### Community 43 - "selected_mod_actions_menu.dart"
Cohesion: 0.09
Nodes (19): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue, refreshingSharedAssets (+11 more)

### Community 44 - "asset_index.dart"
Cohesion: 0.09
Nodes (22): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+14 more)

### Community 45 - "backup_target.dart"
Cohesion: 0.09
Nodes (22): add, BulkBackupPlan, _entries, entryOf, file, FileVersion, folder, _identity (+14 more)

### Community 46 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 47 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 48 - "data_folder_test.dart"
Cohesion: 0.10
Nodes (15): contents, current, expectEverything, folder, lock, main, makeEarlier, old (+7 more)

### Community 49 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 50 - "data_folder.dart"
Cohesion: 0.10
Nodes (19): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataInUse, _expectSame (+11 more)

### Community 51 - "HookConsumerWidget"
Cohesion: 0.14
Nodes (20): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+12 more)

### Community 52 - "mods_page.dart"
Cohesion: 0.11
Nodes (3): BackupsColumn, build, ModsColumn

### Community 53 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 54 - "workshop_install.dart"
Cohesion: 0.10
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 55 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 56 - "asset_folder_worker_test.dart"
Cohesion: 0.11
Nodes (9): find, folder, main, port, _resolve, root, show, summarize (+1 more)

### Community 57 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 58 - "StatelessWidget"
Cohesion: 0.11
Nodes (17): HelpTooltip, _FileFilters, _Message, _Title, _MissingFilesButton, _OpenImagesViewerButton, _LevelButton, _ResizeHandle (+9 more)

### Community 59 - "existing_backups.dart"
Cohesion: 0.11
Nodes (17): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+9 more)

### Community 60 - "mods_grid.dart"
Cohesion: 0.11
Nodes (11): backups, BackupsList, build, build, crossAxisCount, _Grid, mods, ModsGrid (+3 more)

### Community 61 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.12
Nodes (10): backups, isHidden, path, selection, true, isHidden, mod, true (+2 more)

### Community 62 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 63 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 64 - "backup_thumbnail_test.dart"
Cohesion: 0.11
Nodes (12): build, GridCover, path, bytes, decodedSize, image, main, picture (+4 more)

### Community 65 - "log_panel_test.dart"
Cohesion: 0.12
Nodes (12): App, build, container, log, main, mods, named, open (+4 more)

### Community 66 - "log_entry_row.dart"
Cohesion: 0.11
Nodes (14): build, DataFolderError, _describe, error, onRetry, onStartWithout, LogEntry, build (+6 more)

### Community 67 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 68 - "bulk_actions_state.dart"
Cohesion: 0.11
Nodes (14): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+6 more)

### Community 69 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 70 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (13): asset, build, cancel, _cancelled, fileName, PdfThumbnail, _PlaceholderTile, renderer (+5 more)

### Community 71 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 72 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 73 - "bulk_backup_test.dart"
Cohesion: 0.12
Nodes (15): addBackup, addMod, addSavedObject, backups, container, load, main, names (+7 more)

### Community 74 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (15): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, lines (+7 more)

### Community 75 - "backup_sort_and_filter_state.dart"
Cohesion: 0.13
Nodes (12): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName, initial (+4 more)

### Community 76 - "backups_section_test.dart"
Cohesion: 0.13
Nodes (14): backupFile, card, container, finishAction, json, logged, main, modFile (+6 more)

### Community 77 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 78 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 79 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 80 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 81 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 82 - "log_panel_state.dart"
Cohesion: 0.14
Nodes (12): copyWith, height, isOpen, levels, maxHeight, minHeight, query, _save (+4 more)

### Community 83 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 84 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 85 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 86 - "library_identity_test.dart"
Cohesion: 0.14
Nodes (13): byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults, loadExistingAssetsLists (+5 more)

### Community 87 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 88 - "dart:typed_data"
Cohesion: 0.15
Nodes (7): compare, main, close, closed, fetch, FixtureAdapter, requests

### Community 89 - "sidebar.dart"
Cohesion: 0.15
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 90 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 91 - "String?"
Cohesion: 0.17
Nodes (8): UpdateChecks, cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 92 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (9): AssetFileMap, assetBundles, audio, empty, images, models, ofType, pdf (+1 more)

### Community 93 - "List"
Cohesion: 0.17
Nodes (9): fileLabel, folderName, label, subtypes, cancelled, copyWith, failedPaths, ImportBackupState (+1 more)

### Community 94 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 95 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 96 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 97 - "release_check.dart"
Cohesion: 0.18
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 98 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 99 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 100 - "bulk_results.dart"
Cohesion: 0.18
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 101 - "settings.dart"
Cohesion: 0.20
Nodes (3): ref, resetToDefaultSettings, saveSettings

### Community 102 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 103 - "sorted_search_test.dart"
Cohesion: 0.18
Nodes (8): build, container, main, _mod, mods, name, read, reads

### Community 104 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 105 - "backup_sort_and_filter.dart"
Cohesion: 0.20
Nodes (8): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption

### Community 106 - "url_extraction_test.dart"
Cohesion: 0.20
Nodes (6): header, left, main, path, readIntoSync, _SlowFile

### Community 107 - "int get"
Cohesion: 0.20
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 108 - "cleanup.dart"
Cohesion: 0.20
Nodes (9): cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, filesToDelete, ref (+1 more)

### Community 109 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 110 - "existing_backup.dart"
Cohesion: 0.20
Nodes (9): copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath, parentFolderName (+1 more)

### Community 111 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 112 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 113 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 114 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 116 - "theme.dart"
Cohesion: 0.17
Nodes (4): darkTheme, ClickablePopupMenuItem, showSnackBar, snackBar

### Community 117 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): BackupFile, entries, name, parts, readBackupContents, size, type, _typeOf

### Community 118 - "bulkActionsProvider"
Cohesion: 0.25
Nodes (9): BackupNotifier, BackupState, deleteBackup, bulkActionsProvider, build, BulkActionsProgressBar, selectedModsListProvider, build (+1 more)

### Community 119 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 120 - "package:tts_mod_vault/src/logging/log_entry.dart"
Cohesion: 0.25
Nodes (4): LogLevel, color, icon, LogLevelStyle

### Community 122 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 123 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 124 - "showBackupsProvider"
Cohesion: 0.32
Nodes (8): existingBackupsProvider, backupToRevealProvider, revealBackup, showBackupsProvider, showMods, ModsPage, build, ModsSelector

### Community 125 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 126 - "usual_data_folder.dart"
Cohesion: 0.25
Nodes (6): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder

### Community 127 - "asset_file_map_test.dart"
Cohesion: 0.29
Nodes (4): FolderNames, find, main, mapOf

### Community 128 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 129 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 130 - "backups_grid.dart"
Cohesion: 0.29
Nodes (5): backups, BackupsGrid, build, crossAxisCount, _Grid

### Community 131 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 132 - "library_column.dart"
Cohesion: 0.33
Nodes (4): build, child, LibraryColumn, toolbar

### Community 133 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 134 - "asset.dart"
Cohesion: 0.40
Nodes (4): type, fileExists, filePath, url

### Community 135 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 136 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 138 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **3136 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3131 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3321 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **7 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `Size`, `win32_window.cpp`, `FlutterWindow`, `.MessageHandler`, `flutter_window.h`?**
  _High betweenness centrality (0.022) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3136 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0027137042062415195 - nodes in this community are weakly interconnected._
- **Why does `FlutterWindow` connect `FlutterWindow` to `Win32Window`, `flutter_window.h`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0027434842249657062 - nodes in this community are weakly interconnected._
- **Why does `Size` connect `Size` to `Win32Window`, `win32_window.cpp`?**
  _High betweenness centrality (0.011) - this node is a cross-community bridge._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
