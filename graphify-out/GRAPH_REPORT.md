# Graph Report - TTS-Mod-Vault  (2026-12-27)

## Corpus Check
- 241 files · ~131,601 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4355 nodes · 6709 edges · 142 communities (131 shown, 11 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- dart:io
- library_isolates.dart
- package:hooks_riverpod/hooks_riverpod.dart
- library.dart
- modsProvider
- package:tts_mod_vault/src/assets/asset_type.dart
- backups_section_test.dart
- backup_restore.dart
- backup_target.dart
- transfer.dart
- library_loader.dart
- settings_dialog.dart
- bulk_actions.dart
- download.dart
- existing_backups.dart
- selected_backup_view.dart
- storage.dart
- backup_actions.dart
- cleanup.dart
- mod.dart
- actionInProgressProvider
- log_panel.dart
- asset_file_map.dart
- backup_state.dart
- settings_state.dart
- delete_assets_test.dart
- backup_writer.dart
- my_application.cc
- mods_page.dart
- zip_central_directory_reader.dart
- library_providers.dart
- StatelessWidget
- sort_and_filter.dart
- asset_url_scanner.dart
- log_entry.dart
- asset_folder_worker.dart
- asset_index.dart
- win32_window.cpp
- selected_mod_view.dart
- graphify.py
- library_identity_test.dart
- select_directories_widget_test.dart
- sort_and_filter_state.dart
- FlutterWindow
- data_folder.dart
- directories_state.dart
- workshop_install.dart
- workshop_test.dart
- dart:typed_data
- backup_providers.dart
- download_dialogs_test.dart
- backup_thumbnail_test.dart
- asset_folder_worker_test.dart
- folder_listing.dart
- mods_grid.dart
- AppDelegate
- download_validation_dialog.dart
- log_entry_row.dart
- asset_urls.dart
- bulk_actions_state.dart
- log.dart
- dart:convert
- pdf_thumbnail.dart
- library_section.dart
- log_file.dart
- log_panel_state.dart
- transfer_test.dart
- workshop_file.dart
- Win32Window
- bulk_failure_test.dart
- backup_cache.dart
- backup_sort_and_filter_state.dart
- download_rules.dart
- url_check_results_dialog.dart
- download_failures_test.dart
- utils.cpp
- asset_lists.dart
- String?
- pdf_thumbnail_test.dart
- backup_lookup.dart
- library_urls.dart
- confirmation.dart
- data_folder_error_test.dart
- download_by_id_result.dart
- data_folder_test.dart
- package:dio/dio.dart
- import_backups_dialog.dart
- backup_sort_and_filter.dart
- sidebar.dart
- release_check.dart
- asset_index_state.dart
- List
- delete_assets_state.dart
- bulk_url_check_results_dialog.dart
- download_validation_result.dart
- backup_writer_test.dart
- Fake
- int get
- desktop_picker_test.dart
- asset_name.dart
- asset_deletion.dart
- mod_update_result.dart
- desktop_picker.dart
- sorted_search_test.dart
- String get
- existing_backup.dart
- bulkActionsProvider
- existing_backups_state.dart
- bulk_update_results_dialog.dart
- library_state.dart
- editable_list.dart
- .MessageHandler
- help_dialog.dart
- asset_extension.dart
- url_replacement_preset.dart
- files.dart
- package:tts_mod_vault/src/assets/asset_name.dart
- shared_asset_helpers.dart
- backup_filename.dart
- download_state.dart
- AppLocalizations
- usual_data_folder.dart
- data_folder_error.dart
- backups_grid.dart
- mod_url_check_result.dart
- library_column.dart
- formatting.dart
- changelog.dart
- links.dart
- return
- asset_extension_test.dart
- Size
- theme.dart
- clickable_popup_menu_item.dart
- snack_bar.dart
- context_menu_action.dart
- DataFolder
- build_appimage.sh
- build_dmg.sh

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 58 edges
2. `actionInProgressProvider` - 43 edges
3. `settingsProvider` - 42 edges
4. `logProvider` - 39 edges
5. `directoriesProvider` - 38 edges
6. `selectedModTypeProvider` - 34 edges
7. `Win32Window` - 26 edges
8. `downloadProvider` - 19 edges
9. `ModsStateNotifier` - 19 edges
10. `libraryUrlsProvider` - 16 edges

## Surprising Connections (you probably didn't know these)
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/assets/asset_index.dart
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/assets/asset_index.dart
- `_Downloads` --inherits--> `DownloadNotifier`  [EXTRACTED]
  test/downloads/download_dialogs_test.dart → lib/src/downloads/download.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/library/library.dart

## Import Cycles
- None detected.

## Communities (142 total, 11 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (752): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+744 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (745): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+737 more)

### Community 2 - "dart:io"
Cohesion: 0.03
Nodes (79): main, main, open, putAll, root, add, addMod, backups (+71 more)

### Community 3 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, assetKeys, assets, _assetUrlRegex, before, buffer, buildAssetListsFromUrls, bytes (+89 more)

### Community 4 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.07
Nodes (21): initialModsDirExists, initialSavesDirExists, build, BackupLocationChoice, confirmed, _confirmReplacing, mod, PostBackupDeletionEnum (+13 more)

### Community 5 - "library.dart"
Cohesion: 0.03
Nodes (72): existingAssetListsProvider, build, DeleteAssetsNotifier, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAsset (+64 more)

### Community 6 - "modsProvider"
Cohesion: 0.06
Nodes (72): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, _checkingManually (+64 more)

### Community 7 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.06
Nodes (28): latestVersion, result, showDownloadLatestVersionDialog, Asset, AssetTypeEnum, asset, type, asset (+20 more)

### Community 8 - "backups_section_test.dart"
Cohesion: 0.04
Nodes (37): App, build, backups, isHidden, path, selection, true, isHidden (+29 more)

### Community 9 - "backup_restore.dart"
Cohesion: 0.04
Nodes (49): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+41 more)

