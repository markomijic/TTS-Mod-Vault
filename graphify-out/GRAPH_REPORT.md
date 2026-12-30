# Graph Report - TTS-Mod-Vault  (2026-12-30)

## Corpus Check
- 271 files · ~151,717 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4805 nodes · 7592 edges · 162 communities (154 shown, 8 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- library.dart
- asset_view_split_test.dart
- HookConsumerWidget
- backup_restore.dart
- backups_section_test.dart
- backup_actions.dart
- package:tts_mod_vault/src/settings/settings_providers.dart
- storage.dart
- package:tts_mod_vault/src/library/library_providers.dart
- library_loader.dart
- package:material_ui/material_ui.dart
- package:path/path.dart
- download.dart
- sidebar.dart
- mod.dart
- sort_and_filter.dart
- restore_test.dart
- settings_state.dart
- library_providers.dart
- asset_file_map.dart
- asset_index.dart
- backup_target.dart
- backup_state.dart
- selected_backup_view.dart
- bulk_actions.dart
- log_test.dart
- select_directories_widget_test.dart
- settingsProvider
- StatelessWidget
- package:tts_mod_vault/src/library/mod.dart
- transfer.dart
- library_fixture.dart
- vault_style.dart
- download_failures_test.dart
- cleanup.dart
- backup_writer.dart
- json_file.dart
- package:flutter_test/flutter_test.dart
- my_application.cc
- startup_update.dart
- modsProvider
- zip_central_directory_reader.dart
- settings_dialog.dart
- asset_url_scanner.dart
- library_identity_test.dart
- url_changes_test.dart
- log_entry.dart
- dart:io
- settings_numbers_test.dart
- win32_window.cpp
- graphify.py
- asset_folder_worker.dart
- existing_backups.dart
- library_urls.dart
- log_panel.dart
- selected_mod_view.dart
- ConsumerWidget
- FlutterWindow
- return
- asset_urls.dart
- backup_providers.dart
- directories_state.dart
- workshop_test.dart
- unicode.dart
- asset_deletion.dart
- delete_assets_test.dart
- workshop_install.dart
- sort_and_filter_state.dart
- resize_handle.dart
- folder_listing.dart
- hidden_entries.dart
- AppDelegate
- app_providers.dart
- delete_assets.dart
- created_time.dart
- log_entry_row.dart
- String get
- backup_filename.dart
- bulk_actions_state.dart
- log_file.dart
- data_folder_test.dart
- String?
- pdf_thumbnail.dart
- url_cache.dart
- Win32Window
- bulk_backup_test.dart
- bulk_failure_test.dart
- backup_cache.dart
- transfer_test.dart
- log.dart
- release_check.dart
- asset_folder_worker_test.dart
- download_rules.dart
- url_check_results_dialog.dart
- asset_view_split.dart
- logPanelProvider
- utils.cpp
- pdf_thumbnail_renderer.dart
- backup_sort_and_filter_state.dart
- pdf_thumbnail_test.dart
- backup_lookup.dart
- list_item_text.dart
- log_panel_state.dart
- directories.dart
- confirmation.dart
- download_by_id_result.dart
- url_cache_test.dart
- existing_backup.dart
- asset_lists.dart
- List
- delete_assets_state.dart
- bulk_url_check_results_dialog.dart
- download_end_test.dart
- view_size.dart
- custom_tooltip.dart
- int get
- asset_name.dart
- existing_backups_state.dart
- mod_update_result.dart
- download_dialogs_test.dart
- desktop_picker.dart
- backup_catalog_test.dart
- help_dialog.dart
- editable_list.dart
- number_stepper.dart
- .MessageHandler
- asset_extension.dart
- backup_contents.dart
- backup_cache_test.dart
- bulk_results.dart
- bulk_update_results_dialog.dart
- url_replacement_preset.dart
- files.dart
- dart:convert
- download_dialogs.dart
- AppLocalizations
- grid_card_style.dart
- mod_url_check_result.dart
- scrollbar_strip.dart
- dart:math
- theme.dart
- zip_asset_counter.dart
- backup_status.dart
- library_column.dart
- formatting.dart
- HookWidget
- message_progress_indicator.dart
- links.dart
- domain_reachability_result.dart
- section_header.dart
- asset_extension_test.dart
- Size
- BulkBackupPlan
- AssetFileMap
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh
- _SlowFile

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 56 edges
2. `actionInProgressProvider` - 47 edges
3. `settingsProvider` - 43 edges
4. `logProvider` - 42 edges
5. `directoriesProvider` - 38 edges
6. `selectedModTypeProvider` - 36 edges
7. `Win32Window` - 26 edges
8. `ModsStateNotifier` - 24 edges
9. `libraryUrlsProvider` - 23 edges
10. `downloadProvider` - 22 edges

## Surprising Connections (you probably didn't know these)
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/downloads/download_end_test.dart → lib/src/library/library.dart
- `_Storage` --inherits--> `Storage`  [EXTRACTED]
  test/library/view_button_test.dart → lib/src/storage/storage.dart
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/assets/asset_index.dart
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/assets/asset_index.dart
- `_Downloads` --inherits--> `DownloadNotifier`  [EXTRACTED]
  test/downloads/download_dialogs_test.dart → lib/src/downloads/download.dart

## Import Cycles
- None detected.

## Communities (162 total, 8 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (762): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+754 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (755): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+747 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (130): add, allAssets, assetKeys, AssetRenamer, assets, _assetUrlRegex, _asShown, before (+122 more)

### Community 3 - "library.dart"
Cohesion: 0.04
Nodes (71): CleanupNotifier, startCleanup, CleanUpState, DeleteAssetsNotifier, getModsSharingAsset, _logDeleted, _logUnknownOwners, _plan (+63 more)

### Community 4 - "asset_view_split_test.dart"
Cohesion: 0.04
Nodes (41): backups, BackupsGrid, build, backups, backup, hashCode, loadImage, operator (+33 more)

### Community 5 - "HookConsumerWidget"
Cohesion: 0.06
Nodes (57): actionInProgressProvider, selectedUrlProvider, AssetsUrl, build, backupSortAndFilterProvider, backupsSearchQueryProvider, matchedBackupsProvider, selectedBackupPathsProvider (+49 more)

### Community 6 - "backup_restore.dart"
Cohesion: 0.04
Nodes (55): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, backupName, checked, cover (+47 more)

### Community 7 - "backups_section_test.dart"
Cohesion: 0.04
Nodes (39): App, build, backups, isHidden, path, selection, true, isHidden (+31 more)

### Community 8 - "backup_actions.dart"
Cohesion: 0.04
Nodes (45): _askHowToImport, choiceFor, chosen, confirmed, container, context, _delete, deleteAllBackups (+37 more)

### Community 9 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.05
Nodes (24): showUpdateUrlsDialog, path, scroll, initializeSettings, ref, resetToDefaultSettings, saveSettings, setAssetUrlFontSize (+16 more)

### Community 10 - "storage.dart"
Cohesion: 0.04
Nodes (43): _appDataBox, assetViewShareKey, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, _deleteEarlierUrlChecks, deleteMod (+35 more)

### Community 11 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.08
Nodes (17): latestVersion, result, showDownloadLatestVersionDialog, Asset, AssetTypeEnum, asset, type, asset (+9 more)

### Community 12 - "library_loader.dart"
Cohesion: 0.05
Nodes (43): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+35 more)

