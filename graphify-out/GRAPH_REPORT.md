# Graph Report - TTS-Mod-Vault  (2026-12-30)

## Corpus Check
- 262 files · ~148,060 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4665 nodes · 7292 edges · 153 communities (143 shown, 10 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- selected_backup_view.dart
- library.dart
- package:material_ui/material_ui.dart
- modsProvider
- backup_restore.dart
- package:hooks_riverpod/hooks_riverpod.dart
- actionInProgressProvider
- transfer.dart
- delete_assets.dart
- library_loader.dart
- storage.dart
- package:tts_mod_vault/src/settings/settings_providers.dart
- sidebar.dart
- package:tts_mod_vault/src/library/mod.dart
- backup_actions.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- download_dialogs_test.dart
- restore_test.dart
- bulk_actions.dart
- download.dart
- mod.dart
- library_providers.dart
- asset_file_map.dart
- backup_state.dart
- backup_target.dart
- select_directories_widget_test.dart
- settings_dialog.dart
- log_panel.dart
- package:path/path.dart
- settings_state.dart
- asset_view_split_test.dart
- backup_writer.dart
- json_file.dart
- dart:io
- my_application.cc
- zip_central_directory_reader.dart
- mods_page.dart
- selectedModTypeProvider
- sort_and_filter.dart
- asset_url_scanner.dart
- library_identity_test.dart
- log_entry.dart
- library_fixture.dart
- asset_index.dart
- StatelessWidget
- HookConsumerWidget
- existing_backups.dart
- graphify.py
- asset_folder_worker.dart
- win32_window.cpp
- selected_mod_view.dart
- FlutterWindow
- asset_folder_worker_test.dart
- asset_urls.dart
- hidden_entries.dart
- settings_test.dart
- single_backup_dialog_test.dart
- workshop_test.dart
- sort_and_filter_state.dart
- unicode.dart
- log_panel_test.dart
- directories_state.dart
- workshop_install.dart
- Win32Window
- folder_listing.dart
- bulk_url_check_results_dialog.dart
- AppDelegate
- log_entry_row.dart
- bulk_actions_state.dart
- resize_handle.dart
- log.dart
- created_time.dart
- backup_filename.dart
- log_file.dart
- data_folder_test.dart
- delete_assets_test.dart
- backup_sort_and_filter_state.dart
- url_cache.dart
- bulk_backup_test.dart
- bulk_failure_test.dart
- backup_cache.dart
- download_failures_test.dart
- bulkActionsProvider
- download_rules.dart
- asset_view_split.dart
- transfer_test.dart
- download_end_test.dart
- utils.cpp
- release_check.dart
- String?
- asset_deletion.dart
- backup_lookup.dart
- library_urls.dart
- directories.dart
- confirmation.dart
- return
- download_by_id_result.dart
- url_cache_test.dart
- existing_backup.dart
- dart:typed_data
- asset_lists.dart
- delete_assets_state.dart
- log_panel_state.dart
- asset_index_state.dart
- List
- selected_mod_actions_menu.dart
- pdf_thumbnail_test.dart
- int get
- pdf_thumbnail_renderer.dart
- grid_cover_test.dart
- asset_name.dart
- cleanup.dart
- mod_update_result.dart
- backup_catalog_test.dart
- WindowClassRegistrar
- backup_sort_and_filter.dart
- import_backups_dialog.dart
- String get
- existing_backups_state.dart
- Map
- editable_list.dart
- backup_thumbnail_test.dart
- release_check_test.dart
- asset_extension.dart
- backup_contents.dart
- download_state.dart
- url_replacement_preset.dart
- files.dart
- dart:isolate
- shared_asset_helpers.dart
- AppLocalizations
- dart:math
- package:tts_mod_vault/src/assets/asset_urls.dart
- scrollbar_strip.dart
- zip_asset_counter.dart
- library_column.dart
- formatting.dart
- bundled_pdfium.dart
- HookWidget
- links.dart
- domain_reachability_result.dart
- asset_extension_test.dart
- theme.dart
- BulkBackupPlan
- clickable_popup_menu_item.dart
- snack_bar.dart
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 59 edges
2. `actionInProgressProvider` - 45 edges
3. `logProvider` - 42 edges
4. `settingsProvider` - 41 edges
5. `directoriesProvider` - 40 edges
6. `selectedModTypeProvider` - 36 edges
7. `Win32Window` - 26 edges
8. `ModsStateNotifier` - 24 edges
9. `libraryUrlsProvider` - 23 edges
10. `downloadProvider` - 21 edges

## Surprising Connections (you probably didn't know these)
- `_Downloads` --inherits--> `DownloadNotifier`  [EXTRACTED]
  test/downloads/download_dialogs_test.dart → lib/src/downloads/download.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/library/sorted_search_test.dart → lib/src/library/library.dart
- `_Settings` --inherits--> `SettingsNotifier`  [EXTRACTED]
  test/library/complete_tick_test.dart → lib/src/settings/settings.dart
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/assets/asset_index.dart
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/assets/asset_index.dart

## Import Cycles
- None detected.

## Communities (153 total, 10 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (757): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+749 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (750): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+742 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (130): add, allAssets, assetKeys, AssetRenamer, assets, _assetUrlRegex, _asShown, before (+122 more)

### Community 3 - "selected_backup_view.dart"
Cohesion: 0.04
Nodes (40): ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backups, BackupsGrid, build, backup (+32 more)

### Community 4 - "library.dart"
Cohesion: 0.04
Nodes (60): startCleanup, DeleteAssetsNotifier, getModsSharingAsset, _plan, _resetState, checkAllModAndSaveDomains, _scan, addSingleMod (+52 more)

### Community 5 - "package:material_ui/material_ui.dart"
Cohesion: 0.08
Nodes (16): CHANGE, getChangelog, showChangelogDialog, initialModsDirExists, initialSavesDirExists, asset, showBackupContextMenu, PostBackupDeletionEnum (+8 more)

### Community 6 - "modsProvider"
Cohesion: 0.08
Nodes (54): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+46 more)