### Community 10 - "backup_target.dart"
Cohesion: 0.05
Nodes (41): BackupFile, entries, name, parts, readBackupContents, size, type, _typeOf (+33 more)

### Community 11 - "transfer.dart"
Cohesion: 0.05
Nodes (37): attempt, cancelToken, canContinue, _continues, downloadToFile, downloadToMemory, _first, furthest (+29 more)

### Community 12 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 13 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, build, checkForUpdatesOnStartBox, defaultBackupSortOption (+22 more)

### Community 14 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (38): backupProvider, build, backupAllMods, _backupFilename, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll (+30 more)

### Community 15 - "download.dart"
Cohesion: 0.05
Nodes (37): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, checkUrl, _checkUrl, _coverFrom, _coverInWorker (+29 more)

### Community 16 - "existing_backups.dart"
Cohesion: 0.06
Nodes (27): build, Vault, createBackup, ref, _resolveSources, _runWriter, addBackup, _countAssetsForFiles (+19 more)

### Community 17 - "selected_backup_view.dart"
Cohesion: 0.06
Nodes (24): ExistingBackup, JsonConflictChoice, showBackupContextMenu, result, showJsonConflictDialog, backup, backup, hashCode (+16 more)

### Community 18 - "storage.dart"
Cohesion: 0.05
Nodes (36): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteMod, deleteModInvalidUrls, _entryMigrationKey (+28 more)

### Community 19 - "backup_actions.dart"
Cohesion: 0.06
Nodes (32): _askHowToImport, chosen, confirmed, container, context, _delete, deleteAllBackups, deleteBackup (+24 more)

### Community 20 - "cleanup.dart"
Cohesion: 0.06
Nodes (29): cancel, CleanupNotifier, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, filesToDelete (+21 more)

### Community 21 - "mod.dart"
Cohesion: 0.06
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 22 - "actionInProgressProvider"
Cohesion: 0.09
Nodes (34): actionInProgressProvider, backupSortAndFilterProvider, backupsSearchQueryProvider, filteredBackupsProvider, matchedBackupsProvider, _publish, BackupBulkActionsMenu, build (+26 more)

