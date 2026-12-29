# Graph Report - TTS-Mod-Vault  (2026-12-29)

## Corpus Check
- 253 files · ~144,767 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4594 nodes · 7115 edges · 154 communities (141 shown, 13 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- dart:io
- package:material_ui/material_ui.dart
- library.dart
- modsProvider
- backup_restore.dart
- mods_grid_card.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- HookConsumerWidget
- package:tts_mod_vault/src/library/mod.dart
- library_loader.dart
- backup_actions.dart
- backup_providers.dart
- download.dart
- storage.dart
- backup_target.dart
- backups_section_test.dart
- selected_backup_view.dart
- mod.dart
- bulk_actions.dart
- asset_file_map.dart
- settings_dialog.dart
- backup_state.dart
- log_panel.dart
- transfer.dart
- settings_state.dart
- log_panel_test.dart
- cleanup.dart
- backup_writer.dart
- package:tts_mod_vault/src/settings/settings_providers.dart
- mods_page.dart
- json_file.dart
- my_application.cc
- zip_central_directory_reader.dart
- package:tts_mod_vault/src/library/library_providers.dart
- library_providers.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- win32_window.cpp
- transfer_test.dart
- log_entry.dart
- asset_index.dart
- workshop_test.dart
- startup_update.dart
- existing_backups.dart
- graphify.py
- asset_folder_worker.dart
- selected_mod_view.dart
- select_directories_widget_test.dart
- data_folder.dart
- asset_urls.dart
- sort_and_filter_state.dart
- unicode.dart
- asset_deletion.dart
- hidden_entries.dart
- directories_state.dart
- workshop_install.dart
- backup_thumbnail_test.dart
- delete_assets.dart
- folder_listing.dart
- AppDelegate
- log_entry_row.dart
- selected_mod_action_buttons.dart
- dart:typed_data
- delete_assets_test.dart
- log.dart
- created_time.dart
- app_providers.dart
- backup_filename.dart
- bulk_actions_state.dart
- log_file.dart
- bulk_failure_test.dart
- backup_sort_and_filter_state.dart
- selectedModProvider
- pdf_thumbnail.dart
- download_dialogs_test.dart
- data_folder_test.dart
- backup_cache.dart
- library_grid.dart
- asset_folder_worker_test.dart
- download_rules.dart
- url_check_results_dialog.dart
- utils.cpp
- import_backups_dialog.dart
- release_check.dart
- pdf_thumbnail_test.dart
- backup_lookup.dart
- library_urls.dart
- log_panel_state.dart
- confirmation.dart
- data_folder_error_test.dart
- download_by_id_result.dart
- Win32Window
- library_identity_test.dart
- existing_backup.dart
- pdf_thumbnail_renderer.dart
- String?
- asset_lists.dart
- delete_assets_state.dart
- desktop_picker_test.dart
- asset_index_state.dart
- List
- bulk_results_test.dart
- bulk_url_check_results_dialog.dart
- dart:convert
- custom_tooltip.dart
- Fake
- int get
- .MessageHandler
- sidebar.dart
- asset_name.dart
- mod_update_result.dart
- desktop_picker.dart
- backup_sort_and_filter.dart
- FlutterWindow
- String get
- existing_backups_state.dart
- Map
- editable_list.dart
- .MessageHandler
- asset_extension.dart
- backup_contents.dart
- bulk_update_results_dialog.dart
- download_state.dart
- url_replacement_preset.dart
- files.dart
- app.dart
- shared_asset_helpers.dart
- download_dialogs.dart
- AppLocalizations
- usual_data_folder.dart
- grid_card_style.dart
- cleanup_state.dart
- mod_url_check_result.dart
- mods_view.dart
- zip_asset_counter.dart
- return
- formatting.dart
- links.dart
- domain_reachability_result.dart
- section_header.dart
- asset_extension_test.dart
- Size
- theme.dart
- clickable_popup_menu_item.dart
- snack_bar.dart
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh
- _SlowFile
- SendPort

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 59 edges
2. `actionInProgressProvider` - 45 edges
3. `logProvider` - 42 edges
4. `settingsProvider` - 41 edges
5. `directoriesProvider` - 40 edges
6. `selectedModTypeProvider` - 36 edges
7. `Win32Window` - 26 edges
8. `libraryUrlsProvider` - 23 edges
9. `ModsStateNotifier` - 22 edges
10. `downloadProvider` - 21 edges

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

## Communities (154 total, 13 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (763): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+755 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (756): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+748 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (130): add, allAssets, assetKeys, AssetRenamer, assets, _assetUrlRegex, _asShown, before (+122 more)

### Community 3 - "dart:io"
Cohesion: 0.03
Nodes (69): failureReason, main, open, putAll, root, add, addMod, backups (+61 more)

### Community 4 - "package:material_ui/material_ui.dart"
Cohesion: 0.06
Nodes (30): CHANGE, getChangelog, showChangelogDialog, initialModsDirExists, initialSavesDirExists, Asset, AssetTypeEnum, build (+22 more)

### Community 5 - "library.dart"
Cohesion: 0.04
Nodes (65): CleanupNotifier, startCleanup, DeleteAssetsNotifier, getModsSharingAsset, _listAgain, _logDeleted, _plan, scanModAssets (+57 more)

### Community 6 - "modsProvider"
Cohesion: 0.07
Nodes (58): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+50 more)

