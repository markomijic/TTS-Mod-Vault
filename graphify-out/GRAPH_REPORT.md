# Graph Report - TTS-Mod-Vault  (2026-12-27)

## Corpus Check
- 246 files · ~136,926 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4468 nodes · 6904 edges · 158 communities (149 shown, 9 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- dart:io
- package:hooks_riverpod/hooks_riverpod.dart
- selected_mod_view.dart
- modsProvider
- library.dart
- backup_restore.dart
- backup_actions.dart
- package:path/path.dart
- HookConsumerWidget
- library_loader.dart
- download.dart
- delete_assets_test.dart
- storage.dart
- mod.dart
- backup_providers.dart
- bulk_actions.dart
- package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart
- settings_dialog.dart
- asset_file_map.dart
- backup_state.dart
- log_test.dart
- transfer.dart
- backup_target.dart
- settings_state.dart
- backup_writer.dart
- mods_page.dart
- my_application.cc
- zip_central_directory_reader.dart
- library_providers.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- log_entry.dart
- select_directories_widget_test.dart
- win32_window.cpp
- graphify.py
- transfer_test.dart
- logProvider
- json_file.dart
- FlutterWindow
- folder_listing.dart
- data_folder.dart
- asset_folder_worker.dart
- delete_assets.dart
- select_backup.dart
- backups_section_test.dart
- workshop_test.dart
- sort_and_filter_state.dart
- asset_folder_worker_test.dart
- download_dialogs_test.dart
- hidden_entries.dart
- directories_state.dart
- workshop_install.dart
- log_panel.dart
- AppDelegate
- download_validation_dialog.dart
- asset_index.dart
- asset_urls.dart
- existing_backups.dart
- bulk_actions_state.dart
- dart:typed_data
- StatelessWidget
- pdf_thumbnail.dart
- selected_mod_actions_menu.dart
- log_file.dart
- bulk_failure_test.dart
- log.dart
- backup_sort_and_filter_state.dart
- app_providers.dart
- startup_update.dart
- log_panel_state.dart
- directories.dart
- Win32Window
- bulk_backup_test.dart
- backup_cache.dart
- package:tts_mod_vault/src/assets/asset_name.dart
- package:hooks_riverpod/legacy.dart
- download_rules.dart
- url_check_results_dialog.dart
- download_failures_test.dart
- utils.cpp
- backup_thumbnail_test.dart
- asset_lists.dart
- pdf_thumbnail_test.dart
- backup_lookup.dart
- library_urls.dart
- confirmation.dart
- download_by_id_result.dart
- data_folder_test.dart
- delete_assets_state.dart
- data_folder_error_test.dart
- sidebar.dart
- asset_index_state.dart
- backups_list.dart
- bulk_url_check_results_dialog.dart
- return
- download_validation_result.dart
- backup_writer_test.dart
- custom_tooltip.dart
- int get
- desktop_picker_test.dart
- release_check.dart
- asset_name.dart
- cleanup.dart
- asset_deletion.dart
- mod_update_result.dart
- desktop_picker.dart
- backup_sort_and_filter.dart
- Fake
- String get
- existing_backup.dart
- existing_backups_state.dart
- bulk_update_results_dialog.dart
- Map
- log_entry_row.dart
- editable_list.dart
- .MessageHandler
- dart:convert
- help_dialog.dart
- String?
- asset_extension.dart
- backup_contents.dart
- download_state.dart
- url_replacement_preset.dart
- files.dart
- package:tts_mod_vault/src/logging/log_entry.dart
- pdf_thumbnail_renderer.dart
- app.dart
- data_folder_error.dart
- shared_asset_helpers.dart
- backup_filename.dart
- bulkActionsProvider
- AppLocalizations
- usual_data_folder.dart
- cleanup_state.dart
- zip_asset_counter.dart
- backups_grid.dart
- mod_url_check_result.dart
- mods_grid.dart
- List
- import_backup_state.dart
- library_column.dart
- formatting.dart
- changelog.dart
- bundled_pdfium.dart
- grid_cover.dart
- message_progress_indicator.dart
- links.dart
- Size
- theme.dart
- clickable_popup_menu_item.dart
- snack_bar.dart
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 60 edges
2. `actionInProgressProvider` - 43 edges
3. `settingsProvider` - 42 edges
4. `directoriesProvider` - 40 edges
5. `logProvider` - 39 edges
6. `selectedModTypeProvider` - 34 edges
7. `Win32Window` - 26 edges
8. `ModsStateNotifier` - 20 edges
9. `downloadProvider` - 19 edges
10. `libraryUrlsProvider` - 19 edges

## Surprising Connections (you probably didn't know these)
- `_Downloads` --inherits--> `DownloadNotifier`  [EXTRACTED]
  test/downloads/download_dialogs_test.dart → lib/src/downloads/download.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/library/sorted_search_test.dart → lib/src/library/library.dart

## Import Cycles
- None detected.

## Communities (158 total, 9 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (756): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+748 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (749): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+741 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (126): allAssets, assetKeys, AssetRenamer, assets, _assetUrlRegex, _asShown, before, buffer (+118 more)

### Community 3 - "dart:io"
Cohesion: 0.03
Nodes (79): main, _Directory, extension, main, main, open, putAll, root (+71 more)

### Community 4 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.07
Nodes (20): initialModsDirExists, initialSavesDirExists, build, BackupLocationChoice, confirmed, _confirmReplacing, mod, PostBackupDeletionEnum (+12 more)

### Community 5 - "selected_mod_view.dart"
Cohesion: 0.05
Nodes (30): latestVersion, result, showDownloadLatestVersionDialog, Asset, AssetTypeEnum, asset, type, asset (+22 more)

### Community 6 - "modsProvider"
Cohesion: 0.08
Nodes (53): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+45 more)

