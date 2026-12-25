# Graph Report - TTS-Mod-Vault  (2026-12-25)

## Corpus Check
- 213 files · ~83,432 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2387 nodes · 4167 edges · 142 communities (125 shown, 17 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- app_localizations.dart
- dart:ui
- library_loader.dart
- backup_state.dart
- settingsProvider
- bulk_actions_state.dart
- storage.dart
- download.dart
- asset_file_map.dart
- startup_update.dart
- settings_dialog.dart
- modsProvider
- package:tts_mod_vault/src/library/library_providers.dart
- bulk_actions.dart
- library.dart
- mod.dart
- package:path/path.dart
- backup_catalog_test.dart
- settings_state.dart
- mods_page.dart
- package:material_ui/material_ui.dart
- workshop_test.dart
- actionInProgressProvider
- package:tts_mod_vault/src/settings/settings_providers.dart
- library_providers.dart
- my_application.cc
- backup_writer.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- select_directories_widget_test.dart
- HookConsumerWidget
- asset_folder_worker.dart
- package:tts_mod_vault/src/library/mod.dart
- graphify.py
- data_folder_error_test.dart
- package:flutter_test/flutter_test.dart
- directories_state.dart
- selected_mod_view.dart
- asset_index.dart
- folder_listing.dart
- pdf_thumbnail.dart
- zip_central_directory_reader.dart
- workshop_install.dart
- AppDelegate
- sort_and_filter_state.dart
- selected_mod_actions_menu.dart
- data_folder.dart
- release_check.dart
- delete_assets_state.dart
- delete_assets_test.dart
- download_validation_dialog.dart
- debug_console.dart
- app_providers.dart
- StatelessWidget
- backup_providers.dart
- existing_backups.dart
- library_identity_test.dart
- workshop_file.dart
- utils.cpp
- asset_lists.dart
- Sidebar
- asset_folder_worker_test.dart
- backup_lookup.dart
- url_check_results_dialog.dart
- library_urls.dart
- directories.dart
- download_by_id_result.dart
- Win32Window
- data_folder_test.dart
- win32_window.cpp
- backup_cache.dart
- dart:io
- delete_assets.dart
- backup_sort_and_filter_state.dart
- package:hooks_riverpod/legacy.dart
- mod_update_result.dart
- backup_sort_and_filter.dart
- log_entry.dart
- String?
- asset_index_state.dart
- single_mod_backup_dialog.dart
- bulk_url_check_results_dialog.dart
- sorted_search_test.dart
- pdf_thumbnail_test.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- pdf_thumbnail_renderer.dart
- .MessageHandler
- backup_thumbnail_test.dart
- url_replacement_preset.dart
- asset_name.dart
- cleanup.dart
- asset_deletion.dart
- existing_backup.dart
- existing_backups_state.dart
- desktop_picker.dart
- WindowClassRegistrar
- FlutterWindow
- library_state.dart
- replace_url_dialog.dart
- log_notifier.dart
- editable_list.dart
- confirmation.dart
- .MessageHandler
- List
- files.dart
- dart:typed_data
- app.dart
- backup_filename.dart
- import_backup_state.dart
- usual_data_folder.dart
- asset.dart
- asset_file_map_test.dart
- cleanup_state.dart
- shared_asset_helpers.dart
- import_backup.dart
- log_panel.dart
- rename_old_backups_dialog.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- mod_url_check_result.dart
- log_providers.dart
- backups_list.dart
- mods_list.dart
- message_progress_indicator.dart
- links.dart
- asset_extension.dart
- section_header.dart
- Size
- theme.dart
- backup_status.dart
- url_help.dart
- clickable_popup_menu_item.dart
- snack_bar.dart
- _PresetEditorDialog
- _Cache
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 57 edges
2. `settingsProvider` - 44 edges
3. `actionInProgressProvider` - 37 edges
4. `directoriesProvider` - 36 edges
5. `selectedModTypeProvider` - 30 edges
6. `Win32Window` - 26 edges
7. `downloadProvider` - 18 edges
8. `libraryUrlsProvider` - 18 edges
9. `ModsStateNotifier` - 17 edges
10. `Mod` - 15 edges

## Surprising Connections (you probably didn't know these)
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/assets/asset_index.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/library/sorted_search_test.dart → lib/src/library/library.dart
- `_CountingMod` --implements--> `Mod`  [EXTRACTED]
  test/library/sorted_search_test.dart → lib/src/library/mod.dart

## Import Cycles
- None detected.

## Communities (142 total, 17 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (95): allAssets, assetKeys, assets, _assetUrlRegex, buffer, buildAssetListsFromUrls, bytes, chunkSize (+87 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "app_localizations.dart"
Cohesion: 0.04
Nodes (36): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+28 more)

