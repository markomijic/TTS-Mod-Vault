# Graph Report - TTS-Mod-Vault  (2026-12-29)

## Corpus Check
- 262 files · ~147,971 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4663 nodes · 7290 edges · 161 communities (148 shown, 13 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- library.dart
- download_failures_test.dart
- backup_restore.dart
- HookConsumerWidget
- package:tts_mod_vault/src/localization/app_text.dart
- package:tts_mod_vault/src/library/mod.dart
- package:material_ui/material_ui.dart
- selected_backup_view.dart
- library_loader.dart
- storage.dart
- bulk_actions.dart
- backup_actions.dart
- package:flutter_test/flutter_test.dart
- download.dart
- mod.dart
- actionInProgressProvider
- library_providers.dart
- dart:io
- asset_file_map.dart
- backup_state.dart
- backup_target.dart
- package:tts_mod_vault/src/storage/storage_providers.dart
- select_directories_widget_test.dart
- settings_dialog.dart
- bulk_backup_test.dart
- transfer.dart
- settings_state.dart
- backup.dart
- modsProvider
- backup_writer.dart
- log_test.dart
- json_file.dart
- my_application.cc
- grid_badge_test.dart
- zip_central_directory_reader.dart
- transfer_test.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- win32_window.cpp
- log_entry.dart
- download_dialogs_test.dart
- url_cache_test.dart
- log_panel.dart
- selected_mod_actions_menu.dart
- existing_backups.dart
- graphify.py
- asset_folder_worker.dart
- download_end_test.dart
- selected_mod_view.dart
- asset_urls.dart
- backup_providers.dart
- hidden_entries.dart
- asset_view_split_test.dart
- workshop_test.dart
- sort_and_filter_state.dart
- cleanup.dart
- unicode.dart
- backup_thumbnail_test.dart
- mods_page.dart
- directories_state.dart
- workshop_install.dart
- log_panel_test.dart
- asset_index.dart
- folder_listing.dart
- StatelessWidget
- AppDelegate
- library_section.dart
- bulk_actions_state.dart
- package:path/path.dart
- log.dart
- dart:convert
- created_time.dart
- log_entry_row.dart
- asset_index_state.dart
- pdf_thumbnail_test.dart
- backup_filename.dart
- log_file.dart
- delete_assets_test.dart
- backup_sort_and_filter_state.dart
- pdf_thumbnail.dart
- url_cache.dart
- log_providers.dart
- bulk_failure_test.dart
- backup_cache.dart
- asset_folder_worker_test.dart
- download_rules.dart
- url_check_results_dialog.dart
- asset_view_split.dart
- package:hooks_riverpod/legacy.dart
- utils.cpp
- import_backups_dialog.dart
- release_check.dart
- asset_deletion.dart
- backup_lookup.dart
- library_urls.dart
- directories.dart
- confirmation.dart
- download_by_id_result.dart
- restore_test.dart
- Win32Window
- library_identity_test.dart
- existing_backup.dart
- Fake
- String?
- asset_lists.dart
- List
- delete_assets_state.dart
- log_panel_state.dart
- bulk_url_check_results_dialog.dart
- library_fixture.dart
- custom_tooltip.dart
- int get
- .MessageHandler
- asset_name.dart
- mod_update_result.dart
- desktop_picker.dart
- backup_catalog_test.dart
- resize_handle.dart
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
- dart:typed_data
- shared_asset_helpers.dart
- bulkActionsProvider
- download_dialogs.dart
- AppLocalizations
- grid_card_style.dart
- package:tts_mod_vault/src/assets/asset_urls.dart
- cleanup_state.dart
- scrollbar_strip.dart
- top_row.dart
- zip_asset_counter.dart
- library_column.dart
- settings.dart
- formatting.dart
- message_progress_indicator.dart
- links.dart
- domain_reachability_result.dart
- asset_extension_test.dart
- Size
- theme.dart
- BulkBackupPlan
- return
- clickable_popup_menu_item.dart
- snack_bar.dart
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh
- _SlowFile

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

## Communities (161 total, 13 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (757): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+749 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (750): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+742 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (130): add, allAssets, assetKeys, AssetRenamer, assets, _assetUrlRegex, _asShown, before (+122 more)

### Community 3 - "library.dart"
Cohesion: 0.03
Nodes (80): startCleanup, _addAll, _both, build, DeleteAssetsNotifier, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset (+72 more)

### Community 4 - "download_failures_test.dart"
Cohesion: 0.04
Nodes (32): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, isChangingEntry, modsAsyncValue (+24 more)

### Community 5 - "backup_restore.dart"
Cohesion: 0.04
Nodes (55): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, backupName, checked, cover (+47 more)

### Community 6 - "HookConsumerWidget"
Cohesion: 0.07
Nodes (54): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+46 more)

