# Graph Report - TTS-Mod-Vault  (2026-12-27)

## Corpus Check
- 250 files · ~145,071 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4609 nodes · 7121 edges · 151 communities (142 shown, 9 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- library.dart
- backup_restore.dart
- package:hooks_riverpod/hooks_riverpod.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- delete_assets_test.dart
- settingsProvider
- package:tts_mod_vault/src/localization/app_text.dart
- restore_test.dart
- library_loader.dart
- backups_section_test.dart
- backup_actions.dart
- actionInProgressProvider
- download.dart
- bulk_actions.dart
- data_folder_test.dart
- storage.dart
- backup_target.dart
- mod.dart
- data_folder.dart
- existing_backups.dart
- package:tts_mod_vault/src/library/mod.dart
- asset_file_map.dart
- settings_dialog.dart
- backup_state.dart
- library_identity_test.dart
- selected_backup_view.dart
- transfer.dart
- backup_catalog_test.dart
- package:flutter_hooks/flutter_hooks.dart
- modsProvider
- settings_state.dart
- bulk_backup_test.dart
- earlier_names_test.dart
- cleanup.dart
- backup_writer.dart
- json_file.dart
- log_entry.dart
- my_application.cc
- zip_central_directory_reader.dart
- library_providers.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- select_directories_widget_test.dart
- asset_index.dart
- win32_window.cpp
- graphify.py
- HookConsumerWidget
- asset_folder_worker.dart
- library_fixture.dart
- selected_mod_view.dart
- transfer_test.dart
- FlutterWindow
- dart:io
- asset_folder_worker_test.dart
- asset_urls.dart
- backup_providers.dart
- workshop_test.dart
- sort_and_filter_state.dart
- download_dialogs_test.dart
- unicode.dart
- asset_deletion.dart
- mods_page.dart
- hidden_entries.dart
- directories_state.dart
- workshop_install.dart
- backup_thumbnail_test.dart
- delete_assets.dart
- folder_listing.dart
- StatelessWidget
- AppDelegate
- download_validation_dialog.dart
- log_entry_row.dart
- log_panel.dart
- log_panel_test.dart
- log.dart
- package:flutter_test/flutter_test.dart
- created_time.dart
- backup_filename.dart
- bulk_actions_state.dart
- log_file.dart
- bulk_failure_test.dart
- download_failures_test.dart
- backup_sort_and_filter_state.dart
- pdf_thumbnail.dart
- log_providers.dart
- Win32Window
- backup_cache.dart
- String?
- bulkActionsProvider
- download_rules.dart
- url_check_results_dialog.dart
- utils.cpp
- asset_lists.dart
- release_check.dart
- backup_lookup.dart
- library_urls.dart
- directories.dart
- confirmation.dart
- download_by_id_result.dart
- import_backups_dialog.dart
- delete_assets_state.dart
- mods_grid.dart
- pdf_thumbnail_renderer.dart
- sidebar.dart
- asset_index_state.dart
- List
- existing_backup.dart
- bulk_url_check_results_dialog.dart
- pdf_thumbnail_test.dart
- download_validation_result.dart
- custom_tooltip.dart
- int get
- asset_name.dart
- mod_update_result.dart
- settings.dart
- desktop_picker.dart
- help_dialog.dart
- String get
- bulk_update_results_dialog.dart
- Map
- editable_list.dart
- .MessageHandler
- asset_extension.dart
- backup_contents.dart
- bulk_results.dart
- download_state.dart
- url_replacement_preset.dart
- files.dart
- startup_update.dart
- app.dart
- shared_asset_helpers.dart
- AppLocalizations
- desktop_picker_test.dart
- cleanup_state.dart
- mod_url_check_result.dart
- zip_asset_counter.dart
- formatting.dart
- return
- message_progress_indicator.dart
- FilePickerPlatform
- links.dart
- asset_extension_test.dart
- Size
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh
- SendPort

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

## Communities (151 total, 9 thin omitted)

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
Nodes (67): startCleanup, DeleteAssetsNotifier, deleteSingleAsset, getModsSharingAsset, _listAgain, _plan, scanModAssets, _planBackup (+59 more)

### Community 4 - "backup_restore.dart"
Cohesion: 0.04
Nodes (55): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, backupName, checked, cover (+47 more)

### Community 5 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.08
Nodes (11): initialModsDirExists, initialSavesDirExists, darkTheme, ClickablePopupMenuItem, showSnackBar, snackBar, main, main (+3 more)

### Community 6 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.08
Nodes (17): latestVersion, result, showDownloadLatestVersionDialog, Asset, AssetTypeEnum, asset, type, asset (+9 more)

### Community 7 - "delete_assets_test.dart"
Cohesion: 0.05
Nodes (34): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+26 more)

