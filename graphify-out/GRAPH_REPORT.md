# Graph Report - TTS-Mod-Vault  (2026-12-26)

## Corpus Check
- 233 files · ~125,234 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4212 nodes · 6478 edges · 145 communities (135 shown, 10 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- dart:io
- package:material_ui/material_ui.dart
- selected_mod_view.dart
- package:tts_mod_vault/src/localization/app_text.dart
- backup_restore.dart
- library_loader.dart
- modsProvider
- delete_assets.dart
- backups_list_item.dart
- HookConsumerWidget
- bulk_actions.dart
- delete_assets_test.dart
- actionInProgressProvider
- backups_section_test.dart
- backup_actions.dart
- download.dart
- mod.dart
- storage.dart
- folder_listing.dart
- settings_dialog.dart
- asset_file_map.dart
- backup_state.dart
- backup_providers.dart
- workshop_test.dart
- selected_backup_view.dart
- backup_target.dart
- settings_state.dart
- library.dart
- library_providers.dart
- backup_writer.dart
- my_application.cc
- zip_central_directory_reader.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- win32_window.cpp
- log_entry.dart
- select_directories_widget_test.dart
- startup_update.dart
- asset_folder_worker.dart
- selected_mod_actions_menu.dart
- asset_index.dart
- graphify.py
- data_folder.dart
- package:hooks_riverpod/legacy.dart
- sort_and_filter_state.dart
- bulk_results.dart
- directories_state.dart
- asset_folder_worker_test.dart
- existing_backups.dart
- mods_grid.dart
- workshop_install.dart
- AppDelegate
- download_validation_dialog.dart
- backup_thumbnail_test.dart
- asset_urls.dart
- mods_page.dart
- url_extraction_test.dart
- pdf_thumbnail.dart
- bulk_actions_state.dart
- log_file.dart
- log_panel.dart
- bulk_failure_test.dart
- backup_cache.dart
- log_providers.dart
- log.dart
- backup_sort_and_filter_state.dart
- log_entry_row.dart
- directories.dart
- selectedModProvider
- log_panel_state.dart
- Fake
- utils.cpp
- asset_lists.dart
- backup_lookup.dart
- url_check_results_dialog.dart
- library_urls.dart
- confirmation.dart
- data_folder_error_test.dart
- download_by_id_result.dart
- Win32Window
- data_folder_test.dart
- library_identity_test.dart
- import_backups_dialog.dart
- delete_assets_state.dart
- bulk_actions_menu.dart
- backup_writer_test.dart
- List
- bulk_url_check_results_dialog.dart
- logPanelProvider
- settings.dart
- pdf_thumbnail_test.dart
- dart:convert
- custom_tooltip.dart
- desktop_picker_test.dart
- .MessageHandler
- release_check.dart
- asset_name.dart
- asset_deletion.dart
- mod_update_result.dart
- desktop_picker.dart
- download_validation_result.dart
- backup_sort_and_filter.dart
- FlutterWindow
- int get
- asset_index_state.dart
- cleanup.dart
- String get
- existing_backup.dart
- existing_backups_state.dart
- library_state.dart
- editable_list.dart
- .MessageHandler
- pdf_thumbnail_renderer.dart
- backup_contents.dart
- files.dart
- dart:typed_data
- package:tts_mod_vault/src/assets/asset_name.dart
- shared_asset_helpers.dart
- backup_filename.dart
- library_section.dart
- download_state.dart
- AppLocalizations
- usual_data_folder.dart
- data_folder_error.dart
- String?
- cleanup_state.dart
- zip_asset_counter.dart
- import_backup_state.dart
- mod_url_check_result.dart
- formatting.dart
- bundled_pdfium.dart
- message_progress_indicator.dart
- links.dart
- asset_extension.dart
- section_header.dart
- Size
- AssetFileMap
- context_menu_action.dart
- DataFolder
- build_appimage.sh
- build_dmg.sh

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 58 edges
2. `actionInProgressProvider` - 43 edges
3. `settingsProvider` - 42 edges
4. `logProvider` - 39 edges
5. `directoriesProvider` - 38 edges
6. `selectedModTypeProvider` - 34 edges
7. `Win32Window` - 26 edges
8. `ModsStateNotifier` - 19 edges
9. `downloadProvider` - 18 edges
10. `libraryUrlsProvider` - 17 edges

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

## Communities (145 total, 10 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (740): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+732 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (733): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+725 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, assetKeys, assets, _assetUrlRegex, before, buffer, buildAssetListsFromUrls, bytes (+89 more)

### Community 3 - "dart:io"
Cohesion: 0.03
Nodes (67): main, failureReason, _Directory, main, open, putAll, root, add (+59 more)

### Community 4 - "package:material_ui/material_ui.dart"
Cohesion: 0.07
Nodes (9): initialModsDirExists, initialSavesDirExists, darkTheme, selectedMod, ClickablePopupMenuItem, showSnackBar, snackBar, main (+1 more)

### Community 5 - "selected_mod_view.dart"
Cohesion: 0.06
Nodes (25): Asset, AssetTypeEnum, asset, type, asset, showBackupContextMenu, asset, _AssetItem (+17 more)

### Community 6 - "package:tts_mod_vault/src/localization/app_text.dart"
Cohesion: 0.08
Nodes (22): CHANGE, getChangelog, showChangelogDialog, build, createBackup, ref, _resolveSources, _runWriter (+14 more)

### Community 7 - "backup_restore.dart"
Cohesion: 0.04
Nodes (49): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+41 more)

