# Graph Report - TTS-Mod-Vault  (2026-12-26)

## Corpus Check
- 237 files · ~124,789 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4284 nodes · 6577 edges · 142 communities (133 shown, 9 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- package:material_ui/material_ui.dart
- backup_restore.dart
- selected_mod_view.dart
- backup_actions.dart
- library.dart
- select_directories_widget_test.dart
- package:tts_mod_vault/src/localization/app_text.dart
- library_loader.dart
- backup_providers.dart
- storage.dart
- directoriesProvider
- restore_test.dart
- package:path/path.dart
- log_test.dart
- bulk_actions.dart
- mod.dart
- download.dart
- package:tts_mod_vault/src/library/mod.dart
- modsProvider
- folder_listing.dart
- settings_dialog.dart
- asset_file_map.dart
- actionInProgressProvider
- backup_state.dart
- data_folder_error_test.dart
- workshop_test.dart
- mod_context_menu.dart
- settings_state.dart
- backup.dart
- pdf_thumbnail_test.dart
- backup_writer.dart
- my_application.cc
- bulk_backup_test.dart
- zip_central_directory_reader.dart
- library_providers.dart
- HookConsumerWidget
- mods_page.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- win32_window.cpp
- dart:io
- log_entry.dart
- help_dialog.dart
- data_folder_test.dart
- asset_folder_worker.dart
- graphify.py
- sort_and_filter_state.dart
- data_folder.dart
- package:hooks_riverpod/legacy.dart
- package:flutter_test/flutter_test.dart
- pdf_thumbnail.dart
- directories_state.dart
- workshop_install.dart
- asset_index.dart
- asset_folder_worker_test.dart
- StatelessWidget
- existing_backups.dart
- List
- AppDelegate
- download_validation_dialog.dart
- log_panel_test.dart
- asset_urls.dart
- delete_assets_state.dart
- backup_target.dart
- bulk_actions_state.dart
- log.dart
- asset_index_state.dart
- log_file.dart
- log_panel.dart
- bulk_failure_test.dart
- backup_sort_and_filter_state.dart
- delete_assets.dart
- log_providers.dart
- debug_console.dart
- sidebar.dart
- backups_section_test.dart
- utils.cpp
- asset_lists.dart
- backup_lookup.dart
- url_check_results_dialog.dart
- library_urls.dart
- mods_grid.dart
- log_panel_state.dart
- directories.dart
- confirmation.dart
- download_by_id_result.dart
- Win32Window
- library_identity_test.dart
- backup_cache.dart
- mod_update_result.dart
- selected_mod_actions_menu.dart
- backup_sort_and_filter.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- .MessageHandler
- int get
- release_check.dart
- asset_name.dart
- bulk_results.dart
- settings.dart
- desktop_picker.dart
- download_validation_result.dart
- FlutterWindow
- dart:convert
- existing_backup.dart
- existing_backups_state.dart
- bulk_update_results_dialog.dart
- library_state.dart
- log_entry_row.dart
- editable_list.dart
- .MessageHandler
- String get
- backup_contents.dart
- files.dart
- package:tts_mod_vault/src/logging/log_entry.dart
- dart:typed_data
- startup_update.dart
- shared_asset_helpers.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- AppLocalizations
- String?
- asset_file_map_test.dart
- cleanup_state.dart
- zip_asset_counter.dart
- backups_grid.dart
- backup_status.dart
- library_column.dart
- formatting.dart
- message_progress_indicator.dart
- links.dart
- asset_extension.dart
- Size
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh
- SendPort

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 60 edges
2. `actionInProgressProvider` - 45 edges
3. `settingsProvider` - 44 edges
4. `logProvider` - 39 edges
5. `directoriesProvider` - 39 edges
6. `selectedModTypeProvider` - 34 edges
7. `Win32Window` - 26 edges
8. `ModsStateNotifier` - 19 edges
9. `downloadProvider` - 18 edges
10. `libraryUrlsProvider` - 18 edges

## Surprising Connections (you probably didn't know these)
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/library/sorted_search_test.dart → lib/src/library/library.dart
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/assets/asset_index.dart

## Import Cycles
- None detected.

## Communities (142 total, 9 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (758): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+750 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (751): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+743 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, assetKeys, assets, _assetUrlRegex, before, buffer, buildAssetListsFromUrls, bytes (+89 more)

### Community 3 - "package:material_ui/material_ui.dart"
Cohesion: 0.07
Nodes (14): darkTheme, build, fixed, fixFilename, index, original, RenameData, selectedMod (+6 more)

### Community 4 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 5 - "selected_mod_view.dart"
Cohesion: 0.05
Nodes (36): Asset, AssetTypeEnum, counts, deleted, deletePlannedAssets, details, exclusive, owners (+28 more)

### Community 6 - "backup_actions.dart"
Cohesion: 0.04
Nodes (42): _askHowToImport, chosen, confirmed, container, context, _delete, deleteAllBackups, deleteBackup (+34 more)

### Community 7 - "library.dart"
Cohesion: 0.05
Nodes (44): getModsSharingAsset, _plan, checkAllModAndSaveDomains, addSingleMod, build, deleteMod, _findAffectedModsStatic, getAllMods (+36 more)

### Community 8 - "select_directories_widget_test.dart"
Cohesion: 0.05
Nodes (36): BackupCache, Storage, _Storage, _Cache, _Directory, exists, getBackupsDir, getModsDir (+28 more)

### Community 9 - "package:tts_mod_vault/src/localization/app_text.dart"
Cohesion: 0.08
Nodes (21): CHANGE, getChangelog, showChangelogDialog, initialModsDirExists, initialSavesDirExists, result, showBackupConfirmDialog, BackupLocationChoice (+13 more)

### Community 10 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 11 - "backup_providers.dart"
Cohesion: 0.06
Nodes (36): backupContentsProvider, backupSortAndFilter, backupSortAndFilterProvider, backupsSearchQueryProvider, BackupVersion, byPath, catalog, entries (+28 more)

### Community 12 - "storage.dart"
Cohesion: 0.05
Nodes (39): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+31 more)