### Community 8 - "settingsProvider"
Cohesion: 0.09
Nodes (40): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+32 more)

### Community 9 - "package:tts_mod_vault/src/localization/app_text.dart"
Cohesion: 0.08
Nodes (20): CHANGE, getChangelog, showChangelogDialog, createBackup, ref, _resolveSources, _runWriter, BackupLocationChoice (+12 more)

### Community 10 - "restore_test.dart"
Cohesion: 0.05
Nodes (28): backup, main, write, main, root, send, source, target (+20 more)

### Community 11 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 12 - "backups_section_test.dart"
Cohesion: 0.06
Nodes (29): backups, BackupsGrid, build, crossAxisCount, _Grid, backups, BackupsList, build (+21 more)

### Community 13 - "backup_actions.dart"
Cohesion: 0.05
Nodes (37): _askHowToImport, choiceFor, chosen, confirmed, container, context, _delete, deleteAllBackups (+29 more)

### Community 14 - "actionInProgressProvider"
Cohesion: 0.08
Nodes (35): actionInProgressProvider, backupSortAndFilterProvider, backupsSearchQueryProvider, filteredBackupsProvider, matchedBackupsProvider, ExistingBackupsStateNotifier, _publish, BackupBulkActionsMenu (+27 more)

### Community 15 - "download.dart"
Cohesion: 0.05
Nodes (37): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, checkUrl, _checkUrl, _coverFrom, _coverInWorker (+29 more)

### Community 16 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (37): backupProvider, build, backupAllMods, _backupFilename, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll (+29 more)

### Community 17 - "data_folder_test.dart"
Cohesion: 0.06
Nodes (29): DataFolder, checkDocuments, documents, folder, _name, supportFolder, usualDataFolder, emptyError (+21 more)

### Community 18 - "storage.dart"
Cohesion: 0.05
Nodes (36): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteMod, deleteModInvalidUrls, _entryMigrationKey (+28 more)

### Community 19 - "backup_target.dart"
Cohesion: 0.06
Nodes (36): add, any, BulkBackupPlan, _byJson, _entries, entryOf, file, _fileIdentity (+28 more)

### Community 20 - "mod.dart"
Cohesion: 0.06
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 21 - "data_folder.dart"
Cohesion: 0.06
Nodes (31): copyWith, height, isOpen, levels, maxHeight, minHeight, query, _save (+23 more)

### Community 22 - "existing_backups.dart"
Cohesion: 0.06
Nodes (27): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption (+19 more)

### Community 23 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.07
Nodes (21): Mod, isHidden, mod, modToRevealProvider, true, allMods, hasSharedAssets, includeShared (+13 more)

### Community 24 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 25 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+20 more)

### Community 26 - "backup_state.dart"
Cohesion: 0.06
Nodes (31): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+23 more)

### Community 27 - "library_identity_test.dart"
Cohesion: 0.07
Nodes (26): Storage, _Storage, _Directory, _Storage, byPath, clearAllModData, container, failClear (+18 more)

### Community 28 - "selected_backup_view.dart"
Cohesion: 0.07
Nodes (22): ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backup, backup, hashCode, loadImage (+14 more)

### Community 29 - "transfer.dart"
Cohesion: 0.06
Nodes (29): attempt, cancelToken, canContinue, _continues, downloadToFile, downloadToMemory, _first, furthest (+21 more)