### Community 7 - "package:tts_mod_vault/src/localization/app_text.dart"
Cohesion: 0.07
Nodes (20): CHANGE, getChangelog, showChangelogDialog, build, _HelpListTile, icon, onTap, showHelpDialog (+12 more)

### Community 8 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.05
Nodes (35): backups, backupToRevealProvider, isHidden, path, selection, true, Mod, isHidden (+27 more)

### Community 9 - "package:material_ui/material_ui.dart"
Cohesion: 0.11
Nodes (7): initialModsDirExists, initialSavesDirExists, build, selectedMod, mod, showUpdateUrlsDialog, main

### Community 10 - "selected_backup_view.dart"
Cohesion: 0.05
Nodes (28): ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backups, BackupsGrid, build, backup (+20 more)

### Community 11 - "library_loader.dart"
Cohesion: 0.05
Nodes (43): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+35 more)

### Community 12 - "storage.dart"
Cohesion: 0.05
Nodes (41): _appDataBox, assetViewShareKey, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, _deleteEarlierUrlChecks, deleteMod (+33 more)

### Community 13 - "bulk_actions.dart"
Cohesion: 0.07
Nodes (41): backupProvider, BackupProgressBar, backupAllMods, _backupFilename, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll (+33 more)

### Community 14 - "backup_actions.dart"
Cohesion: 0.05
Nodes (37): _askHowToImport, choiceFor, chosen, confirmed, container, context, _delete, deleteAllBackups (+29 more)

### Community 15 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.06
Nodes (23): backup, main, write, main, root, send, source, target (+15 more)

### Community 16 - "download.dart"
Cohesion: 0.05
Nodes (36): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, checkUrl, _checkUrl, _coverFrom, _coverInWorker (+28 more)

### Community 17 - "mod.dart"
Cohesion: 0.05
Nodes (35): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+27 more)

### Community 18 - "actionInProgressProvider"
Cohesion: 0.09
Nodes (31): actionInProgressProvider, backupSortAndFilterProvider, filteredBackupsProvider, matchedBackupsProvider, BackupBulkActionsMenu, build, BackupFilterButton, build (+23 more)

### Community 19 - "library_providers.dart"
Cohesion: 0.06
Nodes (30): ModsStateNotifier, changingEntriesProvider, compare, data, list, map, _ModOrder, _modOrderProvider (+22 more)

### Community 20 - "dart:io"
Cohesion: 0.07
Nodes (24): failureReason, addBackup, backups, fixture, image, main, names, main (+16 more)

### Community 21 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+24 more)

### Community 22 - "backup_state.dart"
Cohesion: 0.06
Nodes (32): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+24 more)

### Community 23 - "backup_target.dart"
Cohesion: 0.06
Nodes (33): add, any, _byJson, _entries, entryOf, file, _fileIdentity, files (+25 more)

### Community 24 - "package:tts_mod_vault/src/storage/storage_providers.dart"
Cohesion: 0.07
Nodes (18): main, error, initializeStorage, main, opened, _Directory, main, open (+10 more)

### Community 25 - "select_directories_widget_test.dart"
Cohesion: 0.06
Nodes (25): _BrokenPicker, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage (+17 more)

### Community 26 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 27 - "bulk_backup_test.dart"
Cohesion: 0.07
Nodes (22): addBackup, addMod, addSavedObject, backups, container, load, main, names (+14 more)

### Community 28 - "transfer.dart"
Cohesion: 0.06
Nodes (29): attempt, cancelToken, canContinue, _continues, downloadToFile, downloadToMemory, _first, furthest (+21 more)

### Community 29 - "settings_state.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+21 more)

### Community 30 - "backup.dart"
Cohesion: 0.08
Nodes (19): _checkingManually, child, clear, manual, start, _startup, createBackup, ref (+11 more)

### Community 31 - "modsProvider"
Cohesion: 0.11
Nodes (20): deleteAssetsProvider, existingAssetListsProvider, CleanupNotifier, showAssetContextMenu, BackupSortAndFilterNotifier, ImportBackupNotifier, BulkActionsNotifier, DownloadNotifier (+12 more)