### Community 8 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 9 - "modsProvider"
Cohesion: 0.09
Nodes (39): Vault, existingAssetListsProvider, CleanupNotifier, startCleanup, DeleteAssetsNotifier, getModsSharingAsset, _plan, BackupNotifier (+31 more)

### Community 10 - "delete_assets.dart"
Cohesion: 0.05
Nodes (29): build, build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _listAgain (+21 more)

### Community 11 - "backups_list_item.dart"
Cohesion: 0.06
Nodes (22): ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backups, BackupsGrid, build, backup (+14 more)

### Community 12 - "HookConsumerWidget"
Cohesion: 0.10
Nodes (39): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+31 more)

### Community 13 - "bulk_actions.dart"
Cohesion: 0.07
Nodes (38): backupProvider, BackupProgressBar, backupAllMods, _backupFilename, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll (+30 more)

### Community 14 - "delete_assets_test.dart"
Cohesion: 0.06
Nodes (32): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+24 more)

### Community 15 - "actionInProgressProvider"
Cohesion: 0.09
Nodes (37): actionInProgressProvider, backupSortAndFilterProvider, backupsSearchQueryProvider, matchedBackupsProvider, selectedBackupPathsProvider, BackupBulkActionsMenu, build, BackupFilterButton (+29 more)

### Community 16 - "backups_section_test.dart"
Cohesion: 0.06
Nodes (24): App, build, _GradientDivider, icon, isDisabled, isExpanded, label, onPressed (+16 more)

### Community 17 - "backup_actions.dart"
Cohesion: 0.06
Nodes (32): _askHowToImport, chosen, confirmed, container, context, _delete, deleteAllBackups, deleteBackup (+24 more)

### Community 18 - "download.dart"
Cohesion: 0.06
Nodes (32): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+24 more)

### Community 19 - "mod.dart"
Cohesion: 0.06
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 20 - "storage.dart"
Cohesion: 0.06
Nodes (35): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteMod, _entryMigrationKey, getAllModAudioPreferences (+27 more)

### Community 21 - "folder_listing.dart"
Cohesion: 0.06
Nodes (28): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+20 more)

### Community 22 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 23 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 24 - "backup_state.dart"
Cohesion: 0.06
Nodes (31): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+23 more)

### Community 25 - "backup_providers.dart"
Cohesion: 0.07
Nodes (26): backupContentsProvider, backupSortAndFilter, BackupVersion, byPath, catalog, entries, existingBackups, filtered (+18 more)

### Community 26 - "workshop_test.dart"
Cohesion: 0.08
Nodes (19): dio, dioProvider, dio, main, adapter, container, dio, fields (+11 more)

### Community 27 - "selected_backup_view.dart"
Cohesion: 0.08
Nodes (26): HelpTooltip, backup, backups, file, _FileFilters, _FileRow, files, _GroupHeader (+18 more)

### Community 28 - "backup_target.dart"
Cohesion: 0.07
Nodes (29): add, BulkBackupPlan, _entries, entryOf, file, _fileIdentity, FileVersion, _folded (+21 more)