### Community 7 - "library.dart"
Cohesion: 0.05
Nodes (49): CleanupNotifier, startCleanup, getModsSharingAsset, _plan, _resetState, updateUrlPrefixesAllMods, checkAllModAndSaveDomains, _scan (+41 more)

### Community 8 - "backup_restore.dart"
Cohesion: 0.04
Nodes (49): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+41 more)

### Community 9 - "backup_actions.dart"
Cohesion: 0.04
Nodes (42): _askHowToImport, chosen, confirmed, container, context, _delete, deleteAllBackups, deleteBackup (+34 more)

### Community 10 - "package:path/path.dart"
Cohesion: 0.05
Nodes (29): ExistingBackup, JsonConflictChoice, showBackupContextMenu, result, showJsonConflictDialog, backup, backup, hashCode (+21 more)

### Community 11 - "HookConsumerWidget"
Cohesion: 0.08
Nodes (44): actionInProgressProvider, deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard (+36 more)

### Community 12 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 13 - "download.dart"
Cohesion: 0.05
Nodes (37): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, checkUrl, _checkUrl, _coverFrom, _coverInWorker (+29 more)

### Community 14 - "delete_assets_test.dart"
Cohesion: 0.06
Nodes (32): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+24 more)

### Community 15 - "storage.dart"
Cohesion: 0.05
Nodes (36): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteMod, deleteModInvalidUrls, _entryMigrationKey (+28 more)

### Community 16 - "mod.dart"
Cohesion: 0.06
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 17 - "backup_providers.dart"
Cohesion: 0.07
Nodes (30): backupContentsProvider, backupSortAndFilter, backupsSearchQueryProvider, BackupVersion, byPath, catalog, entries, existingBackups (+22 more)

### Community 18 - "bulk_actions.dart"
Cohesion: 0.09
Nodes (34): backupProvider, backupAllMods, _backupFilename, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+26 more)

### Community 19 - "package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart"
Cohesion: 0.08
Nodes (16): bulkActionLimited, main, main, cleanup, fixture, hidden, main, shown (+8 more)

### Community 20 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 21 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 22 - "backup_state.dart"
Cohesion: 0.06
Nodes (31): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+23 more)

### Community 23 - "log_test.dart"
Cohesion: 0.07
Nodes (19): build, createBackup, ref, _resolveSources, _runWriter, importBackupFromPath, importJson, _indexImport (+11 more)

### Community 24 - "transfer.dart"
Cohesion: 0.06
Nodes (29): attempt, cancelToken, canContinue, _continues, downloadToFile, downloadToMemory, _first, furthest (+21 more)