### Community 32 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 33 - "log_test.dart"
Cohesion: 0.08
Nodes (18): build, Vault, filesToReplace, importBackupFromPath, importJson, _indexImport, _isSame, ref (+10 more)

### Community 34 - "json_file.dart"
Cohesion: 0.07
Nodes (25): _copyCreated, copyFile, _copyMode, create, created, _discard, false, full (+17 more)

### Community 35 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 36 - "grid_badge_test.dart"
Cohesion: 0.08
Nodes (12): build, items, LibraryGrid, onScroll, spacing, toReveal, build, mods (+4 more)

### Community 37 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 38 - "transfer_test.dart"
Cohesion: 0.09
Nodes (14): dio, main, main, content, dio, download, file, main (+6 more)

### Community 39 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 40 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 41 - "win32_window.cpp"
Cohesion: 0.11
Nodes (8): Win32Window::Destroy(), Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 42 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 43 - "download_dialogs_test.dart"
Cohesion: 0.09
Nodes (13): navigator, presentUpdates, presentUrlChecks, result, dioProvider, cancelAllDownloads, cancels, check (+5 more)

### Community 44 - "url_cache_test.dart"
Cohesion: 0.08
Nodes (19): addArchive, backUp, main, mod, question, root, target, container (+11 more)

### Community 45 - "log_panel.dart"
Cohesion: 0.09
Nodes (15): LogLevel, child, count, icon, isOn, isOpen, level, _LevelButton (+7 more)

### Community 46 - "selected_mod_actions_menu.dart"
Cohesion: 0.09
Nodes (18): Asset, AssetTypeEnum, asset, type, allMods, hasSharedAssets, includeShared, modEntries (+10 more)

### Community 47 - "existing_backups.dart"
Cohesion: 0.09
Nodes (22): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+14 more)

### Community 48 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 49 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (20): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, failure (+12 more)

### Community 50 - "download_end_test.dart"
Cohesion: 0.09
Nodes (18): a, current, download, events, expectEnd, fixture, load, main (+10 more)

### Community 51 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+7 more)

### Community 52 - "asset_urls.dart"
Cohesion: 0.10
Nodes (20): addRole, EntryUrls, isAssetOfType, isNext, keys, name, of, only (+12 more)

### Community 53 - "backup_providers.dart"
Cohesion: 0.10
Nodes (17): backupContentsProvider, backupSortAndFilter, BackupVersion, byPath, catalog, entries, existingBackups, filtered (+9 more)

### Community 54 - "hidden_entries.dart"
Cohesion: 0.10
Nodes (19): bytes, _Folder, forget, HiddenScan, _kept, kinds, names, read (+11 more)

### Community 55 - "asset_view_split_test.dart"
Cohesion: 0.10
Nodes (18): assetViewWidth, cardsWidth, checkScrollbar, container, desktop, drag, dragLine, getAssetViewShare (+10 more)

### Community 56 - "workshop_test.dart"
Cohesion: 0.10
Nodes (17): adapter, container, dio, endless, fields, fileBytes, fileStatus, main (+9 more)

### Community 57 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (18): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+10 more)

### Community 58 - "cleanup.dart"
Cohesion: 0.11
Nodes (16): cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, _filesOf, filesToDelete (+8 more)

### Community 59 - "unicode.dart"
Cohesion: 0.10
Nodes (14): _append, composed, _create, formC, _length, _library, location, _normalize (+6 more)

### Community 60 - "backup_thumbnail_test.dart"
Cohesion: 0.11
Nodes (12): build, GridCover, path, bytes, decodedSize, image, main, picture (+4 more)

### Community 62 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 63 - "workshop_install.dart"
Cohesion: 0.10
Nodes (17): _convertInWorker, convertWorkshopData, decodedData, _detailsUrl, _download, entries, error, InstallResult (+9 more)

### Community 64 - "log_panel_test.dart"
Cohesion: 0.11
Nodes (12): App, build, container, log, main, mods, named, open (+4 more)

### Community 65 - "asset_index.dart"
Cohesion: 0.11
Nodes (18): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+10 more)

### Community 66 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 67 - "StatelessWidget"
Cohesion: 0.11
Nodes (17): HelpTooltip, _FileFilters, _FileRow, _GroupHeader, _Message, _Title, _MissingFilesButton, _OpenImagesViewerButton (+9 more)

### Community 68 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 69 - "library_section.dart"
Cohesion: 0.15
Nodes (17): BackupNotifier, backupsSearchQueryProvider, existingBackupsProvider, selectedBackupPathsProvider, BackupsGridCard, build, BackupsListItem, build (+9 more)