### Community 13 - "directoriesProvider"
Cohesion: 0.08
Nodes (37): build, SelectDirectoriesWidget, build, SplashPage, DeleteAssetsNotifier, BackupNotifier, backupCacheProvider, existingBackupsProvider (+29 more)

### Community 14 - "restore_test.dart"
Cohesion: 0.06
Nodes (24): backup, main, write, main, root, send, source, target (+16 more)

### Community 15 - "package:path/path.dart"
Cohesion: 0.06
Nodes (26): ExistingBackup, backup, backups, BackupsList, build, backup, _BackupCover, hashCode (+18 more)

### Community 16 - "log_test.dart"
Cohesion: 0.06
Nodes (27): build, Vault, assetType, cancel, directoryPath, DirectoryProcessData, executeDelete, _fail (+19 more)

### Community 17 - "bulk_actions.dart"
Cohesion: 0.07
Nodes (36): deleteSingleAsset, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll, _cancelImportingBackups, _cancelUpdateModsAll (+28 more)

### Community 18 - "mod.dart"
Cohesion: 0.05
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 19 - "download.dart"
Cohesion: 0.06
Nodes (32): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+24 more)

### Community 20 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.07
Nodes (23): Mod, mod, mod, build, bundle, container, deleteUnshared, duplicate (+15 more)

### Community 21 - "modsProvider"
Cohesion: 0.12
Nodes (32): HelpMenu, build, Sidebar, build, ToolsMenu, build, StartupUpdatePrompt, updateChecksProvider (+24 more)

### Community 22 - "folder_listing.dart"
Cohesion: 0.06
Nodes (28): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+20 more)

### Community 23 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 24 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 25 - "actionInProgressProvider"
Cohesion: 0.11
Nodes (31): actionInProgressProvider, _SeveralBackups, _Summary, build, _BulkActionsDropDownButton, BulkActionsMenu, DownloadProgressBar, UrlCheckProgressBar (+23 more)

### Community 26 - "backup_state.dart"
Cohesion: 0.06
Nodes (31): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+23 more)

### Community 27 - "data_folder_error_test.dart"
Cohesion: 0.07
Nodes (23): build, DataFolderError, _describe, error, onRetry, onStartWithout, DataFolder, checkDocuments (+15 more)

### Community 28 - "workshop_test.dart"
Cohesion: 0.08
Nodes (19): dio, dioProvider, dio, main, adapter, container, dio, fields (+11 more)