### Community 13 - "package:material_ui/material_ui.dart"
Cohesion: 0.11
Nodes (8): initialModsDirExists, initialSavesDirExists, showDownloadResultsDialog, selectedMod, ClickablePopupMenuItem, showSnackBar, snackBar, main

### Community 14 - "package:path/path.dart"
Cohesion: 0.06
Nodes (23): CHANGE, getChangelog, showChangelogDialog, createBackup, ref, _resolveSources, _runWriter, filesToReplace (+15 more)

### Community 15 - "download.dart"
Cohesion: 0.05
Nodes (36): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, checkUrl, _checkUrl, _coverFrom, _coverInWorker (+28 more)

### Community 16 - "sidebar.dart"
Cohesion: 0.06
Nodes (10): _Action, _actions, build, icon, label, onPressed, _SidebarItem, build (+2 more)

### Community 17 - "mod.dart"
Cohesion: 0.05
Nodes (35): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+27 more)

### Community 18 - "sort_and_filter.dart"
Cohesion: 0.06
Nodes (32): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption (+24 more)

### Community 19 - "restore_test.dart"
Cohesion: 0.06
Nodes (25): main, root, send, source, target, write, archive, container (+17 more)

### Community 20 - "settings_state.dart"
Cohesion: 0.06
Nodes (33): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+25 more)