### Community 3 - "dart:ui"
Cohesion: 0.06
Nodes (24): CHANGE, getChangelog, showChangelogDialog, JsonConflictChoice, result, showBackupConfirmDialog, result, showJsonConflictDialog (+16 more)

### Community 4 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 5 - "backup_state.dart"
Cohesion: 0.05
Nodes (38): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+30 more)

### Community 6 - "settingsProvider"
Cohesion: 0.10
Nodes (37): build, SelectDirectoriesWidget, build, SplashPage, ExistingAssetsNotifier, existingAssetListsProvider, BackupNotifier, createBackup (+29 more)

### Community 7 - "bulk_actions_state.dart"
Cohesion: 0.05
Nodes (27): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+19 more)

### Community 8 - "storage.dart"
Cohesion: 0.05
Nodes (37): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+29 more)

### Community 9 - "download.dart"
Cohesion: 0.06
Nodes (32): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+24 more)

### Community 10 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, AssetFileMap, _bytes, _candidate, containsKey, _current, empty (+24 more)

### Community 11 - "startup_update.dart"
Cohesion: 0.06
Nodes (24): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, DataFolderError (+16 more)

### Community 12 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 13 - "modsProvider"
Cohesion: 0.09
Nodes (32): CleanupNotifier, startCleanup, DeleteAssetsNotifier, getModsSharingAsset, _plan, DeleteAssetsState, updateUrlPrefixesAllMods, checkAllModAndSaveDomains (+24 more)

### Community 14 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.11
Nodes (11): asset, type, asset, showBackupContextMenu, estimatedParentMenuWidth, estimatedSubmenuWidth, horizontalOffset, screenSize (+3 more)

### Community 15 - "bulk_actions.dart"
Cohesion: 0.09
Nodes (30): backupProvider, useBackupSnackbar, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+22 more)

### Community 16 - "library.dart"
Cohesion: 0.06
Nodes (31): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetListsFromUrls, _getAssetMapByType, _getAssetsByType, getCompleteMod (+23 more)

### Community 17 - "mod.dart"
Cohesion: 0.06
Nodes (30): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, createdAtTimestamp, dateTimeStamp (+22 more)

### Community 18 - "package:path/path.dart"
Cohesion: 0.08
Nodes (22): ref, resetMessage, _resolveSources, _runWriter, main, root, send, source (+14 more)

### Community 19 - "backup_catalog_test.dart"
Cohesion: 0.08
Nodes (19): _Directory, add, addMod, backups, catalog, container, main, paths (+11 more)

### Community 20 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 21 - "mods_page.dart"
Cohesion: 0.08
Nodes (11): filteredBackupsProvider, BackupsPage, _BackupsTitle, build, BackupsView, filteredModsProvider, _AudioAssetsButton, ModsColumn (+3 more)

### Community 23 - "workshop_test.dart"
Cohesion: 0.08
Nodes (17): dio, main, adapter, container, dio, fields, fileStatus, main (+9 more)

### Community 24 - "actionInProgressProvider"
Cohesion: 0.14
Nodes (25): actionInProgressProvider, backupSortAndFilterProvider, _publish, BackupFilterButton, build, BackupSortButton, build, bulkActionsProvider (+17 more)

### Community 25 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.10
Nodes (10): icon, isDisabled, isExpanded, label, onPressed, width, initialModsDirExists, initialSavesDirExists (+2 more)

### Community 26 - "library_providers.dart"
Cohesion: 0.08
Nodes (23): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+15 more)

### Community 27 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 28 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 29 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 30 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 31 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (17): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+9 more)

### Community 32 - "HookConsumerWidget"
Cohesion: 0.12
Nodes (22): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+14 more)