### Community 29 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 30 - "library.dart"
Cohesion: 0.07
Nodes (27): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetsByType, getCompleteMod, getModBackupStatus, _getModWithBackup (+19 more)

### Community 31 - "library_providers.dart"
Cohesion: 0.07
Nodes (25): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+17 more)

### Community 32 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 33 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 34 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 35 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 36 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 37 - "win32_window.cpp"
Cohesion: 0.11
Nodes (8): Win32Window::Destroy(), Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 38 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 39 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (18): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+10 more)

### Community 40 - "startup_update.dart"
Cohesion: 0.09
Nodes (15): build, _HelpListTile, icon, onTap, showHelpDialog, title, _checkingManually, child (+7 more)

### Community 41 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (21): add, AssetFolderResult, AssetFolderWorker, cancel, _cancelled, _countAssets, existing, _fail (+13 more)

### Community 42 - "selected_mod_actions_menu.dart"
Cohesion: 0.09
Nodes (19): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue, refreshingSharedAssets (+11 more)

### Community 43 - "asset_index.dart"
Cohesion: 0.09
Nodes (22): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+14 more)

### Community 44 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 45 - "data_folder.dart"
Cohesion: 0.10
Nodes (19): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataInUse, _expectSame (+11 more)

### Community 46 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.11
Nodes (12): backups, backupToRevealProvider, isHidden, path, selection, true, isHidden, mod (+4 more)

### Community 47 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (18): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+10 more)

### Community 48 - "bulk_results.dart"
Cohesion: 0.10
Nodes (14): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results, build, _buildModItem (+6 more)

### Community 49 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 50 - "asset_folder_worker_test.dart"
Cohesion: 0.11
Nodes (9): find, folder, main, port, _resolve, root, show, summarize (+1 more)

### Community 51 - "existing_backups.dart"
Cohesion: 0.11
Nodes (18): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+10 more)

### Community 52 - "mods_grid.dart"
Cohesion: 0.11
Nodes (11): backups, BackupsList, build, build, crossAxisCount, _Grid, mods, ModsGrid (+3 more)

### Community 53 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 54 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 55 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 56 - "backup_thumbnail_test.dart"
Cohesion: 0.11
Nodes (12): build, GridCover, path, bytes, decodedSize, image, main, picture (+4 more)

### Community 57 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 59 - "url_extraction_test.dart"
Cohesion: 0.12
Nodes (10): compare, main, main, read, root, header, left, main (+2 more)

### Community 60 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (13): asset, build, cancel, _cancelled, fileName, PdfThumbnail, _PlaceholderTile, renderer (+5 more)

### Community 61 - "bulk_actions_state.dart"
Cohesion: 0.12
Nodes (13): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, deleteAllAssets (+5 more)

### Community 62 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 63 - "log_panel.dart"
Cohesion: 0.12
Nodes (13): child, count, icon, isOn, isOpen, level, onDone, onDrag (+5 more)

### Community 64 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (16): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, _Library (+8 more)

### Community 65 - "backup_cache.dart"
Cohesion: 0.12
Nodes (11): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, _maxKeyBytes (+3 more)

### Community 66 - "log_providers.dart"
Cohesion: 0.12
Nodes (9): LogLevel, entries, folder, levels, query, text, color, icon (+1 more)

### Community 67 - "log.dart"
Cohesion: 0.12
Nodes (14): build, clear, counts, _dropped, entries, error, info, LogState (+6 more)

### Community 68 - "backup_sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (13): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName (+5 more)

### Community 69 - "log_entry_row.dart"
Cohesion: 0.12
Nodes (12): LogEntry, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod, onToggle (+4 more)

### Community 70 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 71 - "selectedModProvider"
Cohesion: 0.16
Nodes (15): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+7 more)

### Community 72 - "log_panel_state.dart"
Cohesion: 0.13
Nodes (14): build, copyWith, height, isOpen, levels, LogPanelState, maxHeight, minHeight (+6 more)

### Community 73 - "Fake"
Cohesion: 0.15
Nodes (12): PdfThumbnailRenderer, BackupCache, Storage, _Storage, _Cache, _Storage, _RecordingRenderer, _FullDisk (+4 more)

### Community 74 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 75 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 76 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 77 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 78 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 79 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 80 - "data_folder_error_test.dart"
Cohesion: 0.15
Nodes (9): emptyError, error, initializeStorage, main, opened, path, prepare, startEmpty (+1 more)

