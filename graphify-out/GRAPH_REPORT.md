# Graph Report - TTS-Mod-Vault  (2026-12-29)

## Corpus Check
- 255 files · ~146,135 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4618 nodes · 7175 edges · 152 communities (142 shown, 10 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- dart:io
- package:material_ui/material_ui.dart
- library.dart
- backup_restore.dart
- package:tts_mod_vault/src/localization/app_text.dart
- package:tts_mod_vault/src/library/mod.dart
- transfer.dart
- backups_section_test.dart
- restore_test.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- download.dart
- library_loader.dart
- bulk_actions.dart
- storage.dart
- backup_actions.dart
- HookConsumerWidget
- backup_providers.dart
- backup_target.dart
- mod.dart
- asset_file_map.dart
- actionInProgressProvider
- library_providers.dart
- modsProvider
- dart:convert
- settings_dialog.dart
- backup_state.dart
- package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart
- settings_state.dart
- download_end_test.dart
- download_failures_test.dart
- package:tts_mod_vault/src/settings/settings_providers.dart
- backup_writer.dart
- json_file.dart
- my_application.cc
- asset_folder_worker.dart
- zip_central_directory_reader.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- directories.dart
- win32_window.cpp
- transfer_test.dart
- log_entry.dart
- select_directories_widget_test.dart
- asset_index.dart
- logProvider
- workshop_test.dart
- existing_backups.dart
- single_mod_backup_dialog.dart
- graphify.py
- selected_mod_view.dart
- data_folder.dart
- asset_urls.dart
- sort_and_filter_state.dart
- cleanup.dart
- unicode.dart
- download_dialogs_test.dart
- hidden_entries.dart
- directories_state.dart
- workshop_install.dart
- delete_assets.dart
- folder_listing.dart
- AppDelegate
- bulk_actions_state.dart
- created_time.dart
- app_providers.dart
- StatelessWidget
- backup_filename.dart
- selected_backup_view.dart
- log_file.dart
- log_panel.dart
- log_providers.dart
- backup_sort_and_filter_state.dart
- pdf_thumbnail.dart
- bulk_backup_test.dart
- backup_cache.dart
- log.dart
- Fake
- backup_contents.dart
- bulkActionsProvider
- download_rules.dart
- url_check_results_dialog.dart
- utils.cpp
- import_backups_dialog.dart
- release_check.dart
- String?
- asset_deletion.dart
- backup_lookup.dart
- library_urls.dart
- library_grid.dart
- log_panel_state.dart
- confirmation.dart
- data_folder_error_test.dart
- download_by_id_result.dart
- Win32Window
- data_folder_test.dart
- existing_backup.dart
- asset_lists.dart
- delete_assets_state.dart
- asset_folder_worker_test.dart
- sidebar.dart
- List
- bulk_url_check_results_dialog.dart
- selected_mod_actions_menu.dart
- pdf_thumbnail_test.dart
- int get
- .MessageHandler
- asset_name.dart
- mod_update_result.dart
- desktop_picker.dart
- backup_sort_and_filter.dart
- FlutterWindow
- package:tts_mod_vault/src/logging/failure_reason.dart
- asset_index_state.dart
- String get
- bulk_update_results_dialog.dart
- Map
- log_entry_row.dart
- editable_list.dart
- backup_thumbnail_test.dart
- .MessageHandler
- asset_extension.dart
- download_state.dart
- url_replacement_preset.dart
- files.dart
- app.dart
- data_folder_error.dart
- startup_update.dart
- shared_asset_helpers.dart
- download_dialogs.dart
- AppLocalizations
- usual_data_folder.dart
- desktop_picker_test.dart
- url_changes_test.dart
- fixture_adapter.dart
- mod_url_check_result.dart
- import_backup_state.dart
- formatting.dart
- grid_cover_test.dart
- grid_cover.dart
- message_progress_indicator.dart
- links.dart
- domain_reachability_result.dart
- Size
- return
- PdfThumbnailRenderer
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
8. `ModsStateNotifier` - 23 edges
9. `libraryUrlsProvider` - 23 edges
10. `downloadProvider` - 21 edges

## Surprising Connections (you probably didn't know these)
- `_Downloads` --inherits--> `DownloadNotifier`  [EXTRACTED]
  test/downloads/download_dialogs_test.dart → lib/src/downloads/download.dart
- `_Settings` --inherits--> `SettingsNotifier`  [EXTRACTED]
  test/library/complete_tick_test.dart → lib/src/settings/settings.dart
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/assets/asset_index.dart
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/assets/asset_index.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart

## Import Cycles
- None detected.

## Communities (152 total, 10 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (764): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+756 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (757): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+749 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (130): add, allAssets, assetKeys, AssetRenamer, assets, _assetUrlRegex, _asShown, before (+122 more)

### Community 3 - "dart:io"
Cohesion: 0.03
Nodes (61): main, bundledPdfiumPath, contents, setUpPdfium, main, open, putAll, root (+53 more)

### Community 4 - "package:material_ui/material_ui.dart"
Cohesion: 0.06
Nodes (25): darkTheme, build, ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backup, backup (+17 more)

### Community 5 - "library.dart"
Cohesion: 0.04
Nodes (54): startCleanup, getModsSharingAsset, _plan, _resetState, updateUrlPrefixesAllMods, checkAllModAndSaveDomains, _scan, addSingleMod (+46 more)

### Community 6 - "backup_restore.dart"
Cohesion: 0.04
Nodes (55): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, backupName, checked, cover (+47 more)

### Community 7 - "package:tts_mod_vault/src/localization/app_text.dart"
Cohesion: 0.07
Nodes (18): CHANGE, getChangelog, showChangelogDialog, latestVersion, result, showDownloadLatestVersionDialog, asset, showBackupContextMenu (+10 more)

### Community 8 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.04
Nodes (40): isHidden, mod, modToRevealProvider, true, build, bundle, container, deleteUnshared (+32 more)

### Community 9 - "transfer.dart"
Cohesion: 0.04
Nodes (41): attempt, cancelToken, canContinue, _continues, downloadToFile, downloadToMemory, _first, furthest (+33 more)

### Community 10 - "backups_section_test.dart"
Cohesion: 0.05
Nodes (30): backups, BackupsGrid, build, backups, BackupsList, build, backups, backupToRevealProvider (+22 more)

### Community 11 - "restore_test.dart"
Cohesion: 0.05
Nodes (28): createBackup, ref, _resolveSources, _runWriter, backup, main, write, main (+20 more)

### Community 12 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.05
Nodes (36): Asset, AssetTypeEnum, asset, type, asset, assetType, mod, showReplaceUrlDialog (+28 more)

### Community 13 - "download.dart"
Cohesion: 0.05
Nodes (38): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, checkUrl, _checkUrl, _coverFrom, _coverInWorker (+30 more)

### Community 14 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 15 - "bulk_actions.dart"
Cohesion: 0.07
Nodes (40): backupProvider, importBackupProvider, BackupProgressBar, backupAllMods, _backupFilename, BulkActionsNotifier, _cancelAllBackups, cancelBulkAction (+32 more)

### Community 16 - "storage.dart"
Cohesion: 0.05
Nodes (38): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, _deleteEarlierUrlChecks, deleteMod, deleteModInvalidUrls (+30 more)

### Community 17 - "backup_actions.dart"
Cohesion: 0.05
Nodes (37): _askHowToImport, choiceFor, chosen, confirmed, container, context, _delete, deleteAllBackups (+29 more)

### Community 18 - "HookConsumerWidget"
Cohesion: 0.11
Nodes (37): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+29 more)

