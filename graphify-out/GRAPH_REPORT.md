# Graph Report - TTS-Mod-Vault  (2026-12-26)

## Corpus Check
- 232 files · ~123,803 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4195 nodes · 6440 edges · 144 communities (133 shown, 11 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- bulk_failure_test.dart
- package:material_ui/material_ui.dart
- backup_restore.dart
- backup_actions.dart
- modsProvider
- dart:io
- package:tts_mod_vault/src/assets/asset_type.dart
- actionInProgressProvider
- bulk_actions.dart
- delete_assets.dart
- library_loader.dart
- backups_section_test.dart
- restore_test.dart
- mod.dart
- download.dart
- storage.dart
- package:tts_mod_vault/src/library/mod.dart
- asset_file_map.dart
- existing_backups.dart
- settings_dialog.dart
- backup_state.dart
- library.dart
- directoriesProvider
- workshop_test.dart
- HookConsumerWidget
- pdf_thumbnail.dart
- select_backup.dart
- backup_target.dart
- settings_state.dart
- backup_writer.dart
- my_application.cc
- zip_central_directory_reader.dart
- library_providers.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- win32_window.cpp
- log_entry.dart
- selected_mod_view.dart
- startup_update.dart
- graphify.py
- select_directories_widget_test.dart
- selected_backup_view.dart
- asset_folder_worker.dart
- backups_grid.dart
- backups_list_item.dart
- asset_folder_worker_test.dart
- mods_page.dart
- directories_state.dart
- workshop_install.dart
- sort_and_filter_state.dart
- folder_listing.dart
- AppDelegate
- download_validation_dialog.dart
- asset_index.dart
- asset_urls.dart
- bulk_actions_state.dart
- log_panel.dart
- log.dart
- url_extraction_test.dart
- log_file.dart
- data_folder.dart
- return
- StatelessWidget
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- backup_sort_and_filter_state.dart
- workshop_file.dart
- utils.cpp
- asset_lists.dart
- sidebar.dart
- backup_lookup.dart
- url_check_results_dialog.dart
- library_urls.dart
- log_panel_state.dart
- directories.dart
- confirmation.dart
- data_folder_error_test.dart
- download_by_id_result.dart
- Win32Window
- data_folder_test.dart
- backup_cache.dart
- error_message.dart
- String?
- delete_assets_state.dart
- package:hooks_riverpod/legacy.dart
- selected_mod_actions_menu.dart
- Fake
- List
- custom_tooltip.dart
- desktop_picker_test.dart
- pdf_thumbnail_renderer.dart
- .MessageHandler
- asset_name.dart
- existing_backups_state.dart
- mod_update_result.dart
- bulk_results.dart
- desktop_picker.dart
- sorted_search_test.dart
- download_validation_result.dart
- backup_sort_and_filter.dart
- FlutterWindow
- int get
- asset_index_state.dart
- String get
- existing_backup.dart
- bulk_update_results_dialog.dart
- library_state.dart
- log_entry_row.dart
- editable_list.dart
- .MessageHandler
- backup_contents.dart
- logPanelProvider
- log_providers.dart
- files.dart
- package:tts_mod_vault/src/logging/log_entry.dart
- dart:typed_data
- grid_cover.dart
- shared_asset_helpers.dart
- backup_filename.dart
- download_state.dart
- AppLocalizations
- usual_data_folder.dart
- asset_file_map_test.dart
- cleanup_state.dart
- zip_asset_counter.dart
- mod_url_check_result.dart
- formatting.dart
- changelog.dart
- ExistingAssetsNotifier
- message_progress_indicator.dart
- Exception
- links.dart
- asset_extension.dart
- Size
- theme.dart
- clickable_popup_menu_item.dart
- snack_bar.dart
- context_menu_action.dart
- DataFolder
- build_appimage.sh
- build_dmg.sh

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 57 edges
2. `actionInProgressProvider` - 43 edges
3. `settingsProvider` - 42 edges
4. `logProvider` - 39 edges
5. `directoriesProvider` - 39 edges
6. `selectedModTypeProvider` - 34 edges
7. `Win32Window` - 26 edges
8. `ModsStateNotifier` - 19 edges
9. `downloadProvider` - 18 edges
10. `libraryUrlsProvider` - 17 edges

## Surprising Connections (you probably didn't know these)
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/assets/asset_index.dart
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/assets/asset_index.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/library/library.dart

## Import Cycles
- None detected.

## Communities (144 total, 11 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (736): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+728 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (729): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+721 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, assetKeys, assets, _assetUrlRegex, before, buffer, buildAssetListsFromUrls, bytes (+89 more)

### Community 3 - "bulk_failure_test.dart"
Cohesion: 0.03
Nodes (64): main, add, addMod, backups, catalog, container, _linkFolder, main (+56 more)

### Community 4 - "package:material_ui/material_ui.dart"
Cohesion: 0.08
Nodes (19): initialModsDirExists, initialSavesDirExists, build, BackupLocationChoice, confirmed, _confirmReplacing, mod, PostBackupDeletionEnum (+11 more)

### Community 5 - "backup_restore.dart"
Cohesion: 0.04
Nodes (49): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+41 more)