### Community 21 - "library_providers.dart"
Cohesion: 0.06
Nodes (30): ModsStateNotifier, changingEntriesProvider, compare, data, list, map, _ModOrder, _modOrderProvider (+22 more)

### Community 22 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+24 more)

### Community 23 - "asset_index.dart"
Cohesion: 0.06
Nodes (31): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+23 more)

### Community 24 - "backup_target.dart"
Cohesion: 0.06
Nodes (33): add, any, _byJson, _entries, entryOf, file, _fileIdentity, files (+25 more)

### Community 25 - "backup_state.dart"
Cohesion: 0.06
Nodes (31): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupStatusEnum, cancelled (+23 more)

### Community 26 - "selected_backup_view.dart"
Cohesion: 0.07
Nodes (23): ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backup, backup, backups, file (+15 more)

### Community 27 - "bulk_actions.dart"
Cohesion: 0.09
Nodes (31): importBackupProvider, _backupFilename, BulkActionsNotifier, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+23 more)

### Community 28 - "log_test.dart"
Cohesion: 0.07
Nodes (18): main, entries, folder, levels, query, text, color, icon (+10 more)

### Community 29 - "select_directories_widget_test.dart"
Cohesion: 0.07
Nodes (25): _BrokenPicker, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage (+17 more)

### Community 30 - "settingsProvider"
Cohesion: 0.13
Nodes (30): build, SelectDirectoriesWidget, build, SplashPage, BackupNotifier, backupCacheProvider, existingBackupsProvider, sharedBackups (+22 more)

### Community 31 - "StatelessWidget"
Cohesion: 0.08
Nodes (29): HelpTooltip, _FileFilters, _FileRow, _GroupHeader, _Message, _MissingFilesButton, _OpenImagesViewerButton, _ToolButton (+21 more)

### Community 32 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.09
Nodes (17): bulkActionLimited, Mod, allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets (+9 more)

### Community 33 - "transfer.dart"
Cohesion: 0.06
Nodes (29): attempt, cancelToken, canContinue, _continues, downloadToFile, downloadToMemory, _first, furthest (+21 more)

### Community 34 - "library_fixture.dart"
Cohesion: 0.07
Nodes (22): container, entry, file, main, build, container, main, _mod (+14 more)

### Community 35 - "vault_style.dart"
Cohesion: 0.07
Nodes (27): accent, background, button, cardRadius, chip, disabledButton, field, fieldLine (+19 more)

### Community 36 - "download_failures_test.dart"
Cohesion: 0.09
Nodes (14): main, main, adapter, addMod, asked, container, download, fetch (+6 more)

### Community 37 - "cleanup.dart"
Cohesion: 0.08
Nodes (20): FolderNames, cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, _filesOf (+12 more)

### Community 38 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 39 - "json_file.dart"
Cohesion: 0.07
Nodes (25): _copyCreated, copyFile, _copyMode, create, created, _discard, false, full (+17 more)

### Community 40 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.09
Nodes (15): backup, main, write, addArchive, backUp, main, mod, question (+7 more)

### Community 41 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 42 - "startup_update.dart"
Cohesion: 0.09
Nodes (24): build, _checkingManually, child, clear, manual, start, _startup, StartupUpdatePrompt (+16 more)

### Community 43 - "modsProvider"
Cohesion: 0.13
Nodes (25): deleteAssetsProvider, showAssetContextMenu, build, ImagesViewerGridCard, build, ImagesViewerPage, backupProvider, deleteBackup (+17 more)

### Community 44 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 45 - "settings_dialog.dart"
Cohesion: 0.08
Nodes (23): allowCustomSavesFolder, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption, directoriesNotifier, forceBackupJsonFilename, ignoreAudioAssets (+15 more)

### Community 46 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 47 - "library_identity_test.dart"
Cohesion: 0.09
Nodes (20): error, initializeStorage, main, opened, byPath, clearAllModData, container, failClear (+12 more)

### Community 48 - "url_changes_test.dart"
Cohesion: 0.09
Nodes (20): addBackup, backups, fixture, image, main, names, cleanup, fixture (+12 more)

### Community 49 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 50 - "dart:io"
Cohesion: 0.10
Nodes (13): failureReason, build, GridCover, path, bytes, decodedSize, image, main (+5 more)