### Community 19 - "backup_providers.dart"
Cohesion: 0.07
Nodes (33): BackupNotifier, backupContentsProvider, backupSortAndFilter, backupsSearchQueryProvider, BackupVersion, byPath, catalog, entries (+25 more)

### Community 20 - "backup_target.dart"
Cohesion: 0.06
Nodes (36): add, any, BulkBackupPlan, _byJson, _entries, entryOf, file, _fileIdentity (+28 more)

### Community 21 - "mod.dart"
Cohesion: 0.05
Nodes (35): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+27 more)

### Community 22 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (33): add, _added, AssetFileMap, _bytes, _candidate, containsKey, _current, empty (+25 more)

### Community 23 - "actionInProgressProvider"
Cohesion: 0.09
Nodes (31): actionInProgressProvider, backupSortAndFilterProvider, filteredBackupsProvider, matchedBackupsProvider, BackupBulkActionsMenu, build, BackupFilterButton, build (+23 more)

### Community 24 - "library_providers.dart"
Cohesion: 0.06
Nodes (30): ModsStateNotifier, changingEntriesProvider, compare, data, list, map, _ModOrder, _modOrderProvider (+22 more)

### Community 25 - "modsProvider"
Cohesion: 0.10
Nodes (32): deleteAssetsProvider, existingAssetListsProvider, CleanupNotifier, showAssetContextMenu, build, ImagesViewerGridCard, build, ImagesViewerPage (+24 more)