### Community 29 - "mod_context_menu.dart"
Cohesion: 0.09
Nodes (13): asset, JsonConflictChoice, showBackupContextMenu, result, showJsonConflictDialog, showDownloadResultsDialog, estimatedParentMenuWidth, estimatedSubmenuWidth (+5 more)

### Community 30 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 31 - "backup.dart"
Cohesion: 0.10
Nodes (14): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue, refreshingSharedAssets (+6 more)

### Community 32 - "pdf_thumbnail_test.dart"
Cohesion: 0.08
Nodes (19): bundledPdfiumPath, contents, setUpPdfium, _maxHeight, _maxWidth, PdfThumbnailRenderer, _ready, render (+11 more)

### Community 33 - "backup_writer.dart"
Cohesion: 0.08
Nodes (22): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+14 more)

### Community 34 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 35 - "bulk_backup_test.dart"
Cohesion: 0.08
Nodes (18): main, addBackup, addMod, backups, container, load, main, names (+10 more)

### Community 36 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 37 - "library_providers.dart"
Cohesion: 0.08
Nodes (22): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+14 more)

### Community 38 - "HookConsumerWidget"
Cohesion: 0.12
Nodes (24): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+16 more)

### Community 40 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 41 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 42 - "win32_window.cpp"
Cohesion: 0.11
Nodes (8): Win32Window::Destroy(), Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 43 - "dart:io"
Cohesion: 0.09
Nodes (16): failureReason, add, addMod, backups, catalog, container, _linkFolder, main (+8 more)

### Community 44 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 45 - "help_dialog.dart"
Cohesion: 0.11
Nodes (14): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, latestVersion (+6 more)

### Community 46 - "data_folder_test.dart"
Cohesion: 0.09
Nodes (18): header, left, main, path, readIntoSync, _SlowFile, contents, current (+10 more)

### Community 47 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (21): add, AssetFolderResult, AssetFolderWorker, cancel, _cancelled, _countAssets, existing, _fail (+13 more)

### Community 48 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 49 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (19): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+11 more)

### Community 50 - "data_folder.dart"
Cohesion: 0.10
Nodes (19): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataInUse, _expectSame (+11 more)

### Community 51 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.11
Nodes (12): backups, backupToRevealProvider, isHidden, path, selection, true, isHidden, mod (+4 more)

### Community 52 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.11
Nodes (12): build, GridCover, path, bytes, decodedSize, image, main, picture (+4 more)

### Community 53 - "pdf_thumbnail.dart"
Cohesion: 0.10
Nodes (16): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+8 more)

### Community 54 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 55 - "workshop_install.dart"
Cohesion: 0.10
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 56 - "asset_index.dart"
Cohesion: 0.11
Nodes (18): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+10 more)

### Community 57 - "asset_folder_worker_test.dart"
Cohesion: 0.11
Nodes (9): find, folder, main, port, _resolve, root, show, summarize (+1 more)

### Community 58 - "StatelessWidget"
Cohesion: 0.11
Nodes (17): HelpTooltip, _FileFilters, _GroupHeader, _Title, _MissingFilesButton, _OpenImagesViewerButton, _LevelButton, _ResizeHandle (+9 more)

### Community 59 - "existing_backups.dart"
Cohesion: 0.11
Nodes (18): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+10 more)

### Community 60 - "List"
Cohesion: 0.11
Nodes (16): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains, build, _buildSummary, _buildSummaryItem (+8 more)

### Community 61 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 62 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 63 - "log_panel_test.dart"
Cohesion: 0.12
Nodes (12): App, build, container, log, main, mods, named, open (+4 more)

### Community 64 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 65 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 66 - "backup_target.dart"
Cohesion: 0.12
Nodes (17): BulkBackupPlan, file, FileVersion, folder, isKnown, isPathTaken, _isUnchanged, KeepBackup (+9 more)

### Community 67 - "bulk_actions_state.dart"
Cohesion: 0.11
Nodes (14): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+6 more)

### Community 68 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 69 - "asset_index_state.dart"
Cohesion: 0.12
Nodes (14): AssetFileMap, ExistingAssetsNotifier, assetBundles, audio, empty, ExistingAssetsListsState, images, models (+6 more)