### Community 23 - "log_panel.dart"
Cohesion: 0.08
Nodes (26): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+18 more)

### Community 24 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 25 - "backup_state.dart"
Cohesion: 0.06
Nodes (30): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupStatusEnum, cancelled (+22 more)

### Community 26 - "settings_state.dart"
Cohesion: 0.07
Nodes (27): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+19 more)

### Community 27 - "delete_assets_test.dart"
Cohesion: 0.07
Nodes (23): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue, refreshingSharedAssets (+15 more)

### Community 28 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 29 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 30 - "mods_page.dart"
Cohesion: 0.09
Nodes (3): BackupsColumn, build, ModsColumn

### Community 31 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 32 - "library_providers.dart"
Cohesion: 0.08
Nodes (22): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+14 more)

### Community 33 - "StatelessWidget"
Cohesion: 0.08
Nodes (22): HelpTooltip, _FileFilters, _FileRow, _Message, _Title, _MissingFilesButton, _OpenImagesViewerButton, _LevelButton (+14 more)

### Community 34 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 35 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 36 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 37 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (21): add, AssetFolderResult, AssetFolderWorker, cancel, _cancelled, _countAssets, existing, _fail (+13 more)

### Community 38 - "asset_index.dart"
Cohesion: 0.09
Nodes (22): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+14 more)

### Community 39 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 40 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildListItems, downloadedOnly, ExistingAssetsFilter, hasMissingFiles (+7 more)

### Community 41 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 42 - "library_identity_test.dart"
Cohesion: 0.10
Nodes (15): main, main, byPath, clearAllModData, container, failClear, failReads, fixture (+7 more)

### Community 43 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (17): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+9 more)

### Community 44 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (19): SortAndFilterNotifier, copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders (+11 more)

### Community 45 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 46 - "data_folder.dart"
Cohesion: 0.10
Nodes (19): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataInUse, _expectSame (+11 more)

### Community 47 - "directories_state.dart"
Cohesion: 0.10
Nodes (20): DirectoriesNotifier, assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs (+12 more)

### Community 48 - "workshop_install.dart"
Cohesion: 0.10
Nodes (17): _convertInWorker, convertWorkshopData, decodedData, _detailsUrl, _download, entries, error, InstallResult (+9 more)

### Community 49 - "workshop_test.dart"
Cohesion: 0.10
Nodes (17): adapter, container, dio, endless, fields, fileBytes, fileStatus, main (+9 more)

### Community 50 - "dart:typed_data"
Cohesion: 0.11
Nodes (12): compare, main, header, left, main, path, readIntoSync, close (+4 more)

### Community 51 - "backup_providers.dart"
Cohesion: 0.11
Nodes (16): backupContentsProvider, backupSortAndFilter, BackupVersion, byPath, catalog, entries, existingBackups, filtered (+8 more)

### Community 52 - "download_dialogs_test.dart"
Cohesion: 0.12
Nodes (10): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results, cancelAllDownloads, cancels (+2 more)

### Community 53 - "backup_thumbnail_test.dart"
Cohesion: 0.11
Nodes (12): build, GridCover, path, bytes, decodedSize, image, main, picture (+4 more)

### Community 54 - "asset_folder_worker_test.dart"
Cohesion: 0.11
Nodes (9): find, folder, main, port, _resolve, root, show, summarize (+1 more)

### Community 55 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 56 - "mods_grid.dart"
Cohesion: 0.11
Nodes (11): backups, BackupsList, build, build, crossAxisCount, _Grid, mods, ModsGrid (+3 more)

### Community 57 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 58 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 59 - "log_entry_row.dart"
Cohesion: 0.11
Nodes (12): LogEntry, LogLevel, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod (+4 more)

### Community 60 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 61 - "bulk_actions_state.dart"
Cohesion: 0.11
Nodes (14): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+6 more)