### Community 26 - "dart:convert"
Cohesion: 0.07
Nodes (18): FolderNames, _maxHeight, _maxWidth, _ready, render, _render, _tail, find (+10 more)

### Community 27 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 28 - "backup_state.dart"
Cohesion: 0.06
Nodes (31): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+23 more)

### Community 29 - "package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart"
Cohesion: 0.09
Nodes (16): bulkActionLimited, addBackup, backups, fixture, image, main, names, main (+8 more)

### Community 30 - "settings_state.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+21 more)

### Community 31 - "download_end_test.dart"
Cohesion: 0.08
Nodes (14): Mod, selectedMod, build, mods, main, a, current, download (+6 more)

### Community 32 - "download_failures_test.dart"
Cohesion: 0.07
Nodes (20): build, Vault, filesToReplace, importBackupFromPath, importJson, _indexImport, _isSame, ref (+12 more)

### Community 33 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.08
Nodes (3): initialModsDirExists, initialSavesDirExists, build

### Community 34 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 35 - "json_file.dart"
Cohesion: 0.07
Nodes (25): _copyCreated, copyFile, _copyMode, create, created, _discard, false, full (+17 more)

### Community 36 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 37 - "asset_folder_worker.dart"
Cohesion: 0.08
Nodes (23): add, AssetFolderResult, AssetFolderWorker, cancel, _cancelled, _countAssets, existing, _fail (+15 more)

### Community 38 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 39 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 40 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 41 - "directories.dart"
Cohesion: 0.09
Nodes (16): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+8 more)

### Community 42 - "win32_window.cpp"
Cohesion: 0.11
Nodes (8): Win32Window::Destroy(), Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 43 - "transfer_test.dart"
Cohesion: 0.09
Nodes (14): failureReason, dio, main, content, dio, download, file, main (+6 more)

### Community 44 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 45 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (20): _BrokenPicker, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage (+12 more)

### Community 46 - "asset_index.dart"
Cohesion: 0.09
Nodes (23): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+15 more)

### Community 47 - "logProvider"
Cohesion: 0.12
Nodes (23): DeleteAssetsNotifier, _listAgain, _logDeleted, scanModAssets, _planBackup, logFailedRenames, _logLoaded, _renameBackup (+15 more)

### Community 48 - "workshop_test.dart"
Cohesion: 0.08
Nodes (17): adapter, container, dio, endless, fields, fileBytes, fileStatus, main (+9 more)

### Community 49 - "existing_backups.dart"
Cohesion: 0.09
Nodes (22): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+14 more)

### Community 50 - "single_mod_backup_dialog.dart"
Cohesion: 0.09
Nodes (16): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+8 more)

### Community 51 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 52 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+7 more)

### Community 53 - "data_folder.dart"
Cohesion: 0.10
Nodes (19): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataInUse, _expectSame (+11 more)

### Community 54 - "asset_urls.dart"
Cohesion: 0.10
Nodes (20): addRole, EntryUrls, isAssetOfType, isNext, keys, name, of, only (+12 more)

### Community 55 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (18): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+10 more)

### Community 56 - "cleanup.dart"
Cohesion: 0.11
Nodes (16): cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, _filesOf, filesToDelete (+8 more)

### Community 57 - "unicode.dart"
Cohesion: 0.10
Nodes (14): _append, composed, _create, formC, _length, _library, location, _normalize (+6 more)

### Community 58 - "download_dialogs_test.dart"
Cohesion: 0.11
Nodes (13): navigator, presentUpdates, presentUrlChecks, result, dioProvider, cancelAllDownloads, cancels, check (+5 more)

### Community 59 - "hidden_entries.dart"
Cohesion: 0.10
Nodes (18): bytes, _Folder, forget, _kept, kinds, names, read, ReadEntry (+10 more)

### Community 60 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 61 - "workshop_install.dart"
Cohesion: 0.10
Nodes (17): _convertInWorker, convertWorkshopData, decodedData, _detailsUrl, _download, entries, error, InstallResult (+9 more)