### Community 70 - "bulk_actions_state.dart"
Cohesion: 0.11
Nodes (14): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+6 more)

### Community 71 - "package:path/path.dart"
Cohesion: 0.11
Nodes (12): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl, checkDocuments, documents (+4 more)

### Community 72 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 73 - "dart:convert"
Cohesion: 0.12
Nodes (9): _maxHeight, _maxWidth, _ready, render, _render, _tail, main, compare (+1 more)

### Community 74 - "created_time.dart"
Cohesion: 0.12
Nodes (11): _ask, _createdAt, createdSeconds, currentFolder, name, null, path, result (+3 more)

### Community 75 - "log_entry_row.dart"
Cohesion: 0.12
Nodes (13): build, DataFolderError, _describe, error, onRetry, LogEntry, build, entry (+5 more)

### Community 76 - "asset_index_state.dart"
Cohesion: 0.12
Nodes (14): AssetFileMap, ExistingAssetsNotifier, assetBundles, audio, empty, ExistingAssetsListsState, images, models (+6 more)

### Community 77 - "pdf_thumbnail_test.dart"
Cohesion: 0.12
Nodes (11): bundledPdfiumPath, contents, setUpPdfium, dispose, disposed, _Document, heights, main (+3 more)

### Community 78 - "backup_filename.dart"
Cohesion: 0.12
Nodes (16): also, _code, _escapable, forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, getEarlierBackupFilenames, _html (+8 more)

### Community 79 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 80 - "delete_assets_test.dart"
Cohesion: 0.12
Nodes (15): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+7 more)

### Community 81 - "backup_sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (13): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName (+5 more)

### Community 82 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (12): asset, build, cancel, _cancelled, fileName, _PlaceholderTile, renderer, result (+4 more)

### Community 83 - "url_cache.dart"
Cohesion: 0.12
Nodes (14): boxName, _change, clear, _failure, keepOnly, _keyOf, _mustClear, open (+6 more)

### Community 84 - "log_providers.dart"
Cohesion: 0.17
Nodes (13): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+5 more)

### Community 85 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (15): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, lines (+7 more)

### Community 86 - "backup_cache.dart"
Cohesion: 0.13
Nodes (12): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, _maxKeyBytes (+4 more)

### Community 87 - "asset_folder_worker_test.dart"
Cohesion: 0.13
Nodes (11): AssetFolderWorker, Extension on AssetFolderWorker, find, folder, main, port, _resolve, root (+3 more)

### Community 88 - "download_rules.dart"
Cohesion: 0.13
Nodes (14): hasByteOrderMark, host, _hostOf, _htmlTag, isExcludedDomain, isRetryableDownloadError, isWebPage, map (+6 more)

### Community 89 - "url_check_results_dialog.dart"
Cohesion: 0.13
Nodes (14): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+6 more)

### Community 90 - "asset_view_split.dart"
Cohesion: 0.15
Nodes (10): AssetViewShare, assetViewShareProvider, build, standard, assetView, AssetViewSplit, build, cards (+2 more)

### Community 91 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.14
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption (+2 more)

### Community 92 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 93 - "import_backups_dialog.dart"
Cohesion: 0.14
Nodes (11): ask, build, hasOthers, ImportBackupsDialog, importedCount, ImportOptions, label, NewerFiles (+3 more)

### Community 94 - "release_check.dart"
Cohesion: 0.14
Nodes (11): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, release, _releaseVersion, response (+3 more)

### Community 95 - "asset_deletion.dart"
Cohesion: 0.14
Nodes (12): counts, deleted, deletePlannedAssets, details, exclusive, files, hashes, _isSameContent (+4 more)

### Community 96 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 97 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 98 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 99 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 100 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 101 - "restore_test.dart"
Cohesion: 0.14
Nodes (11): archive, container, image, importer, main, mods, newer, older (+3 more)

### Community 102 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 103 - "library_identity_test.dart"
Cohesion: 0.14
Nodes (13): byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults, loadExistingAssetsLists (+5 more)

### Community 104 - "existing_backup.dart"
Cohesion: 0.15
Nodes (11): copyWith, filename, filepath, fileSize, fileSizeMB, fitsSeveral, isImported, lastModifiedTimestamp (+3 more)

