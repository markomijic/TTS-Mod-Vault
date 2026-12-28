# Graph Report - TTS-Mod-Vault  (2026-12-28)

## Corpus Check
- 253 files · ~145,731 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4631 nodes · 7167 edges · 153 communities (146 shown, 7 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- library.dart
- package:tts_mod_vault/src/localization/app_text.dart
- package:hooks_riverpod/hooks_riverpod.dart
- backup_restore.dart
- package:tts_mod_vault/src/library/mod.dart
- transfer.dart
- existing_backups.dart
- HookConsumerWidget
- package:tts_mod_vault/src/assets/asset_type.dart
- select_directories_widget_test.dart
- modsProvider
- package:path/path.dart
- library_loader.dart
- backup_providers.dart
- backup_actions.dart
- download.dart
- storage.dart
- mod.dart
- library_identity_test.dart
- asset_file_map.dart
- package:flutter_test/flutter_test.dart
- delete_assets.dart
- backup_state.dart
- backup_target.dart
- data_folder_error_test.dart
- settings_dialog.dart
- restore_test.dart
- mods_grid_card.dart
- settings_state.dart
- startup_update.dart
- backup_writer.dart
- json_file.dart
- my_application.cc
- selectedModTypeProvider
- url_changes_test.dart
- log_panel.dart
- library_providers.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- win32_window.cpp
- log_entry.dart
- asset_index.dart
- directoriesProvider
- backup_catalog_test.dart
- mods_page.dart
- graphify.py
- package:material_ui/material_ui.dart
- asset_folder_worker.dart
- selected_mod_view.dart
- transfer_test.dart
- dart:io
- data_folder.dart
- asset_urls.dart
- hidden_entries.dart
- workshop_test.dart
- sort_and_filter_state.dart
- unicode.dart
- directories_state.dart
- workshop_install.dart
- folder_listing.dart
- StatelessWidget
- AppDelegate
- download_validation_dialog.dart
- log_entry_row.dart
- bulk_actions_state.dart
- log.dart
- created_time.dart
- app_providers.dart
- sidebar.dart
- backup_filename.dart
- return
- log_file.dart
- bulk_failure_test.dart
- download_failures_test.dart
- backup_sort_and_filter_state.dart
- pdf_thumbnail.dart
- download_dialogs_test.dart
- log_providers.dart
- bulk_backup_test.dart
- backup_cache.dart
- asset_folder_worker_test.dart
- url_check_results_dialog.dart
- utils.cpp
- backup_thumbnail_test.dart
- release_check.dart
- asset_deletion.dart
- library_urls.dart
- log_panel_state.dart
- directories.dart
- confirmation.dart
- download_by_id_result.dart
- Win32Window
- ConsumerWidget
- String?
- asset_lists.dart
- delete_assets_state.dart
- List
- existing_backup.dart
- bulk_url_check_results_dialog.dart
- selected_mod_actions_menu.dart
- library_fixture.dart
- pdf_thumbnail_test.dart
- download_validation_result.dart
- int get
- pdf_thumbnail_renderer.dart
- .MessageHandler
- asset_name.dart
- cleanup.dart
- mod_update_result.dart
- bulk_results.dart
- settings.dart
- log_test.dart
- backup_sort_and_filter.dart
- FlutterWindow
- import_backups_dialog.dart
- asset_index_state.dart
- String get
- existing_backups_state.dart
- bulk_update_results_dialog.dart
- Map
- editable_list.dart
- single_backup_dialog_test.dart
- .MessageHandler
- asset_extension.dart
- backup_contents.dart
- backup_cache_test.dart
- download_state.dart
- url_replacement_preset.dart
- files.dart
- dart:isolate
- shared_asset_helpers.dart
- AppLocalizations
- usual_data_folder.dart
- package:tts_mod_vault/src/assets/asset_urls.dart
- cleanup_state.dart
- mod_url_check_result.dart
- zip_asset_counter.dart
- formatting.dart
- bundled_pdfium.dart
- grid_cover.dart
- message_progress_indicator.dart
- HookWidget
- links.dart
- asset_extension_test.dart
- Size
- BulkBackupPlan
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 60 edges
2. `actionInProgressProvider` - 45 edges
3. `logProvider` - 42 edges
4. `settingsProvider` - 42 edges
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

## Communities (153 total, 7 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (771): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+763 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (764): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+756 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (130): add, allAssets, assetKeys, AssetRenamer, assets, _assetUrlRegex, _asShown, before (+122 more)

### Community 3 - "library.dart"
Cohesion: 0.04
Nodes (77): existingAssetListsProvider, CleanupNotifier, startCleanup, DeleteAssetsNotifier, getModsSharingAsset, _listAgain, _logDeleted, _plan (+69 more)

### Community 4 - "package:tts_mod_vault/src/localization/app_text.dart"
Cohesion: 0.05
Nodes (33): build, ExistingBackup, JsonConflictChoice, showBackupContextMenu, result, showJsonConflictDialog, backups, BackupsGrid (+25 more)

### Community 5 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.08
Nodes (9): createBackup, ref, _resolveSources, _runWriter, bulkActionLimited, selectedMod, main, main (+1 more)

### Community 6 - "backup_restore.dart"
Cohesion: 0.04
Nodes (55): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, backupName, checked, cover (+47 more)

### Community 7 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.05
Nodes (35): App, build, isHidden, mod, modToRevealProvider, true, build, mods (+27 more)

### Community 8 - "transfer.dart"
Cohesion: 0.04
Nodes (41): attempt, cancelToken, canContinue, _continues, downloadToFile, downloadToMemory, _first, furthest (+33 more)

### Community 9 - "existing_backups.dart"
Cohesion: 0.04
Nodes (46): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+38 more)