### Community 62 - "delete_assets.dart"
Cohesion: 0.11
Nodes (16): _addAll, _both, build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic (+8 more)

### Community 63 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 64 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 65 - "bulk_actions_state.dart"
Cohesion: 0.11
Nodes (14): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+6 more)

### Community 66 - "created_time.dart"
Cohesion: 0.12
Nodes (11): _ask, _createdAt, createdSeconds, currentFolder, name, null, path, result (+3 more)

### Community 67 - "app_providers.dart"
Cohesion: 0.12
Nodes (9): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, isChangingEntry, modsAsyncValue (+1 more)

### Community 68 - "StatelessWidget"
Cohesion: 0.12
Nodes (15): HelpTooltip, _GroupHeader, _Message, _MissingFilesButton, _OpenImagesViewerButton, _LevelButton, _ToolButton, WithLogPanel (+7 more)

### Community 69 - "backup_filename.dart"
Cohesion: 0.12
Nodes (16): also, _code, _escapable, forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, getEarlierBackupFilenames, _html (+8 more)

### Community 70 - "selected_backup_view.dart"
Cohesion: 0.12
Nodes (14): backup, backups, file, _FileFilters, _FileRow, files, onSearch, onSelected (+6 more)

### Community 71 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 72 - "log_panel.dart"
Cohesion: 0.12
Nodes (13): child, count, icon, isOn, isOpen, level, onDone, onDrag (+5 more)

### Community 73 - "log_providers.dart"
Cohesion: 0.12
Nodes (9): LogLevel, entries, folder, levels, query, text, color, icon (+1 more)

### Community 74 - "backup_sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (13): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName (+5 more)

### Community 75 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (12): asset, build, cancel, _cancelled, fileName, _PlaceholderTile, renderer, result (+4 more)

### Community 76 - "bulk_backup_test.dart"
Cohesion: 0.12
Nodes (15): addBackup, addMod, addSavedObject, backups, container, load, main, names (+7 more)

### Community 77 - "backup_cache.dart"
Cohesion: 0.13
Nodes (12): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, _maxKeyBytes (+4 more)

### Community 78 - "log.dart"
Cohesion: 0.13
Nodes (13): build, clear, counts, _dropped, entries, error, info, markSeen (+5 more)

### Community 79 - "Fake"
Cohesion: 0.14
Nodes (13): BackupCache, DataFolder, Storage, _Folder, _Storage, _Cache, _Directory, _Storage (+5 more)

### Community 80 - "backup_contents.dart"
Cohesion: 0.13
Nodes (11): assetTypeInBackup, BackupFile, entries, name, parts, readBackupContents, size, type (+3 more)

### Community 81 - "bulkActionsProvider"
Cohesion: 0.15
Nodes (12): deleteBackup, bulkActionsProvider, _BulkActionsDropDownButton, build, BulkActionsProgressBar, HiddenEntries, filteredModsProvider, selectedModsListProvider (+4 more)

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

### Community 87 - "String?"
Cohesion: 0.14
Nodes (11): UpdateChecks, type, fileExists, filePath, url, CleanUpState, CleanUpStatusEnum, copyWith (+3 more)

### Community 88 - "asset_deletion.dart"
Cohesion: 0.14
Nodes (12): counts, deleted, deletePlannedAssets, details, exclusive, files, hashes, _isSameContent (+4 more)

### Community 89 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 90 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 91 - "library_grid.dart"
Cohesion: 0.14
Nodes (8): build, items, LibraryGrid, onScroll, toReveal, build, mods, ModsList

### Community 92 - "log_panel_state.dart"
Cohesion: 0.14
Nodes (12): copyWith, height, isOpen, levels, maxHeight, minHeight, query, _save (+4 more)

### Community 93 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 94 - "data_folder_error_test.dart"
Cohesion: 0.15
Nodes (9): emptyError, error, initializeStorage, main, opened, path, prepare, startEmpty (+1 more)

### Community 95 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 96 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 97 - "data_folder_test.dart"
Cohesion: 0.14
Nodes (12): contents, current, expectEverything, folder, lock, main, makeEarlier, old (+4 more)

### Community 98 - "existing_backup.dart"
Cohesion: 0.15
Nodes (11): copyWith, filename, filepath, fileSize, fileSizeMB, fitsSeveral, isImported, lastModifiedTimestamp (+3 more)