### Community 7 - "backup_restore.dart"
Cohesion: 0.04
Nodes (55): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, backupName, checked, cover (+47 more)

### Community 8 - "mods_grid_card.dart"
Cohesion: 0.04
Nodes (26): ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backups, BackupsGrid, build, backup (+18 more)

### Community 9 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.05
Nodes (32): main, _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref (+24 more)

### Community 10 - "HookConsumerWidget"
Cohesion: 0.07
Nodes (48): actionInProgressProvider, PdfThumbnail, backupSortAndFilterProvider, selectedBackupPathsProvider, BackupFilterButton, build, BackupSortButton, build (+40 more)

### Community 11 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.06
Nodes (29): bulkActionLimited, addBackup, backups, fixture, image, main, names, cleanup (+21 more)

### Community 12 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 13 - "backup_actions.dart"
Cohesion: 0.05
Nodes (37): _askHowToImport, choiceFor, chosen, confirmed, container, context, _delete, deleteAllBackups (+29 more)

### Community 14 - "backup_providers.dart"
Cohesion: 0.06
Nodes (31): backupContentsProvider, backupSortAndFilter, backupsSearchQueryProvider, BackupVersion, byPath, catalog, entries, existingBackups (+23 more)

### Community 15 - "download.dart"
Cohesion: 0.05
Nodes (36): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, checkUrl, _checkUrl, _coverFrom, _coverInWorker (+28 more)

### Community 16 - "storage.dart"
Cohesion: 0.05
Nodes (36): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteMod, deleteModInvalidUrls, _entryMigrationKey (+28 more)

### Community 17 - "backup_target.dart"
Cohesion: 0.06
Nodes (36): add, any, BulkBackupPlan, _byJson, _entries, entryOf, file, _fileIdentity (+28 more)

### Community 18 - "backups_section_test.dart"
Cohesion: 0.07
Nodes (21): backups, backupToRevealProvider, isHidden, path, selection, true, backupFile, card (+13 more)

### Community 19 - "selected_backup_view.dart"
Cohesion: 0.06
Nodes (31): HelpTooltip, backup, backups, file, _FileFilters, _FileRow, files, _GroupHeader (+23 more)

### Community 20 - "mod.dart"
Cohesion: 0.06
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 21 - "bulk_actions.dart"
Cohesion: 0.07
Nodes (34): backupProvider, backupAllMods, _backupFilename, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+26 more)

### Community 22 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 23 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+20 more)

### Community 24 - "backup_state.dart"
Cohesion: 0.06
Nodes (31): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+23 more)

### Community 25 - "log_panel.dart"
Cohesion: 0.08
Nodes (25): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+17 more)

### Community 26 - "transfer.dart"
Cohesion: 0.06
Nodes (29): attempt, cancelToken, canContinue, _continues, downloadToFile, downloadToMemory, _first, furthest (+21 more)