### Community 7 - "backup_restore.dart"
Cohesion: 0.04
Nodes (55): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, backupName, checked, cover (+47 more)

### Community 8 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.07
Nodes (27): backups, backupToRevealProvider, isHidden, path, selection, true, isHidden, mod (+19 more)

### Community 9 - "actionInProgressProvider"
Cohesion: 0.06
Nodes (44): actionInProgressProvider, backupContentsProvider, backupSortAndFilter, backupSortAndFilterProvider, backupsSearchQueryProvider, BackupVersion, byPath, catalog (+36 more)

### Community 10 - "transfer.dart"
Cohesion: 0.04
Nodes (41): attempt, cancelToken, canContinue, _continues, downloadToFile, downloadToMemory, _first, furthest (+33 more)

### Community 11 - "delete_assets.dart"
Cohesion: 0.06
Nodes (26): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, isChangingEntry, modsAsyncValue (+18 more)

### Community 12 - "library_loader.dart"
Cohesion: 0.05
Nodes (43): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+35 more)

### Community 13 - "storage.dart"
Cohesion: 0.05
Nodes (41): _appDataBox, assetViewShareKey, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, _deleteEarlierUrlChecks, deleteMod (+33 more)

### Community 14 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.06
Nodes (26): build, Vault, createBackup, ref, _resolveSources, _runWriter, filesToReplace, importBackupFromPath (+18 more)

### Community 15 - "sidebar.dart"
Cohesion: 0.05
Nodes (27): build, _HelpListTile, icon, onTap, showHelpDialog, title, _GradientDivider, icon (+19 more)

### Community 16 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.06
Nodes (25): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+17 more)

### Community 17 - "backup_actions.dart"
Cohesion: 0.05
Nodes (37): _askHowToImport, choiceFor, chosen, confirmed, container, context, _delete, deleteAllBackups (+29 more)

### Community 18 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.06
Nodes (22): Asset, AssetTypeEnum, asset, type, asset, build, cancel, _cancelled (+14 more)

### Community 19 - "download_dialogs_test.dart"
Cohesion: 0.05
Nodes (27): navigator, presentUpdates, presentUrlChecks, result, build, _buildModItem, _buildSection, _buildSummary (+19 more)

### Community 20 - "restore_test.dart"
Cohesion: 0.06
Nodes (25): _Directory, backup, main, write, main, root, send, source (+17 more)

### Community 21 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (37): _logDeleted, _logUnknownOwners, scanModAssets, backupProvider, backupAllMods, _backupFilename, BulkActionsNotifier, cancelBulkAction (+29 more)

### Community 22 - "download.dart"
Cohesion: 0.05
Nodes (36): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, checkUrl, _checkUrl, _coverFrom, _coverInWorker (+28 more)

### Community 23 - "mod.dart"
Cohesion: 0.05
Nodes (35): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+27 more)

### Community 24 - "library_providers.dart"
Cohesion: 0.06
Nodes (30): ModsStateNotifier, changingEntriesProvider, compare, data, list, map, _ModOrder, _modOrderProvider (+22 more)

### Community 25 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+24 more)

### Community 26 - "backup_state.dart"
Cohesion: 0.06
Nodes (32): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+24 more)

