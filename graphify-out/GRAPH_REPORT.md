# Graph Report - TTS-Mod-Vault  (2026-12-26)

## Corpus Check
- 232 files · ~124,633 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4205 nodes · 6454 edges · 144 communities (132 shown, 12 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- dart:io
- library_isolates.dart
- package:material_ui/material_ui.dart
- selected_backup_view.dart
- backups_section_test.dart
- backup_restore.dart
- library.dart
- package:tts_mod_vault/src/library/mod.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- asset_urls.dart
- library_loader.dart
- modsProvider
- delete_assets_test.dart
- settingsProvider
- mod.dart
- backup_actions.dart
- download.dart
- storage.dart
- asset_file_map.dart
- folder_listing.dart
- settings_dialog.dart
- backup_state.dart
- actionInProgressProvider
- backup_target.dart
- settings_state.dart
- package:tts_mod_vault/src/backups/backup_providers.dart
- selectedModTypeProvider
- backup_writer.dart
- my_application.cc
- zip_central_directory_reader.dart
- library_providers.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- log_entry.dart
- workshop_test.dart
- select_directories_widget_test.dart
- log_test.dart
- selected_mod_view.dart
- asset_folder_worker.dart
- asset_index.dart
- win32_window.cpp
- graphify.py
- FlutterWindow
- logProvider
- backup_providers.dart
- sort_and_filter_state.dart
- help_dialog.dart
- directories_state.dart
- workshop_install.dart
- HookConsumerWidget
- asset_folder_worker_test.dart
- existing_backups.dart
- AppDelegate
- download_validation_dialog.dart
- StatelessWidget
- bulk_actions_state.dart
- bulk_url_check_results_dialog.dart
- log_panel.dart
- url_extraction_test.dart
- startup_update.dart
- pdf_thumbnail.dart
- log_file.dart
- data_folder.dart
- bulk_failure_test.dart
- log.dart
- backup_sort_and_filter_state.dart
- String?
- log_panel_state.dart
- directories.dart
- Win32Window
- utils.cpp
- asset_lists.dart
- sidebar.dart
- backup_lookup.dart
- url_check_results_dialog.dart
- library_urls.dart
- confirmation.dart
- data_folder_error_test.dart
- data_folder_test.dart
- backup_cache.dart
- Fake
- import_backups_dialog.dart
- delete_assets_state.dart
- selected_mod_actions_menu.dart
- mods_grid.dart
- dart:convert
- backup_writer_test.dart
- List
- asset_deletion.dart
- bulkActionsProvider
- settings.dart
- pdf_thumbnail_test.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- release_check.dart
- asset_name.dart
- mod_update_result.dart
- bulk_results.dart
- desktop_picker.dart
- download_validation_result.dart
- backup_sort_and_filter.dart
- asset_index_state.dart
- cleanup.dart
- String get
- existing_backup.dart
- existing_backups_state.dart
- bulk_update_results_dialog.dart
- library_state.dart
- log_entry_row.dart
- editable_list.dart
- .MessageHandler
- backup_contents.dart
- files.dart
- package:tts_mod_vault/src/logging/log_entry.dart
- dart:typed_data
- shared_asset_helpers.dart
- backup_filename.dart
- download_state.dart
- AppLocalizations
- log_providers.dart
- usual_data_folder.dart
- data_folder_error.dart
- asset_file_map_test.dart
- zip_asset_counter.dart
- package:hooks_riverpod/legacy.dart
- import_backup_state.dart
- formatting.dart
- bundled_pdfium.dart
- grid_cover.dart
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

## Communities (144 total, 12 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (740): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+732 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (733): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+725 more)

### Community 2 - "dart:io"
Cohesion: 0.03
Nodes (69): main, _Directory, add, addMod, backups, catalog, container, _linkFolder (+61 more)

### Community 3 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, assetKeys, assets, _assetUrlRegex, before, buffer, buildAssetListsFromUrls, bytes (+89 more)

### Community 4 - "package:material_ui/material_ui.dart"
Cohesion: 0.08
Nodes (22): CHANGE, getChangelog, showChangelogDialog, initialModsDirExists, initialSavesDirExists, build, BackupLocationChoice, confirmed (+14 more)

### Community 5 - "selected_backup_view.dart"
Cohesion: 0.04
Nodes (40): ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backups, BackupsGrid, build, backup (+32 more)

### Community 6 - "backups_section_test.dart"
Cohesion: 0.04
Nodes (39): App, build, backups, backupToRevealProvider, isHidden, path, selection, true (+31 more)

### Community 7 - "backup_restore.dart"
Cohesion: 0.04
Nodes (49): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+41 more)