### Community 99 - "asset_lists.dart"
Cohesion: 0.15
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 100 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 101 - "asset_folder_worker_test.dart"
Cohesion: 0.15
Nodes (9): find, folder, main, port, _resolve, root, show, summarize (+1 more)

### Community 102 - "sidebar.dart"
Cohesion: 0.17
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 103 - "List"
Cohesion: 0.17
Nodes (8): fileLabel, folderName, label, subtypes, build, child, LibraryColumn, toolbar

### Community 104 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 105 - "selected_mod_actions_menu.dart"
Cohesion: 0.17
Nodes (10): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+2 more)

### Community 106 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 107 - "int get"
Cohesion: 0.18
Nodes (7): _BackupCover, _change, _changes, coverChanged, CoverImage, hashCode, operator

### Community 109 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 110 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 111 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 112 - "backup_sort_and_filter.dart"
Cohesion: 0.20
Nodes (8): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption

### Community 113 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 115 - "package:tts_mod_vault/src/logging/failure_reason.dart"
Cohesion: 0.20
Nodes (6): build, _HelpListTile, icon, onTap, showHelpDialog, title

### Community 116 - "asset_index_state.dart"
Cohesion: 0.20
Nodes (8): assetBundles, audio, empty, images, models, ofType, pdf, withType

### Community 117 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 118 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 119 - "Map"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 120 - "log_entry_row.dart"
Cohesion: 0.20
Nodes (8): LogEntry, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod, onToggle

### Community 121 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 122 - "backup_thumbnail_test.dart"
Cohesion: 0.20
Nodes (8): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover

### Community 124 - "asset_extension.dart"
Cohesion: 0.22
Nodes (7): any, brand, filePath, getExtensionByType, _mediaExtension, start, videos

### Community 125 - "download_state.dart"
Cohesion: 0.22
Nodes (8): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, isDownloadingMods, progress, statusMessage

### Community 126 - "url_replacement_preset.dart"
Cohesion: 0.22
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 127 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 129 - "data_folder_error.dart"
Cohesion: 0.25
Nodes (6): build, DataFolderError, _describe, error, onRetry, onStartWithout

### Community 130 - "startup_update.dart"
Cohesion: 0.25
Nodes (6): _checkingManually, child, clear, manual, start, _startup

### Community 131 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 132 - "download_dialogs.dart"
Cohesion: 0.25
Nodes (6): build, confirmBackupAfterCancellation, confirmed, _DomainReachabilityResultsDialog, results, showDomainReachabilityResultsDialog

### Community 133 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 134 - "usual_data_folder.dart"
Cohesion: 0.25
Nodes (6): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder

### Community 135 - "desktop_picker_test.dart"
Cohesion: 0.25
Nodes (5): initialFolder, main, pickDirectory, picker, selection

### Community 136 - "url_changes_test.dart"
Cohesion: 0.25
Nodes (6): fixture, from, main, old, renamed, to

### Community 137 - "fixture_adapter.dart"
Cohesion: 0.29
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 138 - "mod_url_check_result.dart"
Cohesion: 0.29
Nodes (6): cancelled, invalidUrls, modName, ModUrlCheckResult, uncheckedUrls, unreachableDomains

### Community 139 - "import_backup_state.dart"
Cohesion: 0.33
Nodes (5): cancelled, copyWith, failedPaths, ImportBackupState, unindexedPath

### Community 140 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 142 - "grid_cover.dart"
Cohesion: 0.40
Nodes (3): build, GridCover, path

### Community 143 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 144 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 145 - "domain_reachability_result.dart"
Cohesion: 0.50
Nodes (3): domain, DomainReachabilityResult, isReachable

### Community 146 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **3497 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3492 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3680 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **10 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `win32_window.cpp`, `FlutterWindow`, `flutter_window.h`, `Size`, `.MessageHandler`?**
  _High betweenness centrality (0.016) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3497 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002607561929595828 - nodes in this community are weakly interconnected._
- **Why does `FlutterWindow` connect `FlutterWindow` to `Win32Window`, `flutter_window.h`, `.MessageHandler`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002635046113306983 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `modsProvider` to `directories.dart`, `settings_dialog.dart`, `directories_state.dart`, `library.dart`?**
  _High betweenness centrality (0.004) - this node is a cross-community bridge._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.015267175572519083 - nodes in this community are weakly interconnected._