### Community 27 - "backup_target.dart"
Cohesion: 0.06
Nodes (33): add, any, _byJson, _entries, entryOf, file, _fileIdentity, files (+25 more)

### Community 28 - "select_directories_widget_test.dart"
Cohesion: 0.06
Nodes (25): _BrokenPicker, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage (+17 more)

### Community 29 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 30 - "log_panel.dart"
Cohesion: 0.08
Nodes (25): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+17 more)

### Community 31 - "package:path/path.dart"
Cohesion: 0.08
Nodes (22): addBackup, backups, fixture, image, main, names, main, cleanup (+14 more)

### Community 32 - "settings_state.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+21 more)

### Community 33 - "asset_view_split_test.dart"
Cohesion: 0.07
Nodes (25): Storage, _Storage, _Storage, assetViewWidth, cardsWidth, checkScrollbar, container, desktop (+17 more)

### Community 34 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 35 - "json_file.dart"
Cohesion: 0.07
Nodes (25): _copyCreated, copyFile, _copyMode, create, created, _discard, false, full (+17 more)

### Community 36 - "dart:io"
Cohesion: 0.08
Nodes (17): BackupCache, failureReason, _Cache, _FullDisk, main, open, putAll, root (+9 more)

### Community 37 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 38 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 40 - "selectedModTypeProvider"
Cohesion: 0.12
Nodes (24): _cancelAllBackups, _cancelDeleteAssetsAll, _cancelUpdateUrls, build, BulkActionsMenu, modsSearchQueryProvider, selectedModTypeProvider, sortAndFilterProvider (+16 more)

### Community 41 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 42 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 43 - "library_identity_test.dart"
Cohesion: 0.09
Nodes (20): error, initializeStorage, main, opened, byPath, clearAllModData, container, failClear (+12 more)

### Community 44 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 45 - "library_fixture.dart"
Cohesion: 0.09
Nodes (15): main, container, entry, file, main, addImage, container, create (+7 more)

### Community 46 - "asset_index.dart"
Cohesion: 0.09
Nodes (23): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+15 more)

### Community 47 - "StatelessWidget"
Cohesion: 0.08
Nodes (21): HelpTooltip, _FileFilters, _FileRow, _GroupHeader, _Message, _Title, _MissingFilesButton, _OpenImagesViewerButton (+13 more)

### Community 48 - "HookConsumerWidget"
Cohesion: 0.12
Nodes (22): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+14 more)

### Community 49 - "existing_backups.dart"
Cohesion: 0.09
Nodes (22): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+14 more)

### Community 50 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 51 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (20): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, failure (+12 more)

### Community 52 - "win32_window.cpp"
Cohesion: 0.18
Nodes (5): Win32Window::GetHandle(), EnableFullDpiSupportIfAvailable(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 53 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+7 more)

### Community 54 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 55 - "asset_folder_worker_test.dart"
Cohesion: 0.10
Nodes (11): AssetFolderWorker, Extension on AssetFolderWorker, find, folder, main, port, _resolve, root (+3 more)

### Community 56 - "asset_urls.dart"
Cohesion: 0.10
Nodes (20): addRole, EntryUrls, isAssetOfType, isNext, keys, name, of, only (+12 more)

### Community 57 - "hidden_entries.dart"
Cohesion: 0.10
Nodes (19): bytes, _Folder, forget, HiddenScan, _kept, kinds, names, read (+11 more)

### Community 58 - "settings_test.dart"
Cohesion: 0.11
Nodes (10): ref, resetToDefaultSettings, saveSettings, _entry, main, saveSettings, _Settings, container (+2 more)

### Community 59 - "single_backup_dialog_test.dart"
Cohesion: 0.10
Nodes (16): addArchive, backUp, main, mod, question, root, target, build (+8 more)

### Community 60 - "workshop_test.dart"
Cohesion: 0.10
Nodes (17): adapter, container, dio, endless, fields, fileBytes, fileStatus, main (+9 more)

### Community 61 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (18): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+10 more)

### Community 62 - "unicode.dart"
Cohesion: 0.10
Nodes (14): _append, composed, _create, formC, _length, _library, location, _normalize (+6 more)

### Community 63 - "log_panel_test.dart"
Cohesion: 0.11
Nodes (12): App, build, container, log, main, mods, named, open (+4 more)

### Community 64 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 65 - "workshop_install.dart"
Cohesion: 0.10
Nodes (17): _convertInWorker, convertWorkshopData, decodedData, _detailsUrl, _download, entries, error, InstallResult (+9 more)

### Community 66 - "Win32Window"
Cohesion: 0.12
Nodes (11): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, Size (+3 more)