### Community 33 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (20): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, files (+12 more)

### Community 34 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.13
Nodes (3): bulkActionLimited, selectedMod, main

### Community 35 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 36 - "data_folder_error_test.dart"
Cohesion: 0.10
Nodes (16): DataFolder, Storage, error, _Folder, initializeStorage, main, opened, path (+8 more)

### Community 37 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.11
Nodes (11): compare, main, main, read, root, header, left, main (+3 more)

### Community 38 - "directories_state.dart"
Cohesion: 0.10
Nodes (20): DirectoriesNotifier, assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs (+12 more)

### Community 39 - "selected_mod_view.dart"
Cohesion: 0.11
Nodes (14): asset, _AssetItem, assets, assetType, _buildListItems, ExistingAssetsFilter, hasMissingFiles, _HeaderItem (+6 more)

### Community 40 - "asset_index.dart"
Cohesion: 0.11
Nodes (18): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+10 more)

### Community 41 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 42 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 43 - "zip_central_directory_reader.dart"
Cohesion: 0.11
Nodes (18): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+10 more)

### Community 44 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 45 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 46 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 47 - "selected_mod_actions_menu.dart"
Cohesion: 0.11
Nodes (14): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+6 more)

### Community 48 - "data_folder.dart"
Cohesion: 0.12
Nodes (14): _boxes, _copy, DataInUse, _expectSame, _filesToCopy, _isReady, _last, _lockBoxes (+6 more)

### Community 49 - "release_check.dart"
Cohesion: 0.12
Nodes (10): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag (+2 more)

### Community 50 - "delete_assets_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, currentFile, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo (+8 more)

### Community 51 - "delete_assets_test.dart"
Cohesion: 0.12
Nodes (15): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+7 more)

### Community 52 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (14): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, icon, issueResults (+6 more)

### Community 53 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 54 - "app_providers.dart"
Cohesion: 0.13
Nodes (12): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+4 more)

### Community 55 - "StatelessWidget"
Cohesion: 0.13
Nodes (13): _GradientDivider, _SidebarItem, build, HelpTooltip, _PlaceholderTile, _DownloadValidationResultsDialog, _GroupedResult, _MissingFilesButton (+5 more)

### Community 56 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 57 - "existing_backups.dart"
Cohesion: 0.13
Nodes (13): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+5 more)

### Community 58 - "library_identity_test.dart"
Cohesion: 0.13
Nodes (14): _AssetIndex, byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults (+6 more)

### Community 59 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 60 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 61 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 62 - "Sidebar"
Cohesion: 0.20
Nodes (14): selectedPageProvider, build, HelpMenu, build, Sidebar, build, ToolsMenu, build (+6 more)

### Community 63 - "asset_folder_worker_test.dart"
Cohesion: 0.14
Nodes (11): AssetFolderWorker, find, folder, main, port, _resolve, root, show (+3 more)

### Community 64 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 65 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 66 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 67 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 68 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 69 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 70 - "data_folder_test.dart"
Cohesion: 0.14
Nodes (12): contents, current, expectEverything, folder, lock, main, makeEarlier, old (+4 more)

### Community 71 - "win32_window.cpp"
Cohesion: 0.19
Nodes (4): Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 72 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 73 - "dart:io"
Cohesion: 0.15
Nodes (8): _configurePdfiumModulePath, macOsDir, main, pdfium, pdfrxInitialize, build, GridCover, path

### Community 74 - "delete_assets.dart"
Cohesion: 0.15
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _ownershipWarning (+3 more)

### Community 75 - "backup_sort_and_filter_state.dart"
Cohesion: 0.15
Nodes (11): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel (+3 more)

### Community 76 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.18
Nodes (3): ref, resetToDefaultSettings, saveSettings

### Community 77 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 78 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 79 - "log_entry.dart"
Cohesion: 0.17
Nodes (9): level, LogEntry, LogLevel, message, timestamp, build, _copyToClipboard, entry (+1 more)

### Community 80 - "String?"
Cohesion: 0.17
Nodes (8): UpdateChecks, cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 81 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (10): assetBundles, audio, empty, ExistingAssetsListsState, images, models, ofType, pdf (+2 more)

