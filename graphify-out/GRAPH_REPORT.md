# Graph Report - TTS-Mod-Vault  (2026-12-26)

## Corpus Check
- 232 files · ~121,545 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4165 nodes · 6401 edges · 141 communities (132 shown, 9 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- backup_restore.dart
- backup_actions.dart
- package:material_ui/material_ui.dart
- existing_backups.dart
- backup_providers.dart
- library_loader.dart
- dart:ui
- backups_section_test.dart
- modsProvider
- data_folder_test.dart
- mod.dart
- download.dart
- restore_test.dart
- storage.dart
- actionInProgressProvider
- log_panel.dart
- directoriesProvider
- package:tts_mod_vault/src/assets/asset_type.dart
- folder_listing.dart
- asset_file_map.dart
- package:tts_mod_vault/src/library/mod.dart
- workshop_test.dart
- settings_dialog.dart
- library.dart
- backup_state.dart
- settings_state.dart
- select_directories_widget_test.dart
- pdf_thumbnail_test.dart
- backups_list_item.dart
- bulk_actions.dart
- selected_backup_view.dart
- backup_writer.dart
- my_application.cc
- bulk_backup_test.dart
- zip_central_directory_reader.dart
- package:path/path.dart
- library_providers.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- log_entry.dart
- startup_update.dart
- asset_folder_worker.dart
- asset_index.dart
- win32_window.cpp
- selected_mod_view.dart
- graphify.py
- desktop_picker.dart
- FlutterWindow
- sorted_search_test.dart
- StatelessWidget
- mods_page.dart
- directories_state.dart
- workshop_install.dart
- sort_and_filter_state.dart
- HookConsumerWidget
- asset_folder_worker_test.dart
- AppDelegate
- download_validation_dialog.dart
- log_entry_row.dart
- backup_catalog_test.dart
- log_panel_test.dart
- asset_urls.dart
- backup_target.dart
- log.dart
- package:flutter_test/flutter_test.dart
- delete_assets.dart
- pdf_thumbnail.dart
- bulk_actions_state.dart
- log_file.dart
- log_panel_state.dart
- delete_assets_test.dart
- selectedModTypeProvider
- Win32Window
- bulk_failure_test.dart
- dart:io
- backup_sort_and_filter_state.dart
- return
- url_extraction_test.dart
- utils.cpp
- asset_lists.dart
- sidebar.dart
- String?
- backup_lookup.dart
- package:hooks_riverpod/legacy.dart
- library_urls.dart
- directories.dart
- confirmation.dart
- data_folder_error_test.dart
- download_by_id_result.dart
- library_identity_test.dart
- backup_cache.dart
- dart:typed_data
- error_message.dart
- delete_assets_state.dart
- selected_mod_actions_menu.dart
- asset_index_state.dart
- List
- bulk_url_check_results_dialog.dart
- custom_tooltip.dart
- asset_name.dart
- asset_deletion.dart
- mod_update_result.dart
- download_validation_result.dart
- backup_sort_and_filter.dart
- int get
- cleanup.dart
- String get
- existing_backups_state.dart
- bulk_results.dart
- bulk_update_results_dialog.dart
- library_state.dart
- editable_list.dart
- .MessageHandler
- backup_contents.dart
- bulkActionsProvider
- files.dart
- package:tts_mod_vault/src/assets/asset_name.dart
- shared_asset_helpers.dart
- backup_filename.dart
- download_state.dart
- AppLocalizations
- cleanup_state.dart
- zip_asset_counter.dart
- import_backup_state.dart
- mod_url_check_result.dart
- formatting.dart
- asset.dart
- message_progress_indicator.dart
- links.dart
- Size
- theme.dart
- clickable_popup_menu_item.dart
- snack_bar.dart
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh
- SendPort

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

## Communities (141 total, 9 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (730): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+722 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (723): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+715 more)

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
Cohesion: 0.12
Nodes (7): initialModsDirExists, initialSavesDirExists, build, mod, save, showUpdateUrlsDialog, main

### Community 6 - "existing_backups.dart"
Cohesion: 0.05
Nodes (33): build, Vault, addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath (+25 more)

### Community 7 - "backup_providers.dart"
Cohesion: 0.06
Nodes (38): backupContentsProvider, backupSortAndFilter, backupSortAndFilterProvider, backupsSearchQueryProvider, BackupVersion, byPath, catalog, entries (+30 more)

### Community 8 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 9 - "dart:ui"
Cohesion: 0.05
Nodes (29): CHANGE, getChangelog, showChangelogDialog, JsonConflictChoice, result, showJsonConflictDialog, BackupLocationChoice, confirmed (+21 more)

### Community 10 - "backups_section_test.dart"
Cohesion: 0.05
Nodes (30): backups, BackupsGrid, build, crossAxisCount, _Grid, backups, BackupsList, build (+22 more)

### Community 11 - "modsProvider"
Cohesion: 0.09
Nodes (38): existingAssetListsProvider, CleanupNotifier, startCleanup, DeleteAssetsNotifier, getModsSharingAsset, _plan, BackupSortAndFilterNotifier, BackupSortAndFilterState (+30 more)

### Community 12 - "data_folder_test.dart"
Cohesion: 0.06
Nodes (33): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataFolder, DataInUse (+25 more)

### Community 13 - "mod.dart"
Cohesion: 0.05
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 14 - "download.dart"
Cohesion: 0.06
Nodes (32): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+24 more)