### Community 6 - "backup_actions.dart"
Cohesion: 0.04
Nodes (42): _askHowToImport, chosen, confirmed, container, context, _delete, deleteAllBackups, deleteBackup (+34 more)

### Community 7 - "modsProvider"
Cohesion: 0.07
Nodes (46): existingAssetListsProvider, CleanupNotifier, startCleanup, DeleteAssetsNotifier, getModsSharingAsset, _plan, BackupNotifier, BackupState (+38 more)

### Community 8 - "dart:io"
Cohesion: 0.05
Nodes (30): bundledPdfiumPath, contents, setUpPdfium, main, build, bundle, container, deleteUnshared (+22 more)

### Community 9 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.07
Nodes (21): Asset, AssetTypeEnum, counts, deleted, deletePlannedAssets, details, exclusive, owners (+13 more)

### Community 10 - "actionInProgressProvider"
Cohesion: 0.09
Nodes (41): actionInProgressProvider, backupSortAndFilterProvider, backupsSearchQueryProvider, filteredBackupsProvider, matchedBackupsProvider, BackupBulkActionsMenu, build, BackupFilterButton (+33 more)

### Community 11 - "bulk_actions.dart"
Cohesion: 0.07
Nodes (42): backupProvider, build, backupAllMods, _backupFilename, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll (+34 more)

### Community 12 - "delete_assets.dart"
Cohesion: 0.05
Nodes (29): build, Vault, cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure (+21 more)

### Community 13 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 14 - "backups_section_test.dart"
Cohesion: 0.06
Nodes (29): App, build, copyToClipboard, setData, showSnackBarAfterCopying, backupFile, card, container (+21 more)

### Community 15 - "restore_test.dart"
Cohesion: 0.06
Nodes (29): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue, refreshingSharedAssets (+21 more)

### Community 16 - "mod.dart"
Cohesion: 0.05
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 17 - "download.dart"
Cohesion: 0.06
Nodes (32): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+24 more)

### Community 18 - "storage.dart"
Cohesion: 0.06
Nodes (35): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteMod, _entryMigrationKey, getAllModAudioPreferences (+27 more)

### Community 19 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.08
Nodes (14): bulkActionLimited, selectedMod, main, main, backups, container, entries, image (+6 more)

### Community 20 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, AssetFileMap, _bytes, _candidate, containsKey, _current, empty (+24 more)

### Community 21 - "existing_backups.dart"
Cohesion: 0.06
Nodes (29): backupSortAndFilter, BackupVersion, byPath, catalog, entries, existingBackups, filtered, forceJsonName (+21 more)

### Community 22 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 23 - "backup_state.dart"
Cohesion: 0.06
Nodes (31): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupStatusEnum, cancelled (+23 more)

### Community 24 - "library.dart"
Cohesion: 0.06
Nodes (31): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetListsFromUrls, _getAssetMapByType, _getAssetsByType, getCompleteMod (+23 more)

### Community 25 - "directoriesProvider"
Cohesion: 0.09
Nodes (31): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+23 more)

### Community 26 - "workshop_test.dart"
Cohesion: 0.07
Nodes (20): failureReason, dio, dioProvider, dio, main, adapter, container, dio (+12 more)

### Community 27 - "HookConsumerWidget"
Cohesion: 0.08
Nodes (30): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+22 more)