### Community 27 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 28 - "log_panel_test.dart"
Cohesion: 0.07
Nodes (23): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+15 more)

### Community 29 - "cleanup.dart"
Cohesion: 0.08
Nodes (20): FolderNames, cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, _filesOf (+12 more)

### Community 30 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 31 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.08
Nodes (14): createBackup, ref, _resolveSources, _runWriter, filesToReplace, importBackupFromPath, importJson, _indexImport (+6 more)

### Community 32 - "mods_page.dart"
Cohesion: 0.08
Nodes (6): BackupsColumn, build, shown, _asset, main, _mod

### Community 33 - "json_file.dart"
Cohesion: 0.07
Nodes (25): _copyCreated, copyFile, _copyMode, create, created, _discard, false, full (+17 more)

### Community 34 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 35 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 36 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.08
Nodes (19): build, container, _Library, main, _mod, mods, name, read (+11 more)

### Community 37 - "library_providers.dart"
Cohesion: 0.08
Nodes (22): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+14 more)

### Community 38 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 39 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 40 - "win32_window.cpp"
Cohesion: 0.11
Nodes (8): Win32Window::Destroy(), Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 41 - "transfer_test.dart"
Cohesion: 0.09
Nodes (14): dio, dio, main, content, dio, download, file, main (+6 more)

### Community 42 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 43 - "asset_index.dart"
Cohesion: 0.09
Nodes (23): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+15 more)

### Community 44 - "workshop_test.dart"
Cohesion: 0.09
Nodes (18): FixtureAdapter, adapter, container, dio, endless, fields, fileBytes, fileStatus (+10 more)

### Community 45 - "startup_update.dart"
Cohesion: 0.09
Nodes (15): build, _HelpListTile, icon, onTap, showHelpDialog, title, _checkingManually, child (+7 more)

### Community 46 - "existing_backups.dart"
Cohesion: 0.09
Nodes (22): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+14 more)

### Community 47 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 48 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (20): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, failure (+12 more)

### Community 49 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+7 more)

### Community 50 - "select_directories_widget_test.dart"
Cohesion: 0.10
Nodes (18): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+10 more)

### Community 51 - "data_folder.dart"
Cohesion: 0.10
Nodes (19): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataInUse, _expectSame (+11 more)

### Community 52 - "asset_urls.dart"
Cohesion: 0.10
Nodes (20): addRole, EntryUrls, isAssetOfType, isNext, keys, name, of, only (+12 more)

### Community 53 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (18): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+10 more)

### Community 54 - "unicode.dart"
Cohesion: 0.10
Nodes (14): _append, composed, _create, formC, _length, _library, location, _normalize (+6 more)

### Community 55 - "asset_deletion.dart"
Cohesion: 0.10
Nodes (14): build, Vault, counts, deleted, deletePlannedAssets, details, exclusive, files (+6 more)

### Community 56 - "hidden_entries.dart"
Cohesion: 0.10
Nodes (18): bytes, _Folder, forget, _kept, kinds, names, read, ReadEntry (+10 more)

### Community 57 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 58 - "workshop_install.dart"
Cohesion: 0.10
Nodes (17): _convertInWorker, convertWorkshopData, decodedData, _detailsUrl, _download, entries, error, InstallResult (+9 more)

### Community 59 - "backup_thumbnail_test.dart"
Cohesion: 0.11
Nodes (12): build, GridCover, path, bytes, decodedSize, image, main, picture (+4 more)

### Community 60 - "delete_assets.dart"
Cohesion: 0.11
Nodes (16): _addAll, _both, build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic (+8 more)

### Community 61 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 62 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 63 - "log_entry_row.dart"
Cohesion: 0.11
Nodes (12): LogEntry, LogLevel, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod (+4 more)

### Community 64 - "selected_mod_action_buttons.dart"
Cohesion: 0.12
Nodes (5): Mod, selectedMod, build, mods, main

### Community 65 - "dart:typed_data"
Cohesion: 0.12
Nodes (11): compare, main, header, left, main, path, readIntoSync, close (+3 more)