### Community 62 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 63 - "dart:convert"
Cohesion: 0.12
Nodes (10): bundledPdfiumPath, contents, setUpPdfium, _maxHeight, _maxWidth, _ready, render, _render (+2 more)

### Community 64 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (13): asset, build, cancel, _cancelled, fileName, PdfThumbnail, _PlaceholderTile, renderer (+5 more)

### Community 65 - "library_section.dart"
Cohesion: 0.15
Nodes (16): existingBackupsProvider, selectedBackupPathsProvider, BackupsGridCard, build, BackupsListItem, build, backupToRevealProvider, onBackupPointerDown (+8 more)

### Community 66 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 67 - "log_panel_state.dart"
Cohesion: 0.12
Nodes (14): copyWith, height, isOpen, levels, LogPanelNotifier, LogPanelState, maxHeight, minHeight (+6 more)

### Community 68 - "transfer_test.dart"
Cohesion: 0.12
Nodes (11): content, dio, download, file, main, ranges, rest, root (+3 more)

### Community 69 - "workshop_file.dart"
Cohesion: 0.12
Nodes (13): create, _discard, false, _isComplete, previous, recoverWorkshopJson, rename, replace (+5 more)

### Community 70 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 71 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (15): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, lines (+7 more)

### Community 72 - "backup_cache.dart"
Cohesion: 0.13
Nodes (11): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, _maxKeyBytes (+3 more)

### Community 73 - "backup_sort_and_filter_state.dart"
Cohesion: 0.13
Nodes (12): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName, initial (+4 more)

### Community 74 - "download_rules.dart"
Cohesion: 0.13
Nodes (14): hasByteOrderMark, host, _hostOf, _htmlTag, isExcludedDomain, isRetryableDownloadError, isWebPage, map (+6 more)

### Community 75 - "url_check_results_dialog.dart"
Cohesion: 0.13
Nodes (14): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+6 more)

### Community 76 - "download_failures_test.dart"
Cohesion: 0.14
Nodes (12): adapter, addMod, asked, container, download, fetch, files, images (+4 more)

### Community 77 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 78 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 79 - "String?"
Cohesion: 0.14
Nodes (9): type, fileExists, filePath, url, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete (+1 more)

### Community 80 - "pdf_thumbnail_test.dart"
Cohesion: 0.15
Nodes (10): PdfThumbnailRenderer, dispose, disposed, _Document, heights, main, _page, readPages (+2 more)

### Community 81 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 82 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 83 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 84 - "data_folder_error_test.dart"
Cohesion: 0.15
Nodes (9): emptyError, error, initializeStorage, main, opened, path, prepare, startEmpty (+1 more)

### Community 85 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 86 - "data_folder_test.dart"
Cohesion: 0.14
Nodes (12): contents, current, expectEverything, folder, lock, main, makeEarlier, old (+4 more)

### Community 87 - "package:dio/dio.dart"
Cohesion: 0.17
Nodes (6): failureReason, dio, dioProvider, dio, main, main

### Community 88 - "import_backups_dialog.dart"
Cohesion: 0.15
Nodes (10): ask, build, hasOthers, ImportBackupsDialog, importedCount, ImportOptions, label, NewerFiles (+2 more)

### Community 89 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, BackupSortAndFilterNotifier, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders (+2 more)

### Community 90 - "sidebar.dart"
Cohesion: 0.17
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 91 - "release_check.dart"
Cohesion: 0.17
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 92 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (9): AssetFileMap, assetBundles, audio, empty, images, models, ofType, pdf (+1 more)

### Community 93 - "List"
Cohesion: 0.17
Nodes (9): fileLabel, folderName, label, subtypes, cancelled, copyWith, failedPaths, ImportBackupState (+1 more)

### Community 94 - "delete_assets_state.dart"
Cohesion: 0.17
Nodes (11): copyWith, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete, sharedWithMods (+3 more)