### Community 82 - "single_mod_backup_dialog.dart"
Cohesion: 0.20
Nodes (7): BackupLocationChoice, mod, PostBackupDeletionEnum, initialBehavior, title, build, title

### Community 83 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 84 - "sorted_search_test.dart"
Cohesion: 0.17
Nodes (8): build, container, main, _mod, mods, name, read, reads

### Community 85 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 86 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 87 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 88 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.18
Nodes (7): _maxHeight, _maxWidth, PdfThumbnailRenderer, render, _render, _tail, _RecordingRenderer

### Community 90 - "backup_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover

### Community 91 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 92 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 93 - "cleanup.dart"
Cohesion: 0.18
Nodes (10): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+2 more)

### Community 94 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 95 - "existing_backup.dart"
Cohesion: 0.18
Nodes (10): copyWith, ExistingBackup, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath (+2 more)

### Community 96 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 97 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 98 - "WindowClassRegistrar"
Cohesion: 0.18
Nodes (4): Win32Window::Destroy(), WindowClassRegistrar, class_registered_, instance_

### Community 99 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 100 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 101 - "replace_url_dialog.dart"
Cohesion: 0.20
Nodes (8): Mod, mod, asset, assetType, build, mod, ReplaceUrlDialog, showReplaceUrlDialog

### Community 102 - "log_notifier.dart"
Cohesion: 0.20
Nodes (8): _addEntry, addError, addInfo, addSuccess, addWarning, clear, LogNotifier, maxEntries

### Community 103 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 104 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 106 - "List"
Cohesion: 0.22
Nodes (5): label, subtypes, build, mods, ModsGrid

### Community 107 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 109 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 111 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 112 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 113 - "usual_data_folder.dart"
Cohesion: 0.25
Nodes (6): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder

### Community 114 - "asset.dart"
Cohesion: 0.29
Nodes (6): Asset, type, fileExists, filePath, AssetTypeEnum, url

### Community 115 - "asset_file_map_test.dart"
Cohesion: 0.29
Nodes (4): FolderNames, find, main, mapOf

### Community 116 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 117 - "shared_asset_helpers.dart"
Cohesion: 0.29
Nodes (6): buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 118 - "import_backup.dart"
Cohesion: 0.29
Nodes (4): importBackupFromPath, importJson, _indexImport, ref

### Community 119 - "log_panel.dart"
Cohesion: 0.33
Nodes (4): filteredLogProvider, build, height, LogPanel

### Community 121 - "rename_old_backups_dialog.dart"
Cohesion: 0.33
Nodes (5): fixed, fixFilename, index, original, RenameData

### Community 122 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.33
Nodes (3): backups, BackupsGrid, build

### Community 123 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 124 - "log_providers.dart"
Cohesion: 0.33
Nodes (3): logs, lowerQuery, where

### Community 125 - "backups_list.dart"
Cohesion: 0.40
Nodes (3): backups, BackupsList, build

### Community 126 - "mods_list.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsList

### Community 127 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 128 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 130 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 131 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1452 isolated node(s):** `macOsDir`, `pdfium`, `main`, `pdfrxInitialize`, `_configurePdfiumModulePath` (+1447 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1629 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **17 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `WindowClassRegistrar`, `FlutterWindow`, `Size`, `win32_window.cpp`, `.MessageHandler`, `flutter_window.h`?**
  _High betweenness centrality (0.018) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1452 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.020833333333333332 - nodes in this community are weakly interconnected._
- **Why does `modsProvider` connect `modsProvider` to `HookConsumerWidget`, `directories.dart`, `replace_url_dialog.dart`, `settingsProvider`, `directories_state.dart`, `download.dart`, `bulk_actions.dart`, `selected_mod_actions_menu.dart`, `mods_page.dart`, `import_backup.dart`, `actionInProgressProvider`, `existing_backups.dart`, `library_providers.dart`, `Sidebar`?**
  _High betweenness centrality (0.017) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `FlutterWindow` connect `FlutterWindow` to `.MessageHandler`, `flutter_window.h`, `Win32Window`?**
  _High betweenness centrality (0.014) - this node is a cross-community bridge._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.04421768707482993 - nodes in this community are weakly interconnected._