### Community 10 - "HookConsumerWidget"
Cohesion: 0.09
Nodes (46): actionInProgressProvider, build, Sidebar, build, StartupUpdatePrompt, updateChecksProvider, cleanupProvider, selectedUrlProvider (+38 more)

### Community 11 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.06
Nodes (28): Asset, AssetTypeEnum, asset, type, asset, asset, assetType, mod (+20 more)

### Community 12 - "select_directories_widget_test.dart"
Cohesion: 0.05
Nodes (36): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+28 more)

### Community 13 - "modsProvider"
Cohesion: 0.08
Nodes (42): deleteAssetsProvider, showAssetContextMenu, backupProvider, build, backupAllMods, _backupFilename, BulkActionsNotifier, _cancelAllBackups (+34 more)

### Community 14 - "package:path/path.dart"
Cohesion: 0.08
Nodes (20): initialModsDirExists, initialSavesDirExists, BackupLocationChoice, confirmed, _confirmReplacing, mod, PostBackupDeletionEnum, initialBehavior (+12 more)

### Community 15 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 16 - "backup_providers.dart"
Cohesion: 0.06
Nodes (33): backupSortAndFilter, backupSortAndFilterProvider, backupsSearchQueryProvider, BackupVersion, byPath, catalog, entries, existingBackups (+25 more)

### Community 17 - "backup_actions.dart"
Cohesion: 0.05
Nodes (37): _askHowToImport, choiceFor, chosen, confirmed, container, context, _delete, deleteAllBackups (+29 more)

### Community 18 - "download.dart"
Cohesion: 0.05
Nodes (37): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, checkUrl, _checkUrl, _coverFrom, _coverInWorker (+29 more)

### Community 19 - "storage.dart"
Cohesion: 0.05
Nodes (36): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteMod, deleteModInvalidUrls, _entryMigrationKey (+28 more)

### Community 20 - "mod.dart"
Cohesion: 0.06
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 21 - "library_identity_test.dart"
Cohesion: 0.06
Nodes (28): byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults, loadExistingAssetsLists (+20 more)

### Community 22 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, AssetFileMap, _bytes, _candidate, containsKey, _current, empty (+24 more)

### Community 23 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.07
Nodes (18): main, backup, main, write, compare, main, main, read (+10 more)

### Community 24 - "delete_assets.dart"
Cohesion: 0.06
Nodes (23): build, Vault, _addAll, _both, build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset (+15 more)

### Community 25 - "backup_state.dart"
Cohesion: 0.06
Nodes (32): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+24 more)

### Community 26 - "backup_target.dart"
Cohesion: 0.06
Nodes (33): add, any, _byJson, _entries, entryOf, file, _fileIdentity, files (+25 more)

### Community 27 - "data_folder_error_test.dart"
Cohesion: 0.06
Nodes (27): DataFolder, Storage, emptyError, error, _Folder, initializeStorage, main, opened (+19 more)

### Community 28 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+20 more)