### Community 95 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 96 - "download_validation_result.dart"
Cohesion: 0.18
Nodes (9): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, uncheckedUrls (+1 more)

### Community 97 - "backup_writer_test.dart"
Cohesion: 0.18
Nodes (7): main, _ProgressPort, root, send, source, target, write

### Community 98 - "Fake"
Cohesion: 0.20
Nodes (10): BackupCache, Storage, _Storage, _Cache, _Directory, _Storage, _FullDisk, _Storage (+2 more)

### Community 99 - "int get"
Cohesion: 0.18
Nodes (7): _BackupCover, _change, _changes, coverChanged, CoverImage, hashCode, operator

### Community 100 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 101 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 102 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 103 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 104 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 105 - "sorted_search_test.dart"
Cohesion: 0.18
Nodes (8): build, container, main, _mod, mods, name, read, reads

### Community 106 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 107 - "existing_backup.dart"
Cohesion: 0.20
Nodes (9): copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath, parentFolderName (+1 more)

### Community 108 - "bulkActionsProvider"
Cohesion: 0.22
Nodes (10): deleteBackup, bulkActionsProvider, build, BulkActionsProgressBar, DownloadNotifier, DownloadState, selectedModsListProvider, build (+2 more)

### Community 109 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 110 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 111 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 112 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 114 - "help_dialog.dart"
Cohesion: 0.22
Nodes (6): build, _HelpListTile, icon, onTap, showHelpDialog, title

### Community 115 - "asset_extension.dart"
Cohesion: 0.22
Nodes (7): any, brand, filePath, getExtensionByType, _mediaExtension, start, videos

### Community 116 - "url_replacement_preset.dart"
Cohesion: 0.22
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 117 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 119 - "package:tts_mod_vault/src/assets/asset_name.dart"
Cohesion: 0.25
Nodes (4): FolderNames, find, main, mapOf

### Community 120 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 121 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 122 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, isCheckingUrls, isDownloading, isDownloadingMods, progress, statusMessage

### Community 123 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 124 - "usual_data_folder.dart"
Cohesion: 0.25
Nodes (6): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder

### Community 125 - "data_folder_error.dart"
Cohesion: 0.29
Nodes (6): build, DataFolderError, _describe, error, onRetry, onStartWithout

### Community 126 - "backups_grid.dart"
Cohesion: 0.29
Nodes (5): backups, BackupsGrid, build, crossAxisCount, _Grid

### Community 127 - "mod_url_check_result.dart"
Cohesion: 0.29
Nodes (6): cancelled, invalidUrls, modName, ModUrlCheckResult, uncheckedUrls, unreachableDomains

### Community 128 - "library_column.dart"
Cohesion: 0.33
Nodes (4): build, child, LibraryColumn, toolbar

### Community 129 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 130 - "changelog.dart"
Cohesion: 0.40
Nodes (3): CHANGE, getChangelog, showChangelogDialog

### Community 131 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 134 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **3285 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3280 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3465 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **11 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `Size`, `win32_window.cpp`, `FlutterWindow`, `.MessageHandler`, `flutter_window.h`?**
  _High betweenness centrality (0.007) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3285 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0026490066225165563 - nodes in this community are weakly interconnected._
- **Why does `modsProvider` connect `modsProvider` to `library_providers.dart`, `library_section.dart`, `library.dart`, `package:tts_mod_vault/src/assets/asset_type.dart`, `bulkActionsProvider`, `bulk_actions.dart`, `directories_state.dart`, `existing_backups.dart`, `backup_providers.dart`, `cleanup.dart`, `actionInProgressProvider`?**
  _High betweenness centrality (0.005) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002677376171352075 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `directories_state.dart` to `settings_dialog.dart`, `cleanup.dart`, `library.dart`, `modsProvider`?**
  _High betweenness centrality (0.005) - this node is a cross-community bridge._
- **Should `dart:io` be split into smaller, more focused modules?**
  _Cohesion score 0.02700228832951945 - nodes in this community are weakly interconnected._