### Community 15 - "restore_test.dart"
Cohesion: 0.06
Nodes (24): backup, main, write, main, root, send, source, target (+16 more)

### Community 16 - "storage.dart"
Cohesion: 0.06
Nodes (35): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteMod, _entryMigrationKey, getAllModAudioPreferences (+27 more)

### Community 17 - "actionInProgressProvider"
Cohesion: 0.11
Nodes (33): actionInProgressProvider, selectedUrlProvider, AssetsUrl, build, _SeveralBackups, _Summary, build, _BulkActionsDropDownButton (+25 more)

### Community 18 - "log_panel.dart"
Cohesion: 0.07
Nodes (26): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+18 more)

### Community 19 - "directoriesProvider"
Cohesion: 0.09
Nodes (33): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+25 more)

### Community 20 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.10
Nodes (12): Asset, filePath, getExtensionByType, AssetTypeEnum, asset, type, asset, showBackupContextMenu (+4 more)

### Community 21 - "folder_listing.dart"
Cohesion: 0.06
Nodes (28): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+20 more)

### Community 22 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 23 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.09
Nodes (15): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue, refreshingSharedAssets (+7 more)

### Community 24 - "workshop_test.dart"
Cohesion: 0.07
Nodes (20): failureReason, dio, dioProvider, dio, main, adapter, container, dio (+12 more)

### Community 25 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+20 more)

### Community 26 - "library.dart"
Cohesion: 0.06
Nodes (30): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetListsFromUrls, _getAssetsByType, getCompleteMod, getModBackupStatus (+22 more)

### Community 27 - "backup_state.dart"
Cohesion: 0.06
Nodes (30): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupStatusEnum, cancelled (+22 more)

### Community 28 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 29 - "select_directories_widget_test.dart"
Cohesion: 0.07
Nodes (17): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+9 more)

### Community 30 - "pdf_thumbnail_test.dart"
Cohesion: 0.08
Nodes (19): bundledPdfiumPath, contents, setUpPdfium, _maxHeight, _maxWidth, PdfThumbnailRenderer, _ready, render (+11 more)

### Community 31 - "backups_list_item.dart"
Cohesion: 0.10
Nodes (15): ExistingBackup, backup, backup, _BackupCover, hashCode, loadImage, operator, side (+7 more)

### Community 32 - "bulk_actions.dart"
Cohesion: 0.09
Nodes (27): backupProvider, BackupProgressBar, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+19 more)

### Community 33 - "selected_backup_view.dart"
Cohesion: 0.07
Nodes (20): backup, backups, file, _FileRow, files, onSearch, onSelected, search (+12 more)