### Community 8 - "library.dart"
Cohesion: 0.05
Nodes (46): existingAssetListsProvider, CleanupNotifier, startCleanup, getModsSharingAsset, _plan, BackupSortAndFilterNotifier, ImportBackupNotifier, updateUrlPrefixesAllMods (+38 more)

### Community 9 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.06
Nodes (28): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue, refreshingSharedAssets (+20 more)

### Community 10 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.08
Nodes (12): Asset, AssetTypeEnum, asset, type, asset, showBackupContextMenu, selectedMod, asset (+4 more)

### Community 11 - "asset_urls.dart"
Cohesion: 0.05
Nodes (38): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+30 more)

### Community 12 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 13 - "modsProvider"
Cohesion: 0.08
Nodes (38): deleteAssetsProvider, showAssetContextMenu, backupProvider, build, backupAllMods, _backupFilename, BulkActionsNotifier, cancelBulkAction (+30 more)

### Community 14 - "delete_assets_test.dart"
Cohesion: 0.06
Nodes (32): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+24 more)

### Community 15 - "settingsProvider"
Cohesion: 0.10
Nodes (36): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+28 more)

### Community 16 - "mod.dart"
Cohesion: 0.05
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 17 - "backup_actions.dart"
Cohesion: 0.06
Nodes (32): _askHowToImport, chosen, confirmed, container, context, _delete, deleteAllBackups, deleteBackup (+24 more)

### Community 18 - "download.dart"
Cohesion: 0.06
Nodes (32): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+24 more)

### Community 19 - "storage.dart"
Cohesion: 0.06
Nodes (35): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteMod, _entryMigrationKey, getAllModAudioPreferences (+27 more)

### Community 20 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, AssetFileMap, _bytes, _candidate, containsKey, _current, empty (+24 more)

### Community 21 - "folder_listing.dart"
Cohesion: 0.06
Nodes (28): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+20 more)

### Community 22 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 23 - "backup_state.dart"
Cohesion: 0.06
Nodes (31): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+23 more)

### Community 24 - "actionInProgressProvider"
Cohesion: 0.10
Nodes (28): actionInProgressProvider, backupSortAndFilterProvider, filteredBackupsProvider, matchedBackupsProvider, BackupBulkActionsMenu, build, BackupFilterButton, build (+20 more)

### Community 25 - "backup_target.dart"
Cohesion: 0.07
Nodes (29): add, BulkBackupPlan, _entries, entryOf, file, _fileIdentity, FileVersion, _folded (+21 more)

### Community 26 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 28 - "selectedModTypeProvider"
Cohesion: 0.11
Nodes (28): backupsSearchQueryProvider, existingBackupsProvider, revealBackup, _cancelAllBackups, build, BulkActionsMenu, modsSearchQueryProvider, selectedModTypeProvider (+20 more)

### Community 29 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 30 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 31 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 32 - "library_providers.dart"
Cohesion: 0.08
Nodes (22): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+14 more)

### Community 33 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 34 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 35 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 36 - "workshop_test.dart"
Cohesion: 0.09
Nodes (18): failureReason, dio, dioProvider, adapter, container, dio, fields, fileStatus (+10 more)

### Community 37 - "select_directories_widget_test.dart"
Cohesion: 0.08
Nodes (18): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+10 more)

### Community 38 - "log_test.dart"
Cohesion: 0.09
Nodes (15): build, importBackupFromPath, importJson, _indexImport, ref, backups, container, entries (+7 more)

### Community 39 - "selected_mod_view.dart"
Cohesion: 0.09
Nodes (16): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+8 more)