### Community 30 - "backup_catalog_test.dart"
Cohesion: 0.07
Nodes (22): BackupCache, _Cache, _FullDisk, main, open, putAll, root, add (+14 more)

### Community 31 - "package:flutter_hooks/flutter_hooks.dart"
Cohesion: 0.10
Nodes (11): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, isChangingEntry, modsAsyncValue (+3 more)

### Community 32 - "modsProvider"
Cohesion: 0.11
Nodes (28): deleteAssetsProvider, existingAssetListsProvider, CleanupNotifier, showAssetContextMenu, BackupSortAndFilterNotifier, ImportBackupNotifier, BulkActionsNotifier, DownloadNotifier (+20 more)

### Community 33 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 34 - "bulk_backup_test.dart"
Cohesion: 0.07
Nodes (20): main, addBackup, addMod, addSavedObject, backups, container, load, main (+12 more)

### Community 35 - "earlier_names_test.dart"
Cohesion: 0.07
Nodes (23): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+15 more)

### Community 36 - "cleanup.dart"
Cohesion: 0.08
Nodes (20): FolderNames, cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, _filesOf (+12 more)

### Community 37 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 38 - "json_file.dart"
Cohesion: 0.07
Nodes (25): _copyCreated, copyFile, _copyMode, create, created, _discard, false, full (+17 more)

### Community 39 - "log_entry.dart"
Cohesion: 0.08
Nodes (22): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+14 more)

### Community 40 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 41 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 42 - "library_providers.dart"
Cohesion: 0.08
Nodes (22): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+14 more)

### Community 43 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 44 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 45 - "select_directories_widget_test.dart"
Cohesion: 0.08
Nodes (18): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+10 more)

### Community 46 - "asset_index.dart"
Cohesion: 0.09
Nodes (23): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+15 more)

### Community 47 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 48 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 49 - "HookConsumerWidget"
Cohesion: 0.12
Nodes (21): selectedUrlProvider, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage, PdfThumbnail (+13 more)

### Community 50 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (20): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, failure (+12 more)

### Community 51 - "library_fixture.dart"
Cohesion: 0.09
Nodes (16): filesToReplace, importBackupFromPath, importJson, _indexImport, _isSame, ref, addImage, container (+8 more)

### Community 52 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+7 more)

### Community 53 - "transfer_test.dart"
Cohesion: 0.10
Nodes (13): dio, main, content, dio, download, file, main, ranges (+5 more)

### Community 54 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 55 - "dart:io"
Cohesion: 0.10
Nodes (15): bundledPdfiumPath, contents, setUpPdfium, failureReason, main, backups, container, entries (+7 more)

### Community 56 - "asset_folder_worker_test.dart"
Cohesion: 0.10
Nodes (11): AssetFolderWorker, find, folder, main, port, Extension on AssetFolderWorker, _resolve, root (+3 more)

### Community 57 - "asset_urls.dart"
Cohesion: 0.10
Nodes (20): addRole, EntryUrls, isAssetOfType, isNext, keys, name, of, only (+12 more)

### Community 58 - "backup_providers.dart"
Cohesion: 0.10
Nodes (17): backupContentsProvider, backupSortAndFilter, BackupVersion, byPath, catalog, entries, existingBackups, filtered (+9 more)

### Community 59 - "workshop_test.dart"
Cohesion: 0.10
Nodes (17): adapter, container, dio, endless, fields, fileBytes, fileStatus, main (+9 more)

### Community 60 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (18): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+10 more)

### Community 61 - "download_dialogs_test.dart"
Cohesion: 0.12
Nodes (9): BulkResult, main, cancelAllDownloads, cancels, check, checkAllModAndSaveDomains, _Downloads, show (+1 more)

### Community 62 - "unicode.dart"
Cohesion: 0.10
Nodes (14): _append, composed, _create, formC, _length, _library, location, _normalize (+6 more)