### Community 34 - "backup_writer.dart"
Cohesion: 0.08
Nodes (22): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+14 more)

### Community 35 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 36 - "bulk_backup_test.dart"
Cohesion: 0.08
Nodes (18): main, addBackup, addMod, backups, container, load, main, names (+10 more)

### Community 37 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 38 - "package:path/path.dart"
Cohesion: 0.09
Nodes (9): selectedMod, main, mod, root, target, main, container, main (+1 more)

### Community 39 - "library_providers.dart"
Cohesion: 0.08
Nodes (22): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+14 more)

### Community 40 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 41 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 42 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 43 - "startup_update.dart"
Cohesion: 0.09
Nodes (15): build, _HelpListTile, icon, onTap, showHelpDialog, title, _checkingManually, child (+7 more)

### Community 44 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (21): add, AssetFolderResult, AssetFolderWorker, cancel, _cancelled, _countAssets, existing, _fail (+13 more)

### Community 45 - "asset_index.dart"
Cohesion: 0.09
Nodes (22): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+14 more)

### Community 46 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 47 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+7 more)

### Community 48 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 49 - "desktop_picker.dart"
Cohesion: 0.09
Nodes (17): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+9 more)

### Community 50 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 51 - "sorted_search_test.dart"
Cohesion: 0.11
Nodes (16): BackupCache, Storage, _Storage, _Cache, _Storage, _Storage, build, container (+8 more)

### Community 52 - "StatelessWidget"
Cohesion: 0.10
Nodes (18): HelpTooltip, _FileFilters, _GroupHeader, _Message, _Title, _MissingFilesButton, _OpenImagesViewerButton, _LevelButton (+10 more)

### Community 53 - "mods_page.dart"
Cohesion: 0.11
Nodes (3): BackupsColumn, build, ModsColumn

### Community 54 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 55 - "workshop_install.dart"
Cohesion: 0.10
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 56 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 57 - "HookConsumerWidget"
Cohesion: 0.14
Nodes (18): deleteAssetsProvider, showAssetContextMenu, build, ImagesViewerGridCard, build, ImagesViewerPage, build, SingleModBackupDialog (+10 more)

### Community 58 - "asset_folder_worker_test.dart"
Cohesion: 0.11
Nodes (9): find, folder, main, port, _resolve, root, show, summarize (+1 more)

### Community 59 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 60 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 61 - "log_entry_row.dart"
Cohesion: 0.11
Nodes (12): LogEntry, LogLevel, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod (+4 more)

### Community 62 - "backup_catalog_test.dart"
Cohesion: 0.12
Nodes (13): _Directory, add, addMod, backups, catalog, container, _linkFolder, main (+5 more)

### Community 63 - "log_panel_test.dart"
Cohesion: 0.12
Nodes (12): App, build, container, log, main, mods, named, open (+4 more)

### Community 64 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 65 - "backup_target.dart"
Cohesion: 0.12
Nodes (17): BulkBackupPlan, file, FileVersion, folder, isKnown, isPathTaken, _isUnchanged, KeepBackup (+9 more)

### Community 66 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 67 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.12
Nodes (10): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover (+2 more)

### Community 68 - "delete_assets.dart"
Cohesion: 0.12
Nodes (14): build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _listAgain, _logDeleted (+6 more)

### Community 69 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (13): asset, build, cancel, _cancelled, fileName, PdfThumbnail, _PlaceholderTile, renderer (+5 more)

### Community 70 - "bulk_actions_state.dart"
Cohesion: 0.12
Nodes (13): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, deleteAllAssets (+5 more)

### Community 71 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 72 - "log_panel_state.dart"
Cohesion: 0.12
Nodes (14): copyWith, height, isOpen, levels, LogPanelNotifier, LogPanelState, maxHeight, minHeight (+6 more)

### Community 73 - "delete_assets_test.dart"
Cohesion: 0.12
Nodes (15): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+7 more)

### Community 74 - "selectedModTypeProvider"
Cohesion: 0.19
Nodes (15): existingBackupsProvider, selectedModTypeProvider, build, ShowBackups, showBackupsProvider, showMods, build, ReplaceUrlDialog (+7 more)