### Community 29 - "restore_test.dart"
Cohesion: 0.07
Nodes (22): _Directory, main, root, send, source, target, write, archive (+14 more)

### Community 30 - "mods_grid_card.dart"
Cohesion: 0.08
Nodes (13): backups, backupToRevealProvider, isHidden, path, selection, true, badgeBlur, mod (+5 more)

### Community 31 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 32 - "startup_update.dart"
Cohesion: 0.08
Nodes (19): build, _HelpListTile, icon, onTap, showHelpDialog, title, _checkingManually, child (+11 more)

### Community 33 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 34 - "json_file.dart"
Cohesion: 0.07
Nodes (25): _copyCreated, copyFile, _copyMode, create, created, _discard, false, full (+17 more)

### Community 35 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 36 - "selectedModTypeProvider"
Cohesion: 0.11
Nodes (25): BackupNotifier, existingBackupsProvider, deleteBackup, bulkActionsProvider, _cancelUpdateUrls, build, BulkActionsProgressBar, HiddenEntries (+17 more)

### Community 37 - "url_changes_test.dart"
Cohesion: 0.08
Nodes (20): addBackup, backups, fixture, image, main, names, cleanup, fixture (+12 more)

### Community 38 - "log_panel.dart"
Cohesion: 0.08
Nodes (16): LogLevel, child, count, icon, isOn, isOpen, level, onDone (+8 more)

### Community 39 - "library_providers.dart"
Cohesion: 0.08
Nodes (22): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+14 more)

### Community 40 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 41 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 42 - "win32_window.cpp"
Cohesion: 0.11
Nodes (8): Win32Window::Destroy(), Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 43 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 44 - "asset_index.dart"
Cohesion: 0.09
Nodes (23): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+15 more)

### Community 45 - "directoriesProvider"
Cohesion: 0.12
Nodes (22): build, SelectDirectoriesWidget, build, SplashPage, backupCacheProvider, sharedBackups, loadExistingBackups, build (+14 more)

### Community 46 - "backup_catalog_test.dart"
Cohesion: 0.09
Nodes (14): main, add, addMod, backups, catalog, container, _linkFolder, main (+6 more)

### Community 47 - "mods_page.dart"
Cohesion: 0.10
Nodes (3): build, _asset, _mod

### Community 48 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 49 - "package:material_ui/material_ui.dart"
Cohesion: 0.09
Nodes (12): CHANGE, getChangelog, showChangelogDialog, darkTheme, build, items, LibraryGrid, onScroll (+4 more)

### Community 50 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (20): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, failure (+12 more)

### Community 51 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+7 more)

### Community 52 - "transfer_test.dart"
Cohesion: 0.10
Nodes (13): dio, main, content, dio, download, file, main, ranges (+5 more)

### Community 53 - "dart:io"
Cohesion: 0.10
Nodes (16): hasByteOrderMark, host, _hostOf, _htmlTag, isExcludedDomain, isRetryableDownloadError, isWebPage, map (+8 more)

### Community 54 - "data_folder.dart"
Cohesion: 0.10
Nodes (19): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataInUse, _expectSame (+11 more)

### Community 55 - "asset_urls.dart"
Cohesion: 0.10
Nodes (20): addRole, EntryUrls, isAssetOfType, isNext, keys, name, of, only (+12 more)

### Community 56 - "hidden_entries.dart"
Cohesion: 0.10
Nodes (19): bytes, _Folder, forget, HiddenScan, _kept, kinds, names, read (+11 more)

### Community 57 - "workshop_test.dart"
Cohesion: 0.10
Nodes (17): adapter, container, dio, endless, fields, fileBytes, fileStatus, main (+9 more)

### Community 58 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (18): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+10 more)

### Community 59 - "unicode.dart"
Cohesion: 0.10
Nodes (14): _append, composed, _create, formC, _length, _library, location, _normalize (+6 more)

### Community 60 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 61 - "workshop_install.dart"
Cohesion: 0.10
Nodes (17): _convertInWorker, convertWorkshopData, decodedData, _detailsUrl, _download, entries, error, InstallResult (+9 more)

### Community 62 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 63 - "StatelessWidget"
Cohesion: 0.11
Nodes (17): HelpTooltip, _FileRow, _Message, _Title, _MissingFilesButton, _OpenImagesViewerButton, _LevelButton, _ResizeHandle (+9 more)