### Community 40 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (21): add, AssetFolderResult, AssetFolderWorker, cancel, _cancelled, _countAssets, existing, _fail (+13 more)

### Community 41 - "asset_index.dart"
Cohesion: 0.09
Nodes (22): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+14 more)

### Community 42 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 43 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 44 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 45 - "logProvider"
Cohesion: 0.14
Nodes (20): Vault, DeleteAssetsNotifier, deleteAssetsAllMods, deleteBackups, _forEach, logFailedRenames, _logLoaded, saveAsMod (+12 more)

### Community 46 - "backup_providers.dart"
Cohesion: 0.10
Nodes (16): backupContentsProvider, backupSortAndFilter, BackupVersion, byPath, catalog, entries, existingBackups, filtered (+8 more)

### Community 47 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (18): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+10 more)

### Community 48 - "help_dialog.dart"
Cohesion: 0.11
Nodes (13): build, _HelpListTile, icon, onTap, showHelpDialog, title, latestVersion, result (+5 more)

### Community 49 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 50 - "workshop_install.dart"
Cohesion: 0.10
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 51 - "HookConsumerWidget"
Cohesion: 0.14
Nodes (18): selectedUrlProvider, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage, selectedBackupPathsProvider (+10 more)

### Community 52 - "asset_folder_worker_test.dart"
Cohesion: 0.11
Nodes (9): find, folder, main, port, _resolve, root, show, summarize (+1 more)

### Community 53 - "existing_backups.dart"
Cohesion: 0.11
Nodes (18): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+10 more)

### Community 54 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 55 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 56 - "StatelessWidget"
Cohesion: 0.11
Nodes (16): HelpTooltip, _FileFilters, _FileRow, _GroupHeader, _Title, _OpenImagesViewerButton, _LevelButton, _ResizeHandle (+8 more)

### Community 57 - "bulk_actions_state.dart"
Cohesion: 0.11
Nodes (14): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+6 more)

### Community 58 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.11
Nodes (16): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains, build, _buildSummary, _buildSummaryItem (+8 more)

### Community 59 - "log_panel.dart"
Cohesion: 0.11
Nodes (13): child, count, icon, isOn, isOpen, level, onDone, onDrag (+5 more)

### Community 60 - "url_extraction_test.dart"
Cohesion: 0.12
Nodes (10): compare, main, main, read, root, header, left, main (+2 more)

### Community 61 - "startup_update.dart"
Cohesion: 0.12
Nodes (8): _checkingManually, child, clear, manual, start, _startup, dio, main

### Community 62 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (13): asset, build, cancel, _cancelled, fileName, PdfThumbnail, _PlaceholderTile, renderer (+5 more)

### Community 63 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 64 - "data_folder.dart"
Cohesion: 0.12
Nodes (16): _boxes, cause, _copy, CopyProblemKind, _expectSame, _filesToCopy, _isReady, kind (+8 more)

### Community 65 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (16): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, _Library (+8 more)

### Community 66 - "log.dart"
Cohesion: 0.12
Nodes (14): build, clear, counts, _dropped, entries, error, info, LogState (+6 more)

### Community 67 - "backup_sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (13): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName (+5 more)

### Community 68 - "String?"
Cohesion: 0.12
Nodes (11): UpdateChecks, type, fileExists, filePath, url, CleanUpState, CleanUpStatusEnum, copyWith (+3 more)

### Community 69 - "log_panel_state.dart"
Cohesion: 0.12
Nodes (14): build, copyWith, height, isOpen, levels, LogPanelState, maxHeight, minHeight (+6 more)

### Community 70 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 71 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 72 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 73 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 74 - "sidebar.dart"
Cohesion: 0.14
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 75 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 76 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 77 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 78 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 79 - "data_folder_error_test.dart"
Cohesion: 0.15
Nodes (9): emptyError, error, initializeStorage, main, opened, path, prepare, startEmpty (+1 more)

### Community 80 - "data_folder_test.dart"
Cohesion: 0.14
Nodes (12): contents, current, expectEverything, folder, lock, main, makeEarlier, old (+4 more)