### Community 67 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 68 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.11
Nodes (17): cancelled, invalidUrls, modName, ModUrlCheckResult, uncheckedUrls, unreachableDomains, build, _buildSummary (+9 more)

### Community 69 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 70 - "log_entry_row.dart"
Cohesion: 0.11
Nodes (12): LogEntry, LogLevel, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod (+4 more)

### Community 71 - "bulk_actions_state.dart"
Cohesion: 0.11
Nodes (14): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+6 more)

### Community 72 - "resize_handle.dart"
Cohesion: 0.12
Nodes (12): build, DataFolderError, _describe, error, onRetry, axis, build, isEnabled (+4 more)

### Community 73 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 74 - "created_time.dart"
Cohesion: 0.12
Nodes (11): _ask, _createdAt, createdSeconds, currentFolder, name, null, path, result (+3 more)

### Community 75 - "backup_filename.dart"
Cohesion: 0.12
Nodes (16): also, _code, _escapable, forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, getEarlierBackupFilenames, _html (+8 more)

### Community 76 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 77 - "data_folder_test.dart"
Cohesion: 0.12
Nodes (11): checkDocuments, documents, folder, home, join, usualDataFolder, documents, getApplicationDocumentsPath (+3 more)

### Community 78 - "delete_assets_test.dart"
Cohesion: 0.12
Nodes (15): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+7 more)

### Community 79 - "backup_sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (13): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName (+5 more)

### Community 80 - "url_cache.dart"
Cohesion: 0.12
Nodes (14): boxName, _change, clear, _failure, keepOnly, _keyOf, _mustClear, open (+6 more)

### Community 81 - "bulk_backup_test.dart"
Cohesion: 0.12
Nodes (15): addBackup, addMod, addSavedObject, backups, container, load, main, names (+7 more)

### Community 82 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (15): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, lines (+7 more)

### Community 83 - "backup_cache.dart"
Cohesion: 0.13
Nodes (12): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, _maxKeyBytes (+4 more)

### Community 84 - "download_failures_test.dart"
Cohesion: 0.13
Nodes (12): adapter, addMod, asked, container, download, fetch, files, images (+4 more)

### Community 85 - "bulkActionsProvider"
Cohesion: 0.15
Nodes (12): deleteBackup, bulkActionsProvider, _BulkActionsDropDownButton, build, BulkActionsProgressBar, HiddenEntries, filteredModsProvider, selectedModsListProvider (+4 more)

### Community 86 - "download_rules.dart"
Cohesion: 0.13
Nodes (14): hasByteOrderMark, host, _hostOf, _htmlTag, isExcludedDomain, isRetryableDownloadError, isWebPage, map (+6 more)

### Community 87 - "asset_view_split.dart"
Cohesion: 0.15
Nodes (10): AssetViewShare, assetViewShareProvider, build, standard, assetView, AssetViewSplit, build, cards (+2 more)

### Community 88 - "transfer_test.dart"
Cohesion: 0.14
Nodes (11): content, dio, download, file, main, ranges, rest, root (+3 more)

### Community 89 - "download_end_test.dart"
Cohesion: 0.14
Nodes (10): main, a, current, download, events, expectEnd, fixture, load (+2 more)

### Community 90 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 91 - "release_check.dart"
Cohesion: 0.14
Nodes (11): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, release, _releaseVersion, response (+3 more)

### Community 92 - "String?"
Cohesion: 0.14
Nodes (11): UpdateChecks, type, fileExists, filePath, url, CleanUpState, CleanUpStatusEnum, copyWith (+3 more)

### Community 93 - "asset_deletion.dart"
Cohesion: 0.14
Nodes (12): counts, deleted, deletePlannedAssets, details, exclusive, files, hashes, _isSameContent (+4 more)

### Community 94 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 95 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 96 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 97 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 98 - "return"
Cohesion: 0.14
Nodes (11): dio, file, files, _linux, path, pickBackups, pickFolder, pickImportFile (+3 more)

### Community 99 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 100 - "url_cache_test.dart"
Cohesion: 0.14
Nodes (12): container, data, fileOf, images, load, main, restart, root (+4 more)

### Community 101 - "existing_backup.dart"
Cohesion: 0.15
Nodes (11): copyWith, filename, filepath, fileSize, fileSizeMB, fitsSeveral, isImported, lastModifiedTimestamp (+3 more)

### Community 102 - "dart:typed_data"
Cohesion: 0.15
Nodes (7): compare, main, close, closed, fetch, FixtureAdapter, requests