### Community 25 - "backup_target.dart"
Cohesion: 0.07
Nodes (29): add, BulkBackupPlan, _entries, entryOf, file, _fileIdentity, FileVersion, _folded (+21 more)

### Community 26 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 27 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 28 - "mods_page.dart"
Cohesion: 0.08
Nodes (3): BackupsColumn, build, main

### Community 29 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 30 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 31 - "library_providers.dart"
Cohesion: 0.08
Nodes (22): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+14 more)

### Community 32 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 33 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 34 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 35 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (18): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+10 more)

### Community 36 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 37 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 38 - "transfer_test.dart"
Cohesion: 0.10
Nodes (13): failureReason, dio, content, dio, download, file, main, ranges (+5 more)

### Community 39 - "logProvider"
Cohesion: 0.13
Nodes (21): Vault, DeleteAssetsNotifier, deleteBackups, _forEach, _planBackup, _refreshShared, logFailedRenames, _logLoaded (+13 more)

### Community 40 - "json_file.dart"
Cohesion: 0.09
Nodes (21): _copyMode, create, _discard, false, full, _isComplete, isDisplacedJson, longWindowsPath (+13 more)

### Community 41 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 42 - "folder_listing.dart"
Cohesion: 0.10
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 43 - "data_folder.dart"
Cohesion: 0.10
Nodes (19): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataInUse, _expectSame (+11 more)

### Community 44 - "asset_folder_worker.dart"
Cohesion: 0.10
Nodes (19): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, files (+11 more)

### Community 45 - "delete_assets.dart"
Cohesion: 0.10
Nodes (17): _both, build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _hidden (+9 more)

### Community 46 - "select_backup.dart"
Cohesion: 0.12
Nodes (18): selectedBackupPathsProvider, BackupsGridCard, build, BackupsListItem, build, backups, backupToRevealProvider, isHidden (+10 more)

### Community 47 - "backups_section_test.dart"
Cohesion: 0.10
Nodes (18): isHidden, mod, modToRevealProvider, true, backupFile, card, container, finishAction (+10 more)

### Community 48 - "workshop_test.dart"
Cohesion: 0.10
Nodes (17): adapter, container, dio, endless, fields, fileBytes, fileStatus, main (+9 more)

### Community 49 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (18): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+10 more)

### Community 50 - "asset_folder_worker_test.dart"
Cohesion: 0.10
Nodes (16): AssetFolderWorker, ExistingAssetsNotifier, ExistingAssetsListsState, _CannotBeSent, find, folder, main, port (+8 more)

### Community 51 - "download_dialogs_test.dart"
Cohesion: 0.11
Nodes (13): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results, dioProvider, cancelAllDownloads (+5 more)

### Community 52 - "hidden_entries.dart"
Cohesion: 0.10
Nodes (19): bytes, _Folder, forget, HiddenScan, _kept, kinds, names, read (+11 more)

### Community 53 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 54 - "workshop_install.dart"
Cohesion: 0.10
Nodes (17): _convertInWorker, convertWorkshopData, decodedData, _detailsUrl, _download, entries, error, InstallResult (+9 more)

### Community 55 - "log_panel.dart"
Cohesion: 0.11
Nodes (14): child, count, icon, isOn, isOpen, level, _LevelButton, onDone (+6 more)

### Community 56 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 57 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 58 - "asset_index.dart"
Cohesion: 0.11
Nodes (17): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+9 more)

### Community 59 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 60 - "existing_backups.dart"
Cohesion: 0.11
Nodes (17): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+9 more)

### Community 61 - "bulk_actions_state.dart"
Cohesion: 0.11
Nodes (14): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+6 more)

### Community 62 - "dart:typed_data"
Cohesion: 0.12
Nodes (11): header, left, main, path, readIntoSync, _SlowFile, close, closed (+3 more)

### Community 63 - "StatelessWidget"
Cohesion: 0.12
Nodes (15): HelpTooltip, _GroupHeader, _Message, _Title, _MissingFilesButton, _OpenImagesViewerButton, _ToolButton, WithLogPanel (+7 more)

### Community 64 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (13): asset, build, cancel, _cancelled, fileName, PdfThumbnail, _PlaceholderTile, renderer (+5 more)