### Community 75 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 76 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (15): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, lines (+7 more)

### Community 77 - "dart:io"
Cohesion: 0.13
Nodes (10): build, GridCover, path, checkDocuments, documents, folder, _name, supportFolder (+2 more)

### Community 78 - "backup_sort_and_filter_state.dart"
Cohesion: 0.13
Nodes (12): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName, initial (+4 more)

### Community 79 - "return"
Cohesion: 0.13
Nodes (10): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag (+2 more)

### Community 80 - "url_extraction_test.dart"
Cohesion: 0.14
Nodes (9): main, read, root, header, left, main, path, readIntoSync (+1 more)

### Community 81 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 82 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 83 - "sidebar.dart"
Cohesion: 0.14
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 84 - "String?"
Cohesion: 0.14
Nodes (10): UpdateChecks, copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath (+2 more)

### Community 85 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 86 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.16
Nodes (3): ref, resetToDefaultSettings, saveSettings

### Community 87 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 88 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 89 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 90 - "data_folder_error_test.dart"
Cohesion: 0.15
Nodes (9): emptyError, error, initializeStorage, main, opened, path, prepare, startEmpty (+1 more)

### Community 91 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 92 - "library_identity_test.dart"
Cohesion: 0.14
Nodes (13): byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults, loadExistingAssetsLists (+5 more)

### Community 93 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 94 - "dart:typed_data"
Cohesion: 0.15
Nodes (7): compare, main, close, closed, fetch, FixtureAdapter, requests

### Community 95 - "error_message.dart"
Cohesion: 0.15
Nodes (10): build, DataFolderError, _describe, error, onRetry, onStartWithout, build, e (+2 more)

### Community 96 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 97 - "selected_mod_actions_menu.dart"
Cohesion: 0.15
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 98 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (9): AssetFileMap, assetBundles, audio, empty, images, models, ofType, pdf (+1 more)

### Community 99 - "List"
Cohesion: 0.17
Nodes (8): fileLabel, folderName, label, subtypes, build, child, LibraryColumn, toolbar

### Community 100 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 101 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 102 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 103 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 104 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 105 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 106 - "backup_sort_and_filter.dart"
Cohesion: 0.20
Nodes (8): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption

### Community 107 - "int get"
Cohesion: 0.20
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 108 - "cleanup.dart"
Cohesion: 0.20
Nodes (9): cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, filesToDelete, ref (+1 more)

### Community 109 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 110 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 111 - "bulk_results.dart"
Cohesion: 0.20
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 112 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 113 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 114 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 116 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): BackupFile, entries, name, parts, readBackupContents, size, type, _typeOf

### Community 117 - "bulkActionsProvider"
Cohesion: 0.25
Nodes (9): BackupNotifier, BackupState, deleteBackup, bulkActionsProvider, build, BulkActionsProgressBar, selectedModsListProvider, build (+1 more)

### Community 118 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 120 - "package:tts_mod_vault/src/assets/asset_name.dart"
Cohesion: 0.25
Nodes (4): FolderNames, find, main, mapOf

### Community 121 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 122 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 123 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 124 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 125 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 126 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 127 - "import_backup_state.dart"
Cohesion: 0.33
Nodes (5): cancelled, copyWith, failedPaths, ImportBackupState, unindexedPath

### Community 128 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 129 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 130 - "asset.dart"
Cohesion: 0.40
Nodes (4): type, fileExists, filePath, url

### Community 131 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 132 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 133 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **3119 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3114 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3304 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **9 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `Size`, `win32_window.cpp`, `FlutterWindow`, `.MessageHandler`, `flutter_window.h`?**
  _High betweenness centrality (0.017) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3119 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002728512960436562 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `modsProvider` to `directories.dart`, `settings_dialog.dart`, `directories_state.dart`?**
  _High betweenness centrality (0.005) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002758620689655172 - nodes in this community are weakly interconnected._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0392156862745098 - nodes in this community are weakly interconnected._