### Community 63 - "asset_deletion.dart"
Cohesion: 0.10
Nodes (14): build, Vault, counts, deleted, deletePlannedAssets, details, exclusive, files (+6 more)

### Community 65 - "hidden_entries.dart"
Cohesion: 0.10
Nodes (18): bytes, _Folder, forget, _kept, kinds, names, read, ReadEntry (+10 more)

### Community 66 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 67 - "workshop_install.dart"
Cohesion: 0.10
Nodes (17): _convertInWorker, convertWorkshopData, decodedData, _detailsUrl, _download, entries, error, InstallResult (+9 more)

### Community 68 - "backup_thumbnail_test.dart"
Cohesion: 0.11
Nodes (12): build, GridCover, path, bytes, decodedSize, image, main, picture (+4 more)

### Community 69 - "delete_assets.dart"
Cohesion: 0.11
Nodes (16): _addAll, _both, build, deleteModAssets, deleteModAssetsAfterBackup, executeDelete, getModsSharingAssetStatic, _hidden (+8 more)

### Community 70 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 71 - "StatelessWidget"
Cohesion: 0.11
Nodes (17): HelpTooltip, _FileFilters, _FileRow, _GroupHeader, _Message, _Title, _MissingFilesButton, _OpenImagesViewerButton (+9 more)

### Community 72 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 73 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 74 - "log_entry_row.dart"
Cohesion: 0.11
Nodes (14): build, DataFolderError, _describe, error, onRetry, onStartWithout, LogEntry, build (+6 more)

### Community 75 - "log_panel.dart"
Cohesion: 0.11
Nodes (14): child, count, icon, isOn, isOpen, level, onDone, onDrag (+6 more)

### Community 76 - "log_panel_test.dart"
Cohesion: 0.12
Nodes (12): color, icon, container, log, main, mods, named, open (+4 more)

### Community 77 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 78 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.14
Nodes (9): main, compare, main, fixture, from, main, old, renamed (+1 more)

### Community 79 - "created_time.dart"
Cohesion: 0.12
Nodes (11): _ask, _createdAt, createdSeconds, currentFolder, name, null, path, result (+3 more)

### Community 80 - "backup_filename.dart"
Cohesion: 0.12
Nodes (16): also, _code, _escapable, forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, getEarlierBackupFilenames, _html (+8 more)

### Community 81 - "bulk_actions_state.dart"
Cohesion: 0.12
Nodes (13): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, deleteAllAssets (+5 more)

### Community 82 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 83 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (16): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, _Library (+8 more)

### Community 84 - "download_failures_test.dart"
Cohesion: 0.12
Nodes (13): adapter, addMod, asked, container, download, fetch, files, images (+5 more)

### Community 85 - "backup_sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (13): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName (+5 more)

### Community 86 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (12): asset, build, cancel, _cancelled, fileName, _PlaceholderTile, renderer, result (+4 more)

### Community 87 - "log_providers.dart"
Cohesion: 0.17
Nodes (13): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+5 more)

### Community 88 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 89 - "backup_cache.dart"
Cohesion: 0.13
Nodes (12): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, _maxKeyBytes (+4 more)

### Community 90 - "String?"
Cohesion: 0.13
Nodes (10): UpdateChecks, type, fileExists, filePath, url, cancelled, copyWith, failedPaths (+2 more)

### Community 91 - "bulkActionsProvider"
Cohesion: 0.15
Nodes (12): deleteBackup, bulkActionsProvider, _BulkActionsDropDownButton, build, BulkActionsProgressBar, HiddenEntries, filteredModsProvider, selectedModsListProvider (+4 more)

### Community 92 - "download_rules.dart"
Cohesion: 0.13
Nodes (14): hasByteOrderMark, host, _hostOf, _htmlTag, isExcludedDomain, isRetryableDownloadError, isWebPage, map (+6 more)

### Community 93 - "url_check_results_dialog.dart"
Cohesion: 0.13
Nodes (14): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+6 more)

### Community 94 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 95 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 96 - "release_check.dart"
Cohesion: 0.14
Nodes (11): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, release, _releaseVersion, response (+3 more)