### Community 51 - "settings_numbers_test.dart"
Cohesion: 0.09
Nodes (19): Storage, _Storage, _Directory, _Storage, _Storage, _Storage, _CountingMod, _Storage (+11 more)

### Community 52 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 53 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 54 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (20): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, failure (+12 more)

### Community 55 - "existing_backups.dart"
Cohesion: 0.09
Nodes (21): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+13 more)

### Community 56 - "library_urls.dart"
Cohesion: 0.09
Nodes (19): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths (+11 more)

### Community 57 - "log_panel.dart"
Cohesion: 0.09
Nodes (18): LogLevel, child, count, _filterHeight, hasFilters, icon, isInTopLine, isOn (+10 more)

### Community 58 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+7 more)

### Community 59 - "ConsumerWidget"
Cohesion: 0.10
Nodes (14): Sidebar, filteredBackupsProvider, BackupsView, build, _Actions, _Summary, _BulkActionsDropDownButton, DownloadProgressBar (+6 more)

### Community 60 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 61 - "return"
Cohesion: 0.10
Nodes (8): dio, dio, main, close, closed, fetch, FixtureAdapter, requests

### Community 62 - "asset_urls.dart"
Cohesion: 0.10
Nodes (20): addRole, EntryUrls, isAssetOfType, isNext, keys, name, of, only (+12 more)

### Community 63 - "backup_providers.dart"
Cohesion: 0.10
Nodes (16): backupContentsProvider, backupSortAndFilter, BackupVersion, byPath, catalog, entries, existingBackups, filtered (+8 more)

### Community 64 - "directories_state.dart"
Cohesion: 0.10
Nodes (20): DirectoriesNotifier, assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs (+12 more)

### Community 65 - "workshop_test.dart"
Cohesion: 0.10
Nodes (17): adapter, container, dio, endless, fields, fileBytes, fileStatus, main (+9 more)

### Community 66 - "unicode.dart"
Cohesion: 0.10
Nodes (14): _append, composed, _create, formC, _length, _library, location, _normalize (+6 more)

### Community 67 - "asset_deletion.dart"
Cohesion: 0.10
Nodes (14): build, Vault, counts, deleted, deletePlannedAssets, details, exclusive, files (+6 more)

### Community 68 - "delete_assets_test.dart"
Cohesion: 0.10
Nodes (17): LibraryUrls, build, bundle, container, deleteUnshared, duplicate, image, incomplete (+9 more)

### Community 69 - "workshop_install.dart"
Cohesion: 0.10
Nodes (17): _convertInWorker, convertWorkshopData, decodedData, _detailsUrl, _download, entries, error, InstallResult (+9 more)

### Community 70 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 71 - "resize_handle.dart"
Cohesion: 0.11
Nodes (14): axis, build, createState, dispose, _isDragged, isEnabled, _isHovered, onDone (+6 more)

### Community 72 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 73 - "hidden_entries.dart"
Cohesion: 0.11
Nodes (18): bytes, _Folder, forget, HiddenScan, _kept, kinds, names, read (+10 more)

### Community 74 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 75 - "app_providers.dart"
Cohesion: 0.12
Nodes (10): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, isChangingEntry, modsAsyncValue (+2 more)

### Community 76 - "delete_assets.dart"
Cohesion: 0.11
Nodes (15): _addAll, _both, build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic (+7 more)

### Community 77 - "created_time.dart"
Cohesion: 0.12
Nodes (11): _ask, _createdAt, createdSeconds, currentFolder, name, null, path, result (+3 more)

### Community 78 - "log_entry_row.dart"
Cohesion: 0.12
Nodes (13): build, DataFolderError, _describe, error, onRetry, LogEntry, build, entry (+5 more)

### Community 79 - "String get"
Cohesion: 0.12
Nodes (13): fileLabel, folderName, label, subtypes, assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts (+5 more)

### Community 80 - "backup_filename.dart"
Cohesion: 0.12
Nodes (16): also, _code, _escapable, forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, getEarlierBackupFilenames, _html (+8 more)

### Community 81 - "bulk_actions_state.dart"
Cohesion: 0.12
Nodes (13): BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, deleteAllAssets (+5 more)

### Community 82 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 83 - "data_folder_test.dart"
Cohesion: 0.12
Nodes (11): checkDocuments, documents, folder, home, join, usualDataFolder, documents, getApplicationDocumentsPath (+3 more)