### Community 28 - "pdf_thumbnail.dart"
Cohesion: 0.07
Nodes (23): PdfThumbnailRenderer, asset, build, cancel, _cancelled, fileName, PdfThumbnail, _PlaceholderTile (+15 more)

### Community 29 - "select_backup.dart"
Cohesion: 0.08
Nodes (25): existingBackupsProvider, selectedBackupPathsProvider, BackupsGridCard, build, BackupsListItem, build, backups, backupToRevealProvider (+17 more)

### Community 30 - "backup_target.dart"
Cohesion: 0.07
Nodes (29): add, BulkBackupPlan, _entries, entryOf, file, _fileIdentity, FileVersion, _folded (+21 more)

### Community 31 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 32 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 33 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 34 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 35 - "library_providers.dart"
Cohesion: 0.08
Nodes (22): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+14 more)

### Community 36 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 37 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 38 - "win32_window.cpp"
Cohesion: 0.11
Nodes (8): Win32Window::Destroy(), Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 39 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 40 - "selected_mod_view.dart"
Cohesion: 0.09
Nodes (16): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+8 more)

### Community 41 - "startup_update.dart"
Cohesion: 0.09
Nodes (15): build, _HelpListTile, icon, onTap, showHelpDialog, title, _checkingManually, child (+7 more)

### Community 42 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 43 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (17): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+9 more)

### Community 44 - "selected_backup_view.dart"
Cohesion: 0.10
Nodes (19): backupContentsProvider, selectedBackupsProvider, backup, _BackupDetails, backups, build, file, files (+11 more)

### Community 45 - "asset_folder_worker.dart"
Cohesion: 0.10
Nodes (19): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, files (+11 more)

### Community 46 - "backups_grid.dart"
Cohesion: 0.10
Nodes (13): backups, BackupsGrid, build, crossAxisCount, _Grid, build, crossAxisCount, _Grid (+5 more)

### Community 47 - "backups_list_item.dart"
Cohesion: 0.11
Nodes (12): ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backup, backup, _BackupCover, hashCode (+4 more)

### Community 48 - "asset_folder_worker_test.dart"
Cohesion: 0.11
Nodes (11): AssetFolderWorker, find, folder, main, port, Extension on AssetFolderWorker, _resolve, root (+3 more)

### Community 49 - "mods_page.dart"
Cohesion: 0.11
Nodes (3): BackupsColumn, build, build

### Community 50 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 51 - "workshop_install.dart"
Cohesion: 0.10
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 52 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 53 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 54 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 55 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 56 - "asset_index.dart"
Cohesion: 0.11
Nodes (17): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+9 more)

### Community 57 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 58 - "bulk_actions_state.dart"
Cohesion: 0.11
Nodes (14): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+6 more)

### Community 59 - "log_panel.dart"
Cohesion: 0.11
Nodes (14): child, count, icon, isOn, isOpen, level, onDone, onDrag (+6 more)

### Community 60 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 61 - "url_extraction_test.dart"
Cohesion: 0.12
Nodes (10): compare, main, main, read, root, header, left, main (+2 more)

### Community 62 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 63 - "data_folder.dart"
Cohesion: 0.12
Nodes (16): _boxes, cause, _copy, CopyProblemKind, _expectSame, _filesToCopy, _isReady, kind (+8 more)

### Community 64 - "return"
Cohesion: 0.12
Nodes (10): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag (+2 more)

### Community 65 - "StatelessWidget"
Cohesion: 0.12
Nodes (14): HelpTooltip, _FileFilters, _FileRow, _MissingFilesButton, _OpenImagesViewerButton, _LevelButton, _ResizeHandle, build (+6 more)

### Community 66 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.13
Nodes (11): backups, BackupsList, build, bytes, decodedSize, image, main, picture (+3 more)

### Community 67 - "backup_sort_and_filter_state.dart"
Cohesion: 0.13
Nodes (12): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName, initial (+4 more)

### Community 68 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 69 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 70 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 71 - "sidebar.dart"
Cohesion: 0.14
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 72 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 73 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 74 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 75 - "log_panel_state.dart"
Cohesion: 0.14
Nodes (12): copyWith, height, isOpen, levels, maxHeight, minHeight, query, _save (+4 more)

### Community 76 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 77 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 78 - "data_folder_error_test.dart"
Cohesion: 0.15
Nodes (9): emptyError, error, initializeStorage, main, opened, path, prepare, startEmpty (+1 more)