### Community 65 - "selected_mod_actions_menu.dart"
Cohesion: 0.12
Nodes (13): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+5 more)

### Community 66 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 67 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (16): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, _Library (+8 more)

### Community 68 - "log.dart"
Cohesion: 0.12
Nodes (14): build, clear, counts, _dropped, entries, error, info, LogState (+6 more)

### Community 69 - "backup_sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (13): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName (+5 more)

### Community 70 - "app_providers.dart"
Cohesion: 0.13
Nodes (8): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue, refreshingSharedAssets

### Community 71 - "startup_update.dart"
Cohesion: 0.13
Nodes (8): _checkingManually, child, clear, manual, start, _startup, dio, main

### Community 72 - "log_panel_state.dart"
Cohesion: 0.12
Nodes (14): build, copyWith, height, isOpen, levels, LogPanelState, maxHeight, minHeight (+6 more)

### Community 73 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 74 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 75 - "bulk_backup_test.dart"
Cohesion: 0.12
Nodes (15): addBackup, addMod, addSavedObject, backups, container, load, main, names (+7 more)

### Community 76 - "backup_cache.dart"
Cohesion: 0.13
Nodes (11): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, _maxKeyBytes (+3 more)

### Community 77 - "package:tts_mod_vault/src/assets/asset_name.dart"
Cohesion: 0.14
Nodes (10): FolderNames, AssetUsers, find, _find, update, usedByOthers, _users, find (+2 more)

### Community 78 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.15
Nodes (4): initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 79 - "download_rules.dart"
Cohesion: 0.13
Nodes (14): hasByteOrderMark, host, _hostOf, _htmlTag, isExcludedDomain, isRetryableDownloadError, isWebPage, map (+6 more)

### Community 80 - "url_check_results_dialog.dart"
Cohesion: 0.13
Nodes (14): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+6 more)

### Community 81 - "download_failures_test.dart"
Cohesion: 0.14
Nodes (12): adapter, addMod, asked, container, download, fetch, files, images (+4 more)

### Community 82 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 83 - "backup_thumbnail_test.dart"
Cohesion: 0.15
Nodes (9): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover (+1 more)

### Community 84 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 85 - "pdf_thumbnail_test.dart"
Cohesion: 0.15
Nodes (10): PdfThumbnailRenderer, dispose, disposed, _Document, heights, main, _page, readPages (+2 more)

### Community 86 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 87 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 88 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 89 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 90 - "data_folder_test.dart"
Cohesion: 0.14
Nodes (12): contents, current, expectEverything, folder, lock, main, makeEarlier, old (+4 more)

### Community 91 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 92 - "data_folder_error_test.dart"
Cohesion: 0.15
Nodes (11): DataFolder, emptyError, error, _Folder, initializeStorage, main, opened, path (+3 more)

### Community 93 - "sidebar.dart"
Cohesion: 0.17
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 94 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (9): AssetFileMap, assetBundles, audio, empty, images, models, ofType, pdf (+1 more)

### Community 95 - "backups_list.dart"
Cohesion: 0.17
Nodes (6): backups, BackupsList, build, build, mods, ModsList

### Community 96 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 97 - "return"
Cohesion: 0.17
Nodes (7): path, scroll, entries, folder, levels, query, text

### Community 98 - "download_validation_result.dart"
Cohesion: 0.18
Nodes (9): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, uncheckedUrls (+1 more)

### Community 99 - "backup_writer_test.dart"
Cohesion: 0.18
Nodes (7): main, _ProgressPort, root, send, source, target, write

### Community 100 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 101 - "int get"
Cohesion: 0.18
Nodes (7): _BackupCover, _change, _changes, coverChanged, CoverImage, hashCode, operator

### Community 102 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 103 - "release_check.dart"
Cohesion: 0.18
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 104 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 105 - "cleanup.dart"
Cohesion: 0.18
Nodes (10): cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, _filesOf, filesToDelete (+2 more)

### Community 106 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 107 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 108 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 109 - "backup_sort_and_filter.dart"
Cohesion: 0.20
Nodes (8): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption

### Community 110 - "Fake"
Cohesion: 0.22
Nodes (9): BackupCache, Storage, _Storage, _Cache, _Storage, _FullDisk, _Storage, _CountingMod (+1 more)

### Community 111 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 112 - "existing_backup.dart"
Cohesion: 0.20
Nodes (9): copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath, parentFolderName (+1 more)

### Community 113 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 114 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 115 - "Map"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 116 - "log_entry_row.dart"
Cohesion: 0.20
Nodes (8): LogEntry, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod, onToggle

### Community 117 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 119 - "dart:convert"
Cohesion: 0.22
Nodes (3): main, compare, main

### Community 120 - "help_dialog.dart"
Cohesion: 0.22
Nodes (6): build, _HelpListTile, icon, onTap, showHelpDialog, title

### Community 121 - "String?"
Cohesion: 0.22
Nodes (5): UpdateChecks, type, fileExists, filePath, url

### Community 122 - "asset_extension.dart"
Cohesion: 0.22
Nodes (7): any, brand, filePath, getExtensionByType, _mediaExtension, start, videos

### Community 123 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): BackupFile, entries, name, parts, readBackupContents, size, type, _typeOf

### Community 124 - "download_state.dart"
Cohesion: 0.22
Nodes (8): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, isDownloadingMods, progress, statusMessage

### Community 125 - "url_replacement_preset.dart"
Cohesion: 0.22
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 126 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 127 - "package:tts_mod_vault/src/logging/log_entry.dart"
Cohesion: 0.25
Nodes (4): LogLevel, color, icon, LogLevelStyle

### Community 129 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.25
Nodes (6): _maxHeight, _maxWidth, _ready, render, _render, _tail

### Community 131 - "data_folder_error.dart"
Cohesion: 0.25
Nodes (6): build, DataFolderError, _describe, error, onRetry, onStartWithout

### Community 132 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 133 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 134 - "bulkActionsProvider"
Cohesion: 0.29
Nodes (8): deleteBackup, bulkActionsProvider, build, BulkActionsProgressBar, HiddenEntries, selectedModsListProvider, build, MultiSelectView

### Community 135 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 136 - "usual_data_folder.dart"
Cohesion: 0.25
Nodes (6): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder

### Community 137 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 138 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 139 - "backups_grid.dart"
Cohesion: 0.29
Nodes (5): backups, BackupsGrid, build, crossAxisCount, _Grid

### Community 140 - "mod_url_check_result.dart"
Cohesion: 0.29
Nodes (6): cancelled, invalidUrls, modName, ModUrlCheckResult, uncheckedUrls, unreachableDomains

### Community 141 - "mods_grid.dart"
Cohesion: 0.29
Nodes (5): build, crossAxisCount, _Grid, mods, ModsGrid

### Community 142 - "List"
Cohesion: 0.33
Nodes (4): fileLabel, folderName, label, subtypes

### Community 143 - "import_backup_state.dart"
Cohesion: 0.33
Nodes (5): cancelled, copyWith, failedPaths, ImportBackupState, unindexedPath

### Community 144 - "library_column.dart"
Cohesion: 0.33
Nodes (4): build, child, LibraryColumn, toolbar

### Community 145 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 146 - "changelog.dart"
Cohesion: 0.40
Nodes (3): CHANGE, getChangelog, showChangelogDialog

### Community 147 - "bundled_pdfium.dart"
Cohesion: 0.40
Nodes (3): bundledPdfiumPath, contents, setUpPdfium

### Community 148 - "grid_cover.dart"
Cohesion: 0.40
Nodes (3): build, GridCover, path

### Community 149 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 150 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 151 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **3381 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3376 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3563 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **9 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `flutter_window.h`, `win32_window.cpp`, `FlutterWindow`, `.MessageHandler`, `Size`?**
  _High betweenness centrality (0.017) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3381 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002635046113306983 - nodes in this community are weakly interconnected._
- **Why does `FlutterWindow` connect `FlutterWindow` to `flutter_window.h`, `Win32Window`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002663115845539281 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `library.dart` to `directories.dart`, `settings_dialog.dart`, `directories_state.dart`, `modsProvider`?**
  _High betweenness centrality (0.005) - this node is a cross-community bridge._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.015748031496062992 - nodes in this community are weakly interconnected._