### Community 84 - "String?"
Cohesion: 0.12
Nodes (11): type, fileExists, filePath, url, cancelledDownloads, copyWith, isCheckingUrls, isDownloading (+3 more)

### Community 85 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (13): asset, build, cancel, _cancelled, fileName, PdfThumbnail, _PlaceholderTile, renderer (+5 more)

### Community 86 - "url_cache.dart"
Cohesion: 0.12
Nodes (14): boxName, _change, clear, _failure, keepOnly, _keyOf, _mustClear, open (+6 more)

### Community 87 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 88 - "bulk_backup_test.dart"
Cohesion: 0.12
Nodes (15): addBackup, addMod, addSavedObject, backups, container, load, main, names (+7 more)

### Community 89 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (15): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, lines (+7 more)

### Community 90 - "backup_cache.dart"
Cohesion: 0.13
Nodes (12): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, _maxKeyBytes (+4 more)

### Community 91 - "transfer_test.dart"
Cohesion: 0.13
Nodes (11): content, dio, download, file, main, ranges, rest, root (+3 more)

### Community 92 - "log.dart"
Cohesion: 0.13
Nodes (13): build, clear, counts, _dropped, entries, error, info, markSeen (+5 more)

### Community 93 - "release_check.dart"
Cohesion: 0.13
Nodes (11): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, release, _releaseVersion, response (+3 more)

### Community 94 - "asset_folder_worker_test.dart"
Cohesion: 0.13
Nodes (11): AssetFolderWorker, Extension on AssetFolderWorker, find, folder, main, port, _resolve, root (+3 more)

### Community 95 - "download_rules.dart"
Cohesion: 0.13
Nodes (14): hasByteOrderMark, host, _hostOf, _htmlTag, isExcludedDomain, isRetryableDownloadError, isWebPage, map (+6 more)

### Community 96 - "url_check_results_dialog.dart"
Cohesion: 0.13
Nodes (14): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+6 more)

### Community 97 - "asset_view_split.dart"
Cohesion: 0.15
Nodes (10): assetViewShareProvider, build, standard, assetView, AssetViewSplit, build, cards, inset (+2 more)

### Community 98 - "logPanelProvider"
Cohesion: 0.17
Nodes (14): AssetViewShare, ShowBackups, ViewSizes, _add, Log, LogState, logFileProvider, logPanelProvider (+6 more)

### Community 99 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 100 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.14
Nodes (9): bundledPdfiumPath, contents, setUpPdfium, _maxHeight, _maxWidth, _ready, render, _render (+1 more)

### Community 101 - "backup_sort_and_filter_state.dart"
Cohesion: 0.14
Nodes (12): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName, initial (+4 more)

### Community 102 - "pdf_thumbnail_test.dart"
Cohesion: 0.15
Nodes (10): PdfThumbnailRenderer, dispose, disposed, _Document, heights, main, _page, readPages (+2 more)

### Community 103 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 104 - "list_item_text.dart"
Cohesion: 0.14
Nodes (13): build, change, end, info, infoSize, keepTopItem, ListItemText, margins (+5 more)

### Community 105 - "log_panel_state.dart"
Cohesion: 0.14
Nodes (12): copyWith, height, isOpen, levels, maxHeight, minHeight, query, _save (+4 more)

### Community 106 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 107 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 108 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 109 - "url_cache_test.dart"
Cohesion: 0.14
Nodes (12): container, data, fileOf, images, load, main, restart, root (+4 more)

### Community 110 - "existing_backup.dart"
Cohesion: 0.15
Nodes (11): copyWith, filename, filepath, fileSize, fileSizeMB, fitsSeveral, isImported, lastModifiedTimestamp (+3 more)

### Community 111 - "asset_lists.dart"
Cohesion: 0.15
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 112 - "List"
Cohesion: 0.17
Nodes (9): CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status, cancelled, copyWith, failedPaths (+1 more)

### Community 113 - "delete_assets_state.dart"
Cohesion: 0.17
Nodes (11): copyWith, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete, sharedWithMods (+3 more)

### Community 114 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 115 - "download_end_test.dart"
Cohesion: 0.17
Nodes (10): a, current, download, events, expectEnd, fixture, _Library, load (+2 more)

### Community 116 - "view_size.dart"
Cohesion: 0.18
Nodes (8): build, columns, gridSpacing, label, large, listCover, standard, ViewSize