### Community 70 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 71 - "log_panel.dart"
Cohesion: 0.12
Nodes (12): child, count, icon, isOn, isOpen, level, onDone, onDrag (+4 more)

### Community 72 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (16): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, _Library (+8 more)

### Community 73 - "backup_sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (13): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName (+5 more)

### Community 74 - "delete_assets.dart"
Cohesion: 0.12
Nodes (13): build, deleteModAssets, deleteModAssetsAfterBackup, executeDelete, getModsSharingAssetStatic, _listAgain, _logDeleted, _logUnknownOwners (+5 more)

### Community 75 - "log_providers.dart"
Cohesion: 0.17
Nodes (13): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+5 more)

### Community 76 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 77 - "sidebar.dart"
Cohesion: 0.14
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 78 - "backups_section_test.dart"
Cohesion: 0.13
Nodes (14): backupFile, card, container, finishAction, json, logged, main, modFile (+6 more)

### Community 79 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 80 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 81 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 82 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 83 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 84 - "mods_grid.dart"
Cohesion: 0.15
Nodes (8): build, crossAxisCount, _Grid, mods, ModsGrid, build, mods, ModsList

### Community 85 - "log_panel_state.dart"
Cohesion: 0.14
Nodes (12): copyWith, height, isOpen, levels, maxHeight, minHeight, query, _save (+4 more)

### Community 86 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 87 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 88 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 89 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 90 - "library_identity_test.dart"
Cohesion: 0.14
Nodes (13): byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults, loadExistingAssetsLists (+5 more)

### Community 91 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 92 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 93 - "selected_mod_actions_menu.dart"
Cohesion: 0.15
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 94 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 95 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 96 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 98 - "int get"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 99 - "release_check.dart"
Cohesion: 0.18
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 100 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 101 - "bulk_results.dart"
Cohesion: 0.18
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 102 - "settings.dart"
Cohesion: 0.20
Nodes (3): ref, resetToDefaultSettings, saveSettings

### Community 103 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 104 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 105 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 106 - "dart:convert"
Cohesion: 0.20
Nodes (3): main, compare, main

### Community 108 - "existing_backup.dart"
Cohesion: 0.20
Nodes (9): copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath, parentFolderName (+1 more)

### Community 109 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 110 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 111 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 112 - "log_entry_row.dart"
Cohesion: 0.20
Nodes (8): LogEntry, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod, onToggle

### Community 113 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 115 - "String get"
Cohesion: 0.22
Nodes (6): fileLabel, folderName, label, subtypes, updateUrlsHelp, updateUrlsInstruction

### Community 116 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): BackupFile, entries, name, parts, readBackupContents, size, type, _typeOf

### Community 117 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 118 - "package:tts_mod_vault/src/logging/log_entry.dart"
Cohesion: 0.25
Nodes (4): LogLevel, color, icon, LogLevelStyle

### Community 119 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 120 - "startup_update.dart"
Cohesion: 0.25
Nodes (6): _checkingManually, child, clear, manual, start, _startup

### Community 121 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 122 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 123 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 124 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 125 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 126 - "String?"
Cohesion: 0.29
Nodes (5): UpdateChecks, type, fileExists, filePath, url

### Community 127 - "asset_file_map_test.dart"
Cohesion: 0.29
Nodes (4): FolderNames, find, main, mapOf

### Community 128 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 129 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 130 - "backups_grid.dart"
Cohesion: 0.29
Nodes (5): backups, BackupsGrid, build, crossAxisCount, _Grid

### Community 131 - "backup_status.dart"
Cohesion: 0.33
Nodes (4): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup

### Community 132 - "library_column.dart"
Cohesion: 0.33
Nodes (4): build, child, LibraryColumn, toolbar

### Community 133 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 134 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 135 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 137 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **3220 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3215 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3406 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **9 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DirectoriesNotifier` connect `modsProvider` to `directories_state.dart`, `settings_dialog.dart`, `directories.dart`, `library.dart`?**
  _High betweenness centrality (0.034) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3220 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002628120893561104 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `modsProvider`?**
  _High betweenness centrality (0.034) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0026560424966799467 - nodes in this community are weakly interconnected._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Should `package:material_ui/material_ui.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.06721311475409836 - nodes in this community are weakly interconnected._