### Community 66 - "delete_assets_test.dart"
Cohesion: 0.11
Nodes (16): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+8 more)

### Community 67 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 68 - "created_time.dart"
Cohesion: 0.12
Nodes (11): _ask, _createdAt, createdSeconds, currentFolder, name, null, path, result (+3 more)

### Community 69 - "app_providers.dart"
Cohesion: 0.12
Nodes (9): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, isChangingEntry, modsAsyncValue (+1 more)

### Community 70 - "backup_filename.dart"
Cohesion: 0.12
Nodes (16): also, _code, _escapable, forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, getEarlierBackupFilenames, _html (+8 more)

### Community 71 - "bulk_actions_state.dart"
Cohesion: 0.12
Nodes (13): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, deleteAllAssets (+5 more)

### Community 72 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 73 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (16): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, _Library (+8 more)

### Community 74 - "backup_sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (13): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName (+5 more)

### Community 75 - "selectedModProvider"
Cohesion: 0.15
Nodes (16): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+8 more)

### Community 76 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (12): asset, build, cancel, _cancelled, fileName, _PlaceholderTile, renderer, result (+4 more)

### Community 77 - "download_dialogs_test.dart"
Cohesion: 0.13
Nodes (9): dioProvider, cancelAllDownloads, cancels, check, checkAllModAndSaveDomains, _Downloads, main, show (+1 more)

### Community 78 - "data_folder_test.dart"
Cohesion: 0.12
Nodes (14): DataFolder, _Folder, contents, current, expectEverything, folder, lock, main (+6 more)

### Community 79 - "backup_cache.dart"
Cohesion: 0.13
Nodes (12): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, _maxKeyBytes (+4 more)

### Community 80 - "library_grid.dart"
Cohesion: 0.13
Nodes (11): build, DataFolderError, _describe, error, onRetry, onStartWithout, build, items (+3 more)

### Community 81 - "asset_folder_worker_test.dart"
Cohesion: 0.13
Nodes (11): AssetFolderWorker, Extension on AssetFolderWorker, find, folder, main, port, _resolve, root (+3 more)

### Community 82 - "download_rules.dart"
Cohesion: 0.13
Nodes (14): hasByteOrderMark, host, _hostOf, _htmlTag, isExcludedDomain, isRetryableDownloadError, isWebPage, map (+6 more)

### Community 83 - "url_check_results_dialog.dart"
Cohesion: 0.13
Nodes (14): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+6 more)

### Community 84 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 85 - "import_backups_dialog.dart"
Cohesion: 0.14
Nodes (11): ask, build, hasOthers, ImportBackupsDialog, importedCount, ImportOptions, label, NewerFiles (+3 more)

### Community 86 - "release_check.dart"
Cohesion: 0.14
Nodes (11): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, release, _releaseVersion, response (+3 more)

### Community 87 - "pdf_thumbnail_test.dart"
Cohesion: 0.15
Nodes (10): PdfThumbnailRenderer, dispose, disposed, _Document, heights, main, _page, readPages (+2 more)

### Community 88 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 89 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 90 - "log_panel_state.dart"
Cohesion: 0.14
Nodes (12): copyWith, height, isOpen, levels, maxHeight, minHeight, query, _save (+4 more)

### Community 91 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 92 - "data_folder_error_test.dart"
Cohesion: 0.15
Nodes (9): emptyError, error, initializeStorage, main, opened, path, prepare, startEmpty (+1 more)

### Community 93 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 94 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 95 - "library_identity_test.dart"
Cohesion: 0.14
Nodes (13): byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults, loadExistingAssetsLists (+5 more)

### Community 96 - "existing_backup.dart"
Cohesion: 0.15
Nodes (11): copyWith, filename, filepath, fileSize, fileSizeMB, fitsSeveral, isImported, lastModifiedTimestamp (+3 more)

### Community 97 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.15
Nodes (9): bundledPdfiumPath, contents, setUpPdfium, _maxHeight, _maxWidth, _ready, render, _render (+1 more)

### Community 98 - "String?"
Cohesion: 0.15
Nodes (10): UpdateChecks, type, fileExists, filePath, url, cancelled, copyWith, failedPaths (+2 more)