### Community 103 - "asset_lists.dart"
Cohesion: 0.15
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 104 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 105 - "log_panel_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, height, isOpen, levels, maxHeight, minHeight, query, _save (+4 more)

### Community 106 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (9): AssetFileMap, assetBundles, audio, empty, images, models, ofType, pdf (+1 more)

### Community 107 - "List"
Cohesion: 0.17
Nodes (9): fileLabel, folderName, label, subtypes, cancelled, copyWith, failedPaths, ImportBackupState (+1 more)

### Community 108 - "selected_mod_actions_menu.dart"
Cohesion: 0.17
Nodes (10): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+2 more)

### Community 109 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 110 - "int get"
Cohesion: 0.18
Nodes (7): _BackupCover, _change, _changes, coverChanged, CoverImage, hashCode, operator

### Community 111 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.18
Nodes (8): _maxHeight, _maxWidth, PdfThumbnailRenderer, _ready, render, _render, _tail, _RecordingRenderer

### Community 112 - "grid_cover_test.dart"
Cohesion: 0.20
Nodes (4): build, GridCover, path, main

### Community 113 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 114 - "cleanup.dart"
Cohesion: 0.18
Nodes (10): cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, _filesOf, filesToDelete (+2 more)

### Community 115 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 116 - "backup_catalog_test.dart"
Cohesion: 0.18
Nodes (9): add, addMod, backups, catalog, container, _linkFolder, main, paths (+1 more)

### Community 117 - "WindowClassRegistrar"
Cohesion: 0.18
Nodes (4): Win32Window::Destroy(), WindowClassRegistrar, class_registered_, instance_

### Community 118 - "backup_sort_and_filter.dart"
Cohesion: 0.20
Nodes (8): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption

### Community 120 - "import_backups_dialog.dart"
Cohesion: 0.20
Nodes (8): ask, build, hasOthers, importedCount, ImportOptions, label, NewerFiles, title

### Community 121 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 122 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 123 - "Map"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 124 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 125 - "backup_thumbnail_test.dart"
Cohesion: 0.20
Nodes (8): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover

### Community 127 - "asset_extension.dart"
Cohesion: 0.22
Nodes (7): any, brand, filePath, getExtensionByType, _mediaExtension, start, videos

### Community 128 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): assetTypeInBackup, BackupFile, entries, name, parts, readBackupContents, size, type

### Community 129 - "download_state.dart"
Cohesion: 0.22
Nodes (8): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, isDownloadingMods, progress, statusMessage

### Community 130 - "url_replacement_preset.dart"
Cohesion: 0.22
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 131 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 132 - "dart:isolate"
Cohesion: 0.25
Nodes (6): AssetUsers, find, _find, update, usedByOthers, _users

### Community 133 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 134 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 135 - "dart:math"
Cohesion: 0.29
Nodes (4): keep, _offset, spacing, TopRow

### Community 136 - "package:tts_mod_vault/src/assets/asset_urls.dart"
Cohesion: 0.29
Nodes (4): FolderNames, find, main, mapOf

### Community 137 - "scrollbar_strip.dart"
Cohesion: 0.29
Nodes (5): build, child, controller, ScrollbarStrip, width

### Community 138 - "zip_asset_counter.dart"
Cohesion: 0.33
Nodes (3): countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 139 - "library_column.dart"
Cohesion: 0.33
Nodes (4): build, child, LibraryColumn, toolbar

### Community 140 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 141 - "bundled_pdfium.dart"
Cohesion: 0.40
Nodes (3): bundledPdfiumPath, contents, setUpPdfium

### Community 142 - "HookWidget"
Cohesion: 0.50
Nodes (3): ImportBackupsDialog, ModsGrid, _PresetEditorDialog

### Community 143 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 144 - "domain_reachability_result.dart"
Cohesion: 0.50
Nodes (3): domain, DomainReachabilityResult, isReachable

### Community 147 - "BulkBackupPlan"
Cohesion: 0.67
Nodes (3): BulkBackupPlan, KeepBackup, WriteBackup

## Knowledge Gaps
- **3521 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3516 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3708 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **10 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `win32_window.cpp`, `WindowClassRegistrar`, `FlutterWindow`, `flutter_window.h`?**
  _High betweenness centrality (0.014) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3521 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002631578947368421 - nodes in this community are weakly interconnected._
- **Why does `FlutterWindow` connect `FlutterWindow` to `Win32Window`, `flutter_window.h`?**
  _High betweenness centrality (0.006) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0026595744680851063 - nodes in this community are weakly interconnected._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.015267175572519083 - nodes in this community are weakly interconnected._
- **Should `selected_backup_view.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.036435469710272166 - nodes in this community are weakly interconnected._