### Community 79 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 80 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 81 - "data_folder_test.dart"
Cohesion: 0.14
Nodes (12): contents, current, expectEverything, folder, lock, main, makeEarlier, old (+4 more)

### Community 82 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 83 - "error_message.dart"
Cohesion: 0.15
Nodes (10): build, DataFolderError, _describe, error, onRetry, onStartWithout, build, e (+2 more)

### Community 84 - "String?"
Cohesion: 0.15
Nodes (10): UpdateChecks, type, fileExists, filePath, url, cancelled, copyWith, failedPaths (+2 more)

### Community 85 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 86 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.18
Nodes (3): ref, resetToDefaultSettings, saveSettings

### Community 87 - "selected_mod_actions_menu.dart"
Cohesion: 0.15
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 88 - "Fake"
Cohesion: 0.18
Nodes (10): BackupCache, Storage, _Storage, _Cache, _Directory, _Storage, _Storage, _CountingMod (+2 more)

### Community 89 - "List"
Cohesion: 0.17
Nodes (8): fileLabel, folderName, label, subtypes, build, child, LibraryColumn, toolbar

### Community 90 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 91 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 92 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.18
Nodes (6): _maxHeight, _maxWidth, _ready, render, _render, _tail

### Community 94 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 95 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 96 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 97 - "bulk_results.dart"
Cohesion: 0.18
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 98 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 99 - "sorted_search_test.dart"
Cohesion: 0.18
Nodes (8): build, container, main, _mod, mods, name, read, reads

### Community 100 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 101 - "backup_sort_and_filter.dart"
Cohesion: 0.20
Nodes (8): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption

### Community 102 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 104 - "int get"
Cohesion: 0.20
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 105 - "asset_index_state.dart"
Cohesion: 0.20
Nodes (8): assetBundles, audio, empty, images, models, ofType, pdf, withType

### Community 106 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 107 - "existing_backup.dart"
Cohesion: 0.20
Nodes (9): copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath, parentFolderName (+1 more)

### Community 108 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 109 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 110 - "log_entry_row.dart"
Cohesion: 0.20
Nodes (8): LogEntry, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod, onToggle

### Community 111 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 113 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): BackupFile, entries, name, parts, readBackupContents, size, type, _typeOf

### Community 114 - "logPanelProvider"
Cohesion: 0.31
Nodes (9): _add, logFileProvider, logPanelProvider, shownLogProvider, build, _Entries, _Filters, LogPanel (+1 more)

### Community 115 - "log_providers.dart"
Cohesion: 0.22
Nodes (5): entries, folder, levels, query, text

### Community 116 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 117 - "package:tts_mod_vault/src/logging/log_entry.dart"
Cohesion: 0.25
Nodes (4): LogLevel, color, icon, LogLevelStyle

### Community 118 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 119 - "grid_cover.dart"
Cohesion: 0.25
Nodes (4): build, GridCover, path, main

### Community 120 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 121 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 122 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 123 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 124 - "usual_data_folder.dart"
Cohesion: 0.25
Nodes (6): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder

### Community 125 - "asset_file_map_test.dart"
Cohesion: 0.29
Nodes (4): FolderNames, find, main, mapOf

### Community 126 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 127 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 128 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 129 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 130 - "changelog.dart"
Cohesion: 0.40
Nodes (3): CHANGE, getChangelog, showChangelogDialog

### Community 131 - "ExistingAssetsNotifier"
Cohesion: 0.40
Nodes (5): ExistingAssetsNotifier, ExistingAssetsListsState, _CannotBeSent, _AssetIndex, _AssetIndex

### Community 132 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 133 - "Exception"
Cohesion: 0.50
Nodes (3): CopyFailed, CopyProblem, DataInUse

### Community 134 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 136 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **3148 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3143 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3333 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **11 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `win32_window.cpp`, `FlutterWindow`, `Size`, `flutter_window.h`, `.MessageHandler`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3148 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0027063599458728013 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `modsProvider` to `directories_state.dart`, `directories.dart`, `settings_dialog.dart`?**
  _High betweenness centrality (0.005) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0027359781121751026 - nodes in this community are weakly interconnected._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Should `bulk_failure_test.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03071364046973803 - nodes in this community are weakly interconnected._