### Community 97 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 98 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 99 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 100 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 101 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 102 - "import_backups_dialog.dart"
Cohesion: 0.15
Nodes (10): ask, build, hasOthers, ImportBackupsDialog, importedCount, ImportOptions, label, NewerFiles (+2 more)

### Community 103 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 104 - "mods_grid.dart"
Cohesion: 0.15
Nodes (8): build, crossAxisCount, _Grid, mods, ModsGrid, build, mods, ModsList

### Community 105 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.17
Nodes (8): _maxHeight, _maxWidth, PdfThumbnailRenderer, _ready, render, _render, _tail, _RecordingRenderer

### Community 106 - "sidebar.dart"
Cohesion: 0.17
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 107 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (9): AssetFileMap, assetBundles, audio, empty, images, models, ofType, pdf (+1 more)

### Community 108 - "List"
Cohesion: 0.17
Nodes (8): fileLabel, folderName, label, subtypes, build, child, LibraryColumn, toolbar

### Community 109 - "existing_backup.dart"
Cohesion: 0.17
Nodes (11): copyWith, filename, filepath, fileSize, fileSizeMB, fitsSeveral, isImported, lastModifiedTimestamp (+3 more)

### Community 110 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 111 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 112 - "download_validation_result.dart"
Cohesion: 0.18
Nodes (9): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, uncheckedUrls (+1 more)

### Community 113 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 114 - "int get"
Cohesion: 0.18
Nodes (7): _BackupCover, _change, _changes, coverChanged, CoverImage, hashCode, operator

### Community 115 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 116 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 117 - "settings.dart"
Cohesion: 0.20
Nodes (3): ref, resetToDefaultSettings, saveSettings

### Community 118 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 119 - "help_dialog.dart"
Cohesion: 0.20
Nodes (6): build, _HelpListTile, icon, onTap, showHelpDialog, title

### Community 120 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 121 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 122 - "Map"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 123 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 125 - "asset_extension.dart"
Cohesion: 0.22
Nodes (7): any, brand, filePath, getExtensionByType, _mediaExtension, start, videos

### Community 126 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): assetTypeInBackup, BackupFile, entries, name, parts, readBackupContents, size, type

### Community 127 - "bulk_results.dart"
Cohesion: 0.22
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 128 - "download_state.dart"
Cohesion: 0.22
Nodes (8): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, isDownloadingMods, progress, statusMessage

### Community 129 - "url_replacement_preset.dart"
Cohesion: 0.22
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 130 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 132 - "startup_update.dart"
Cohesion: 0.25
Nodes (6): _checkingManually, child, clear, manual, start, _startup

### Community 134 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 135 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 136 - "desktop_picker_test.dart"
Cohesion: 0.25
Nodes (5): initialFolder, main, pickDirectory, picker, selection

### Community 137 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 138 - "mod_url_check_result.dart"
Cohesion: 0.29
Nodes (6): cancelled, invalidUrls, modName, ModUrlCheckResult, uncheckedUrls, unreachableDomains

### Community 139 - "zip_asset_counter.dart"
Cohesion: 0.33
Nodes (3): countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 140 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 141 - "return"
Cohesion: 0.40
Nodes (3): dio, dioProvider, main

### Community 142 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 143 - "FilePickerPlatform"
Cohesion: 0.50
Nodes (3): _BrokenPicker, _Picker, _FolderPicker

### Community 144 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 146 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **3495 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3490 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3681 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **9 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `flutter_window.h`, `win32_window.cpp`, `Size`, `FlutterWindow`, `.MessageHandler`?**
  _High betweenness centrality (0.007) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3495 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002583979328165375 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `modsProvider` to `library.dart`, `settings_dialog.dart`, `directories_state.dart`, `directories.dart`?**
  _High betweenness centrality (0.004) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0026109660574412533 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `modsProvider`?**
  _High betweenness centrality (0.004) - this node is a cross-community bridge._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.015267175572519083 - nodes in this community are weakly interconnected._