### Community 105 - "Fake"
Cohesion: 0.17
Nodes (12): PdfThumbnailRenderer, BackupCache, Storage, _Storage, _Cache, _Storage, _RecordingRenderer, _FullDisk (+4 more)

### Community 106 - "String?"
Cohesion: 0.15
Nodes (10): UpdateChecks, type, fileExists, filePath, url, cancelled, copyWith, failedPaths (+2 more)

### Community 107 - "asset_lists.dart"
Cohesion: 0.15
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 108 - "List"
Cohesion: 0.15
Nodes (10): fileLabel, folderName, label, subtypes, cancelled, invalidUrls, modName, ModUrlCheckResult (+2 more)

### Community 109 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 110 - "log_panel_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, height, isOpen, levels, maxHeight, minHeight, query, _save (+4 more)

### Community 111 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 112 - "library_fixture.dart"
Cohesion: 0.17
Nodes (10): addImage, container, create, entry, file, image, library, load (+2 more)

### Community 113 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 114 - "int get"
Cohesion: 0.18
Nodes (7): _BackupCover, _change, _changes, coverChanged, CoverImage, hashCode, operator

### Community 116 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 117 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 118 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 119 - "backup_catalog_test.dart"
Cohesion: 0.18
Nodes (9): add, addMod, backups, catalog, container, _linkFolder, main, paths (+1 more)

### Community 120 - "resize_handle.dart"
Cohesion: 0.20
Nodes (7): axis, build, isEnabled, onDone, onDrag, ResizeHandle, thickness

### Community 121 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 123 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 124 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 125 - "Map"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 126 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 128 - "asset_extension.dart"
Cohesion: 0.22
Nodes (7): any, brand, filePath, getExtensionByType, _mediaExtension, start, videos

### Community 129 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): assetTypeInBackup, BackupFile, entries, name, parts, readBackupContents, size, type

### Community 130 - "bulk_update_results_dialog.dart"
Cohesion: 0.22
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 131 - "download_state.dart"
Cohesion: 0.22
Nodes (8): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, isDownloadingMods, progress, statusMessage

### Community 132 - "url_replacement_preset.dart"
Cohesion: 0.22
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 133 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 134 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 135 - "bulkActionsProvider"
Cohesion: 0.29
Nodes (8): deleteBackup, bulkActionsProvider, build, BulkActionsProgressBar, HiddenEntries, selectedModsListProvider, build, MultiSelectView

### Community 136 - "download_dialogs.dart"
Cohesion: 0.25
Nodes (6): build, confirmBackupAfterCancellation, confirmed, _DomainReachabilityResultsDialog, results, showDomainReachabilityResultsDialog

### Community 137 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 138 - "grid_card_style.dart"
Cohesion: 0.29
Nodes (5): build, gridCardDecoration, GridCardTitle, maxLines, title

### Community 139 - "package:tts_mod_vault/src/assets/asset_urls.dart"
Cohesion: 0.29
Nodes (4): FolderNames, find, main, mapOf

### Community 140 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 141 - "scrollbar_strip.dart"
Cohesion: 0.29
Nodes (5): build, child, controller, ScrollbarStrip, width

### Community 142 - "top_row.dart"
Cohesion: 0.33
Nodes (4): keep, _offset, spacing, TopRow

### Community 143 - "zip_asset_counter.dart"
Cohesion: 0.33
Nodes (3): countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 144 - "library_column.dart"
Cohesion: 0.33
Nodes (4): build, child, LibraryColumn, toolbar

### Community 145 - "settings.dart"
Cohesion: 0.33
Nodes (3): ref, resetToDefaultSettings, saveSettings

### Community 146 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 147 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 148 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 149 - "domain_reachability_result.dart"
Cohesion: 0.50
Nodes (3): domain, DomainReachabilityResult, isReachable

### Community 151 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

### Community 153 - "BulkBackupPlan"
Cohesion: 0.67
Nodes (3): BulkBackupPlan, KeepBackup, WriteBackup

## Knowledge Gaps
- **3520 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3515 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3706 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **13 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `win32_window.cpp`, `Size`, `FlutterWindow`, `flutter_window.h`, `.MessageHandler`?**
  _High betweenness centrality (0.010) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3520 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002631578947368421 - nodes in this community are weakly interconnected._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0026595744680851063 - nodes in this community are weakly interconnected._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.015267175572519083 - nodes in this community are weakly interconnected._
- **Should `library.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03207698476343224 - nodes in this community are weakly interconnected._
- **Should `download_failures_test.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.043859649122807015 - nodes in this community are weakly interconnected._