### Community 64 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 65 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 66 - "log_entry_row.dart"
Cohesion: 0.11
Nodes (14): build, DataFolderError, _describe, error, onRetry, onStartWithout, LogEntry, build (+6 more)

### Community 67 - "bulk_actions_state.dart"
Cohesion: 0.11
Nodes (14): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+6 more)

### Community 68 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 69 - "created_time.dart"
Cohesion: 0.12
Nodes (11): _ask, _createdAt, createdSeconds, currentFolder, name, null, path, result (+3 more)

### Community 70 - "app_providers.dart"
Cohesion: 0.12
Nodes (9): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, isChangingEntry, modsAsyncValue (+1 more)

### Community 71 - "sidebar.dart"
Cohesion: 0.12
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 72 - "backup_filename.dart"
Cohesion: 0.12
Nodes (16): also, _code, _escapable, forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, getEarlierBackupFilenames, _html (+8 more)

### Community 73 - "return"
Cohesion: 0.12
Nodes (14): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+6 more)

### Community 74 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 75 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (16): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, _Library (+8 more)

### Community 76 - "download_failures_test.dart"
Cohesion: 0.12
Nodes (13): adapter, addMod, asked, container, download, fetch, files, images (+5 more)

### Community 77 - "backup_sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (13): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName (+5 more)

### Community 78 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (12): asset, build, cancel, _cancelled, fileName, _PlaceholderTile, renderer, result (+4 more)

### Community 79 - "download_dialogs_test.dart"
Cohesion: 0.13
Nodes (9): dioProvider, cancelAllDownloads, cancels, check, checkAllModAndSaveDomains, _Downloads, main, show (+1 more)

### Community 80 - "log_providers.dart"
Cohesion: 0.17
Nodes (13): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+5 more)

### Community 81 - "bulk_backup_test.dart"
Cohesion: 0.12
Nodes (15): addBackup, addMod, addSavedObject, backups, container, load, main, names (+7 more)

### Community 82 - "backup_cache.dart"
Cohesion: 0.13
Nodes (12): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, _maxKeyBytes (+4 more)

### Community 83 - "asset_folder_worker_test.dart"
Cohesion: 0.13
Nodes (11): AssetFolderWorker, Extension on AssetFolderWorker, find, folder, main, port, _resolve, root (+3 more)

### Community 84 - "url_check_results_dialog.dart"
Cohesion: 0.13
Nodes (14): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+6 more)

### Community 85 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 86 - "backup_thumbnail_test.dart"
Cohesion: 0.15
Nodes (9): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover (+1 more)

### Community 87 - "release_check.dart"
Cohesion: 0.14
Nodes (11): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, release, _releaseVersion, response (+3 more)

### Community 88 - "asset_deletion.dart"
Cohesion: 0.14
Nodes (12): counts, deleted, deletePlannedAssets, details, exclusive, files, hashes, _isSameContent (+4 more)

### Community 89 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 90 - "log_panel_state.dart"
Cohesion: 0.14
Nodes (12): copyWith, height, isOpen, levels, maxHeight, minHeight, query, _save (+4 more)

### Community 91 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 92 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 93 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 94 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 95 - "ConsumerWidget"
Cohesion: 0.15
Nodes (12): backupContentsProvider, selectedBackupsProvider, BackupsColumn, _BackupDetails, build, SelectedBackupView, _SeveralBackups, _Summary (+4 more)

### Community 96 - "String?"
Cohesion: 0.15
Nodes (10): UpdateChecks, type, fileExists, filePath, url, cancelled, copyWith, failedPaths (+2 more)

### Community 97 - "asset_lists.dart"
Cohesion: 0.15
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 98 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 99 - "List"
Cohesion: 0.17
Nodes (8): fileLabel, folderName, label, subtypes, build, child, LibraryColumn, toolbar

### Community 100 - "existing_backup.dart"
Cohesion: 0.17
Nodes (11): copyWith, filename, filepath, fileSize, fileSizeMB, fitsSeveral, isImported, lastModifiedTimestamp (+3 more)

### Community 101 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 102 - "selected_mod_actions_menu.dart"
Cohesion: 0.17
Nodes (10): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+2 more)

### Community 103 - "library_fixture.dart"
Cohesion: 0.17
Nodes (10): addImage, container, create, entry, file, image, library, load (+2 more)