### Community 99 - "asset_lists.dart"
Cohesion: 0.15
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 100 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 101 - "desktop_picker_test.dart"
Cohesion: 0.17
Nodes (8): _BrokenPicker, _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 102 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (9): AssetFileMap, assetBundles, audio, empty, images, models, ofType, pdf (+1 more)

### Community 103 - "List"
Cohesion: 0.17
Nodes (8): fileLabel, folderName, label, subtypes, build, child, LibraryColumn, toolbar

### Community 104 - "bulk_results_test.dart"
Cohesion: 0.18
Nodes (6): BulkResult, navigator, presentUpdates, presentUrlChecks, result, main

### Community 105 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 106 - "dart:convert"
Cohesion: 0.18
Nodes (4): main, backup, main, write

### Community 107 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 108 - "Fake"
Cohesion: 0.20
Nodes (10): BackupCache, Storage, _Storage, _Cache, _Directory, _Storage, _FullDisk, _Storage (+2 more)

### Community 109 - "int get"
Cohesion: 0.18
Nodes (7): _BackupCover, _change, _changes, coverChanged, CoverImage, hashCode, operator

### Community 111 - "sidebar.dart"
Cohesion: 0.18
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 112 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 113 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 114 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 115 - "backup_sort_and_filter.dart"
Cohesion: 0.20
Nodes (8): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption

### Community 116 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 118 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 119 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 120 - "Map"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 121 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 123 - "asset_extension.dart"
Cohesion: 0.22
Nodes (7): any, brand, filePath, getExtensionByType, _mediaExtension, start, videos

### Community 124 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): assetTypeInBackup, BackupFile, entries, name, parts, readBackupContents, size, type

### Community 125 - "bulk_update_results_dialog.dart"
Cohesion: 0.22
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 126 - "download_state.dart"
Cohesion: 0.22
Nodes (8): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, isDownloadingMods, progress, statusMessage

### Community 127 - "url_replacement_preset.dart"
Cohesion: 0.22
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 128 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 130 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 131 - "download_dialogs.dart"
Cohesion: 0.25
Nodes (6): build, confirmBackupAfterCancellation, confirmed, _DomainReachabilityResultsDialog, results, showDomainReachabilityResultsDialog

### Community 132 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 133 - "usual_data_folder.dart"
Cohesion: 0.25
Nodes (6): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder

### Community 134 - "grid_card_style.dart"
Cohesion: 0.29
Nodes (5): build, gridCardDecoration, GridCardTitle, maxLines, title

### Community 135 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 136 - "mod_url_check_result.dart"
Cohesion: 0.29
Nodes (6): cancelled, invalidUrls, modName, ModUrlCheckResult, uncheckedUrls, unreachableDomains

### Community 137 - "mods_view.dart"
Cohesion: 0.33
Nodes (4): _BulkActionsDropDownButton, filteredModsProvider, build, ModsView

### Community 138 - "zip_asset_counter.dart"
Cohesion: 0.33
Nodes (3): countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 139 - "return"
Cohesion: 0.33
Nodes (4): isHidden, mod, modToRevealProvider, true

### Community 140 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 141 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 142 - "domain_reachability_result.dart"
Cohesion: 0.50
Nodes (3): domain, DomainReachabilityResult, isReachable

### Community 143 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 145 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **3478 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3473 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3661 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **13 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `win32_window.cpp`, `Size`, `FlutterWindow`, `flutter_window.h`, `.MessageHandler`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3478 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0026109660574412533 - nodes in this community are weakly interconnected._
- **Why does `build` connect `modsProvider` to `selected_mod_view.dart`, `HookConsumerWidget`, `selectedModProvider`?**
  _High betweenness centrality (0.006) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002638522427440633 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `modsProvider` to `package:tts_mod_vault/src/assets/asset_type.dart`, `settings_dialog.dart`, `library.dart`, `directories_state.dart`?**
  _High betweenness centrality (0.004) - this node is a cross-community bridge._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.015267175572519083 - nodes in this community are weakly interconnected._