### Community 81 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 82 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 83 - "data_folder_test.dart"
Cohesion: 0.14
Nodes (12): contents, current, expectEverything, folder, lock, main, makeEarlier, old (+4 more)

### Community 84 - "library_identity_test.dart"
Cohesion: 0.14
Nodes (13): byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults, loadExistingAssetsLists (+5 more)

### Community 85 - "import_backups_dialog.dart"
Cohesion: 0.15
Nodes (10): ask, build, hasOthers, ImportBackupsDialog, importedCount, ImportOptions, label, NewerFiles (+2 more)

### Community 86 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 87 - "bulk_actions_menu.dart"
Cohesion: 0.23
Nodes (3): BulkResult, bulkActionLimited, main

### Community 88 - "backup_writer_test.dart"
Cohesion: 0.17
Nodes (7): main, _ProgressPort, root, send, source, target, write

### Community 89 - "List"
Cohesion: 0.17
Nodes (8): fileLabel, folderName, label, subtypes, build, child, LibraryColumn, toolbar

### Community 90 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 91 - "logPanelProvider"
Cohesion: 0.23
Nodes (11): _add, Log, LogPanelNotifier, logFileProvider, logPanelProvider, shownLogProvider, build, _Entries (+3 more)

### Community 92 - "settings.dart"
Cohesion: 0.18
Nodes (4): initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 93 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 94 - "dart:convert"
Cohesion: 0.18
Nodes (4): main, backup, main, write

### Community 95 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 96 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 98 - "release_check.dart"
Cohesion: 0.18
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 99 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 100 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 101 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 102 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 103 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 104 - "backup_sort_and_filter.dart"
Cohesion: 0.20
Nodes (8): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption

### Community 105 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 107 - "int get"
Cohesion: 0.20
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 108 - "asset_index_state.dart"
Cohesion: 0.20
Nodes (8): assetBundles, audio, empty, images, models, ofType, pdf, withType

### Community 109 - "cleanup.dart"
Cohesion: 0.20
Nodes (9): cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, filesToDelete, ref (+1 more)

### Community 110 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 111 - "existing_backup.dart"
Cohesion: 0.20
Nodes (9): copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath, parentFolderName (+1 more)

### Community 112 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 113 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 114 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 116 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.22
Nodes (6): _maxHeight, _maxWidth, _ready, render, _render, _tail

### Community 117 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): BackupFile, entries, name, parts, readBackupContents, size, type, _typeOf

### Community 118 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 119 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 120 - "package:tts_mod_vault/src/assets/asset_name.dart"
Cohesion: 0.25
Nodes (4): FolderNames, find, main, mapOf

### Community 121 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 122 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 123 - "library_section.dart"
Cohesion: 0.36
Nodes (7): existingBackupsProvider, build, ShowBackups, showBackupsProvider, showMods, build, ModsSelector

### Community 124 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 125 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 126 - "usual_data_folder.dart"
Cohesion: 0.25
Nodes (6): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder

### Community 127 - "data_folder_error.dart"
Cohesion: 0.29
Nodes (6): build, DataFolderError, _describe, error, onRetry, onStartWithout

### Community 128 - "String?"
Cohesion: 0.29
Nodes (5): UpdateChecks, type, fileExists, filePath, url

### Community 129 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 130 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 131 - "import_backup_state.dart"
Cohesion: 0.33
Nodes (5): cancelled, copyWith, failedPaths, ImportBackupState, unindexedPath

### Community 132 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 133 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 134 - "bundled_pdfium.dart"
Cohesion: 0.40
Nodes (3): bundledPdfiumPath, contents, setUpPdfium

### Community 135 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 136 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 138 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 139 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **3163 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3158 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3347 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **10 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `win32_window.cpp`, `FlutterWindow`, `flutter_window.h`, `Size`, `.MessageHandler`?**
  _High betweenness centrality (0.017) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3163 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0026917900403768506 - nodes in this community are weakly interconnected._
- **Why does `DownloadNotifier` connect `modsProvider` to `download.dart`, `download_state.dart`, `HookConsumerWidget`?**
  _High betweenness centrality (0.008) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0027210884353741495 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `modsProvider` to `directories_state.dart`, `directories.dart`, `settings_dialog.dart`?**
  _High betweenness centrality (0.005) - this node is a cross-community bridge._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