### Community 104 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 105 - "download_validation_result.dart"
Cohesion: 0.18
Nodes (9): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, uncheckedUrls (+1 more)

### Community 106 - "int get"
Cohesion: 0.18
Nodes (7): _BackupCover, _change, _changes, coverChanged, CoverImage, hashCode, operator

### Community 107 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.18
Nodes (8): _maxHeight, _maxWidth, PdfThumbnailRenderer, _ready, render, _render, _tail, _RecordingRenderer

### Community 109 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 110 - "cleanup.dart"
Cohesion: 0.18
Nodes (10): cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, _filesOf, filesToDelete (+2 more)

### Community 111 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 112 - "bulk_results.dart"
Cohesion: 0.18
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 113 - "settings.dart"
Cohesion: 0.20
Nodes (3): ref, resetToDefaultSettings, saveSettings

### Community 114 - "log_test.dart"
Cohesion: 0.18
Nodes (10): backups, container, entries, image, library, lines, log, main (+2 more)

### Community 115 - "backup_sort_and_filter.dart"
Cohesion: 0.20
Nodes (8): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption

### Community 116 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 118 - "import_backups_dialog.dart"
Cohesion: 0.20
Nodes (8): ask, build, hasOthers, importedCount, ImportOptions, label, NewerFiles, title

### Community 119 - "asset_index_state.dart"
Cohesion: 0.20
Nodes (8): assetBundles, audio, empty, images, models, ofType, pdf, withType

### Community 120 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 121 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 122 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 123 - "Map"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 124 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 125 - "single_backup_dialog_test.dart"
Cohesion: 0.20
Nodes (7): addArchive, backUp, main, mod, question, root, target

### Community 127 - "asset_extension.dart"
Cohesion: 0.22
Nodes (7): any, brand, filePath, getExtensionByType, _mediaExtension, start, videos

### Community 128 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): assetTypeInBackup, BackupFile, entries, name, parts, readBackupContents, size, type

### Community 129 - "backup_cache_test.dart"
Cohesion: 0.22
Nodes (7): BackupCache, _Cache, _FullDisk, main, open, putAll, root

### Community 130 - "download_state.dart"
Cohesion: 0.22
Nodes (8): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, isDownloadingMods, progress, statusMessage

### Community 131 - "url_replacement_preset.dart"
Cohesion: 0.22
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 132 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 133 - "dart:isolate"
Cohesion: 0.25
Nodes (6): AssetUsers, find, _find, update, usedByOthers, _users

### Community 134 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 135 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 136 - "usual_data_folder.dart"
Cohesion: 0.25
Nodes (6): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder

### Community 137 - "package:tts_mod_vault/src/assets/asset_urls.dart"
Cohesion: 0.29
Nodes (4): FolderNames, find, main, mapOf

### Community 138 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 139 - "mod_url_check_result.dart"
Cohesion: 0.29
Nodes (6): cancelled, invalidUrls, modName, ModUrlCheckResult, uncheckedUrls, unreachableDomains

### Community 140 - "zip_asset_counter.dart"
Cohesion: 0.33
Nodes (3): countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 141 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 142 - "bundled_pdfium.dart"
Cohesion: 0.40
Nodes (3): bundledPdfiumPath, contents, setUpPdfium

### Community 143 - "grid_cover.dart"
Cohesion: 0.40
Nodes (3): build, GridCover, path

### Community 144 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 145 - "HookWidget"
Cohesion: 0.50
Nodes (3): ImportBackupsDialog, ModsGrid, _PresetEditorDialog

### Community 146 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 148 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

### Community 149 - "BulkBackupPlan"
Cohesion: 0.67
Nodes (3): BulkBackupPlan, KeepBackup, WriteBackup

## Knowledge Gaps
- **3509 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3504 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3693 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **7 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `win32_window.cpp`, `Size`, `FlutterWindow`, `flutter_window.h`, `.MessageHandler`?**
  _High betweenness centrality (0.026) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3509 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002583979328165375 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `library.dart` to `settings_dialog.dart`, `directories.dart`, `directories_state.dart`, `modsProvider`?**
  _High betweenness centrality (0.004) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0026109660574412533 - nodes in this community are weakly interconnected._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.015267175572519083 - nodes in this community are weakly interconnected._
- **Should `library.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03523035230352303 - nodes in this community are weakly interconnected._