### Community 81 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 82 - "Fake"
Cohesion: 0.17
Nodes (11): PdfThumbnailRenderer, BackupCache, Storage, _Storage, _Cache, _Storage, _RecordingRenderer, _Storage (+3 more)

### Community 83 - "import_backups_dialog.dart"
Cohesion: 0.15
Nodes (10): ask, build, hasOthers, ImportBackupsDialog, importedCount, ImportOptions, label, NewerFiles (+2 more)

### Community 84 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 85 - "selected_mod_actions_menu.dart"
Cohesion: 0.15
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 86 - "mods_grid.dart"
Cohesion: 0.15
Nodes (8): build, crossAxisCount, _Grid, mods, ModsGrid, build, mods, ModsList

### Community 87 - "dart:convert"
Cohesion: 0.17
Nodes (7): _maxHeight, _maxWidth, _ready, render, _render, _tail, main

### Community 88 - "backup_writer_test.dart"
Cohesion: 0.17
Nodes (7): main, _ProgressPort, root, send, source, target, write

### Community 89 - "List"
Cohesion: 0.17
Nodes (8): fileLabel, folderName, label, subtypes, build, child, LibraryColumn, toolbar

### Community 90 - "asset_deletion.dart"
Cohesion: 0.17
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 91 - "bulkActionsProvider"
Cohesion: 0.18
Nodes (12): BackupNotifier, deleteBackup, bulkActionsProvider, _BulkActionsDropDownButton, build, BulkActionsProgressBar, filteredModsProvider, selectedModsListProvider (+4 more)

### Community 92 - "settings.dart"
Cohesion: 0.18
Nodes (4): initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 93 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 94 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 95 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 96 - "release_check.dart"
Cohesion: 0.18
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 97 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 98 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 99 - "bulk_results.dart"
Cohesion: 0.18
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 100 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 101 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 102 - "backup_sort_and_filter.dart"
Cohesion: 0.20
Nodes (8): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption

### Community 103 - "asset_index_state.dart"
Cohesion: 0.20
Nodes (8): assetBundles, audio, empty, images, models, ofType, pdf, withType

### Community 104 - "cleanup.dart"
Cohesion: 0.20
Nodes (9): cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, filesToDelete, ref (+1 more)

### Community 105 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 106 - "existing_backup.dart"
Cohesion: 0.20
Nodes (9): copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath, parentFolderName (+1 more)

### Community 107 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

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

### Community 114 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 115 - "package:tts_mod_vault/src/logging/log_entry.dart"
Cohesion: 0.25
Nodes (4): LogLevel, color, icon, LogLevelStyle

### Community 117 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 118 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 119 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 120 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 121 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 122 - "log_providers.dart"
Cohesion: 0.25
Nodes (5): entries, folder, levels, query, text

### Community 123 - "usual_data_folder.dart"
Cohesion: 0.25
Nodes (6): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder

### Community 124 - "data_folder_error.dart"
Cohesion: 0.29
Nodes (6): build, DataFolderError, _describe, error, onRetry, onStartWithout

### Community 125 - "asset_file_map_test.dart"
Cohesion: 0.29
Nodes (4): FolderNames, find, main, mapOf

### Community 126 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 128 - "import_backup_state.dart"
Cohesion: 0.33
Nodes (5): cancelled, copyWith, failedPaths, ImportBackupState, unindexedPath

### Community 129 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 130 - "bundled_pdfium.dart"
Cohesion: 0.40
Nodes (3): bundledPdfiumPath, contents, setUpPdfium

### Community 131 - "grid_cover.dart"
Cohesion: 0.40
Nodes (3): build, GridCover, path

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
- **3158 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3153 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3343 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **12 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `Size`, `win32_window.cpp`, `FlutterWindow`, `.MessageHandler`, `flutter_window.h`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3158 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0026917900403768506 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `library.dart` to `directories_state.dart`, `modsProvider`, `directories.dart`, `settings_dialog.dart`?**
  _High betweenness centrality (0.005) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0027210884353741495 - nodes in this community are weakly interconnected._
- **Should `dart:io` be split into smaller, more focused modules?**
  _Cohesion score 0.029455081001472753 - nodes in this community are weakly interconnected._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