### Community 117 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 118 - "int get"
Cohesion: 0.18
Nodes (7): _BackupCover, _change, _changes, coverChanged, CoverImage, hashCode, operator

### Community 119 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 120 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 121 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 122 - "download_dialogs_test.dart"
Cohesion: 0.18
Nodes (8): dioProvider, cancelAllDownloads, cancels, check, checkAllModAndSaveDomains, main, show, url

### Community 123 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 124 - "backup_catalog_test.dart"
Cohesion: 0.18
Nodes (9): add, addMod, backups, catalog, container, _linkFolder, main, paths (+1 more)

### Community 125 - "help_dialog.dart"
Cohesion: 0.20
Nodes (6): build, _HelpListTile, icon, onTap, showHelpDialog, title

### Community 126 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 127 - "number_stepper.dart"
Cohesion: 0.20
Nodes (8): build, decimals, max, min, NumberStepper, onChanged, steps, value

### Community 129 - "asset_extension.dart"
Cohesion: 0.22
Nodes (7): any, brand, filePath, getExtensionByType, _mediaExtension, start, videos

### Community 130 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): assetTypeInBackup, BackupFile, entries, name, parts, readBackupContents, size, type

### Community 131 - "backup_cache_test.dart"
Cohesion: 0.22
Nodes (7): BackupCache, _Cache, _FullDisk, main, open, putAll, root

### Community 132 - "bulk_results.dart"
Cohesion: 0.22
Nodes (4): navigator, presentUpdates, presentUrlChecks, result

### Community 133 - "bulk_update_results_dialog.dart"
Cohesion: 0.22
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 134 - "url_replacement_preset.dart"
Cohesion: 0.22
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 135 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 136 - "dart:convert"
Cohesion: 0.25
Nodes (3): main, compare, main

### Community 138 - "download_dialogs.dart"
Cohesion: 0.25
Nodes (6): build, confirmBackupAfterCancellation, confirmed, _DomainReachabilityResultsDialog, results, showDomainReachabilityResultsDialog

### Community 139 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 140 - "grid_card_style.dart"
Cohesion: 0.29
Nodes (5): build, gridCardDecoration, GridCardTitle, maxLines, title

### Community 141 - "mod_url_check_result.dart"
Cohesion: 0.29
Nodes (6): cancelled, invalidUrls, modName, ModUrlCheckResult, uncheckedUrls, unreachableDomains

### Community 142 - "scrollbar_strip.dart"
Cohesion: 0.29
Nodes (5): build, child, controller, ScrollbarStrip, width

### Community 143 - "dart:math"
Cohesion: 0.33
Nodes (3): keep, _offset, TopRow

### Community 144 - "theme.dart"
Cohesion: 0.33
Nodes (4): _base, _button, _fieldBorder, vaultTheme

### Community 145 - "zip_asset_counter.dart"
Cohesion: 0.33
Nodes (3): countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 146 - "backup_status.dart"
Cohesion: 0.33
Nodes (4): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup

### Community 147 - "library_column.dart"
Cohesion: 0.33
Nodes (4): build, child, LibraryColumn, toolbar

### Community 148 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 149 - "HookWidget"
Cohesion: 0.40
Nodes (4): ImportBackupsDialog, ModsGrid, _PresetEditorDialog, AssetViewSearch

### Community 150 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 151 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 152 - "domain_reachability_result.dart"
Cohesion: 0.50
Nodes (3): domain, DomainReachabilityResult, isReachable

### Community 153 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 155 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

### Community 156 - "BulkBackupPlan"
Cohesion: 0.67
Nodes (3): BulkBackupPlan, KeepBackup, WriteBackup

## Knowledge Gaps
- **3622 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3617 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3809 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **8 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DirectoriesNotifier` connect `directories_state.dart` to `library.dart`, `directories.dart`, `modsProvider`, `startup_update.dart`, `settings_dialog.dart`?**
  _High betweenness centrality (0.014) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3622 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.00261437908496732 - nodes in this community are weakly interconnected._
- **Why does `FixtureAdapter` connect `return` to `workshop_test.dart`, `download_failures_test.dart`?**
  _High betweenness centrality (0.010) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002642007926023778 - nodes in this community are weakly interconnected._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.015267175572519083 - nodes in this community are weakly interconnected._
- **Should `library.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03739355794150315 - nodes in this community are weakly interconnected._
