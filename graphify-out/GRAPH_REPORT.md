# Graph Report - TTS-Mod-Vault  (2026-12-25)

## Corpus Check
- 218 files · ~86,520 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2446 nodes · 4273 edges · 133 communities (123 shown, 10 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- zip_central_directory_reader.dart
- app_localizations.dart
- library_loader.dart
- modsProvider
- bulk_actions_state.dart
- storage.dart
- bulk_actions.dart
- settingsProvider
- asset_file_map.dart
- settings_dialog.dart
- HookConsumerWidget
- library.dart
- download.dart
- selected_mod_view.dart
- folder_listing.dart
- backup_state.dart
- package:path/path.dart
- mod.dart
- restore_test.dart
- mod_context_menu.dart
- package:tts_mod_vault/src/library/library_providers.dart
- package:material_ui/material_ui.dart
- settings_state.dart
- package:tts_mod_vault/src/library/mod.dart
- library_providers.dart
- workshop_test.dart
- backup_writer.dart
- my_application.cc
- sort_and_filter.dart
- asset_url_scanner.dart
- win32_window.cpp
- asset_folder_worker.dart
- vault.dart
- package:flutter_hooks/flutter_hooks.dart
- asset_index.dart
- graphify.py
- select_directories_widget_test.dart
- backups_list_item.dart
- settings_test.dart
- startup_update.dart
- directories.dart
- existing_backups.dart
- directories_state.dart
- workshop_install.dart
- data_folder.dart
- pdf_thumbnail.dart
- sort_and_filter_state.dart
- AppDelegate
- dart:convert
- app_providers.dart
- splash_page.dart
- asset_urls.dart
- backup_target.dart
- download_validation_dialog.dart
- package:flutter_test/flutter_test.dart
- delete_assets_state.dart
- pdf_thumbnail_test.dart
- selected_mod_actions_menu.dart
- delete_assets_test.dart
- dart:io
- debug_console.dart
- StatelessWidget
- asset_deletion.dart
- backup_providers.dart
- Fake
- utils.cpp
- asset_lists.dart
- String?
- asset_folder_worker_test.dart
- backups_page.dart
- backup_sort_and_filter_state.dart
- backup_lookup.dart
- url_check_results_dialog.dart
- library_urls.dart
- data_folder_error_test.dart
- download_by_id_result.dart
- Win32Window
- data_folder_test.dart
- bulk_backup_test.dart
- library_identity_test.dart
- backup_cache.dart
- delete_assets.dart
- mod_update_result.dart
- backup_sort_and_filter.dart
- cleanup.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- .MessageHandler
- url_replacement_preset.dart
- release_check.dart
- asset_name.dart
- package:hooks_riverpod/legacy.dart
- desktop_picker.dart
- backup_catalog_test.dart
- sorted_search_test.dart
- download_validation_result.dart
- FlutterWindow
- asset_index_state.dart
- List
- backup.dart
- existing_backups_state.dart
- library_state.dart
- settings.dart
- editable_list.dart
- confirmation.dart
- .MessageHandler
- help_dialog.dart
- files.dart
- dart:typed_data
- app.dart
- package:tts_mod_vault/src/assets/asset_name.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- usual_data_folder.dart
- data_folder_error.dart
- log_panel.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- search.dart
- message_progress_indicator.dart
- links.dart
- asset_extension.dart
- backup_status.dart
- section_header.dart
- Size
- theme.dart
- url_help.dart
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 57 edges
2. `settingsProvider` - 45 edges
3. `actionInProgressProvider` - 37 edges
4. `directoriesProvider` - 35 edges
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

## Communities (133 total, 10 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (95): allAssets, assetKeys, assets, _assetUrlRegex, buffer, buildAssetListsFromUrls, bytes, chunkSize (+87 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "zip_central_directory_reader.dart"
Cohesion: 0.04
Nodes (38): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+30 more)

### Community 3 - "app_localizations.dart"
Cohesion: 0.05
Nodes (29): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter, copyWith, ExistingBackup, filename, filepath (+21 more)

### Community 4 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 5 - "modsProvider"
Cohesion: 0.09
Nodes (38): actionInProgressProvider, build, ToolsMenu, cleanupProvider, DeleteAssetsNotifier, DeleteAssetsState, useCleanupSnackbar, backupSortAndFilterProvider (+30 more)

### Community 6 - "bulk_actions_state.dart"
Cohesion: 0.05
Nodes (27): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+19 more)

### Community 7 - "storage.dart"
Cohesion: 0.05
Nodes (37): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+29 more)

### Community 8 - "bulk_actions.dart"
Cohesion: 0.09
Nodes (35): CleanupNotifier, backupProvider, useBackupSnackbar, backupAllMods, BulkActionsNotifier, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll (+27 more)

### Community 9 - "settingsProvider"
Cohesion: 0.10
Nodes (35): build, SelectDirectoriesWidget, build, SplashPage, existingAssetListsProvider, BackupNotifier, backupCacheProvider, existingBackupsProvider (+27 more)

### Community 10 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, AssetFileMap, _bytes, _candidate, containsKey, _current, empty (+24 more)

### Community 11 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 12 - "HookConsumerWidget"
Cohesion: 0.07
Nodes (34): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+26 more)

### Community 13 - "library.dart"
Cohesion: 0.06
Nodes (34): getModsSharingAsset, _plan, updateUrlPrefixesAllMods, checkAllModAndSaveDomains, addSingleMod, build, _findAffectedModsStatic, getAllMods (+26 more)

### Community 14 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 15 - "selected_mod_view.dart"
Cohesion: 0.07
Nodes (22): Asset, AssetTypeEnum, asset, type, asset, _AssetItem, assets, assetType (+14 more)

### Community 16 - "folder_listing.dart"
Cohesion: 0.06
Nodes (28): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+20 more)

### Community 17 - "backup_state.dart"
Cohesion: 0.06
Nodes (32): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+24 more)

### Community 18 - "package:path/path.dart"
Cohesion: 0.09
Nodes (17): CHANGE, getChangelog, showChangelogDialog, result, showBackupConfirmDialog, BackupLocationChoice, confirmed, _confirmReplacing (+9 more)

### Community 19 - "mod.dart"
Cohesion: 0.06
Nodes (30): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, createdAtTimestamp, dateTimeStamp (+22 more)

### Community 20 - "restore_test.dart"
Cohesion: 0.07
Nodes (22): _Directory, main, root, send, source, target, write, archive (+14 more)

### Community 21 - "mod_context_menu.dart"
Cohesion: 0.10
Nodes (13): asset, cleanUpNotifier, cleanUpState, showBackupContextMenu, message, showDownloadResultsDialog, estimatedParentMenuWidth, estimatedSubmenuWidth (+5 more)

### Community 22 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.11
Nodes (10): fixed, fixFilename, index, original, RenameData, showUpdateUrlsDialog, mod, mod (+2 more)

### Community 23 - "package:material_ui/material_ui.dart"
Cohesion: 0.11
Nodes (6): selectedMod, ClickablePopupMenuItem, showSnackBar, snackBar, main, main

### Community 24 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 25 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.07
Nodes (19): buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts, backups, BackupsList (+11 more)

### Community 26 - "library_providers.dart"
Cohesion: 0.08
Nodes (23): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+15 more)

### Community 27 - "workshop_test.dart"
Cohesion: 0.09
Nodes (17): dio, main, adapter, container, dio, fields, fileStatus, main (+9 more)

### Community 28 - "backup_writer.dart"
Cohesion: 0.08
Nodes (22): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+14 more)

### Community 29 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 30 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 31 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 32 - "win32_window.cpp"
Cohesion: 0.11
Nodes (8): Win32Window::Destroy(), Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 33 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (20): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, files (+12 more)

### Community 34 - "vault.dart"
Cohesion: 0.11
Nodes (17): selectedPageProvider, build, HelpMenu, build, Sidebar, build, StartupUpdatePrompt, updateChecksProvider (+9 more)

### Community 35 - "package:flutter_hooks/flutter_hooks.dart"
Cohesion: 0.13
Nodes (7): icon, isDisabled, isExpanded, label, onPressed, width, bulkActionLimited

### Community 36 - "asset_index.dart"
Cohesion: 0.09
Nodes (22): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+14 more)

### Community 37 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 38 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (17): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+9 more)

### Community 39 - "backups_list_item.dart"
Cohesion: 0.10
Nodes (14): JsonConflictChoice, result, showJsonConflictDialog, backup, build, backup, _BackupCover, BackupsListItem (+6 more)

### Community 40 - "settings_test.dart"
Cohesion: 0.10
Nodes (11): main, container, entry, file, main, container, main, root (+3 more)

### Community 41 - "startup_update.dart"
Cohesion: 0.11
Nodes (13): _checkingManually, child, clear, manual, start, _startup, latestVersion, result (+5 more)

### Community 42 - "directories.dart"
Cohesion: 0.10
Nodes (20): deleteMod, setAudioVisibility, DirectoriesNotifier, _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories (+12 more)

### Community 43 - "existing_backups.dart"
Cohesion: 0.10
Nodes (18): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, files (+10 more)

### Community 44 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 45 - "workshop_install.dart"
Cohesion: 0.10
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 46 - "data_folder.dart"
Cohesion: 0.11
Nodes (16): _boxes, cause, _copy, CopyFailed, DataInUse, _expectSame, _filesToCopy, _isReady (+8 more)

### Community 47 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 48 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (18): SortAndFilterNotifier, copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders (+10 more)

### Community 49 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 50 - "dart:convert"
Cohesion: 0.12
Nodes (9): _maxHeight, _maxWidth, _ready, render, _render, _tail, main, compare (+1 more)

### Community 51 - "app_providers.dart"
Cohesion: 0.12
Nodes (9): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+1 more)

### Community 52 - "splash_page.dart"
Cohesion: 0.12
Nodes (4): initialModsDirExists, initialSavesDirExists, build, ModsPage

### Community 53 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 54 - "backup_target.dart"
Cohesion: 0.12
Nodes (17): BulkBackupPlan, file, FileVersion, folder, isKnown, isPathTaken, _isUnchanged, KeepBackup (+9 more)

### Community 55 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DownloadValidationResultsDialog, _GroupedResult, icon (+7 more)

### Community 56 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.12
Nodes (10): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover (+2 more)

### Community 57 - "delete_assets_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, currentFile, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo (+8 more)

### Community 58 - "pdf_thumbnail_test.dart"
Cohesion: 0.12
Nodes (11): bundledPdfiumPath, contents, setUpPdfium, dispose, disposed, _Document, heights, main (+3 more)

### Community 59 - "selected_mod_actions_menu.dart"
Cohesion: 0.12
Nodes (13): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+5 more)

### Community 60 - "delete_assets_test.dart"
Cohesion: 0.12
Nodes (15): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+7 more)

### Community 61 - "dart:io"
Cohesion: 0.13
Nodes (10): build, path, main, read, root, header, left, main (+2 more)

### Community 62 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 63 - "StatelessWidget"
Cohesion: 0.13
Nodes (13): _GradientDivider, _SidebarItem, build, HelpTooltip, _PlaceholderTile, _DomainReachabilityResultsDialog, _MissingFilesButton, _OpenImagesViewerButton (+5 more)

### Community 64 - "asset_deletion.dart"
Cohesion: 0.13
Nodes (12): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+4 more)

### Community 65 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 66 - "Fake"
Cohesion: 0.15
Nodes (12): PdfThumbnailRenderer, BackupCache, DataFolder, Storage, _Folder, _Storage, _Cache, _Storage (+4 more)

### Community 67 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 68 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 69 - "String?"
Cohesion: 0.14
Nodes (11): UpdateChecks, type, fileExists, filePath, url, CleanUpState, CleanUpStatusEnum, copyWith (+3 more)

### Community 70 - "asset_folder_worker_test.dart"
Cohesion: 0.14
Nodes (11): AssetFolderWorker, find, folder, main, port, Extension on AssetFolderWorker, _resolve, root (+3 more)

### Community 71 - "backups_page.dart"
Cohesion: 0.16
Nodes (6): filteredBackupsProvider, BackupsPage, _BackupsTitle, build, BackupsView, build

### Community 72 - "backup_sort_and_filter_state.dart"
Cohesion: 0.14
Nodes (12): BackupSortAndFilterNotifier, backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses (+4 more)

### Community 73 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 74 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 75 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 76 - "data_folder_error_test.dart"
Cohesion: 0.15
Nodes (9): emptyError, error, initializeStorage, main, opened, path, prepare, startEmpty (+1 more)

### Community 77 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 78 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 79 - "data_folder_test.dart"
Cohesion: 0.14
Nodes (12): contents, current, expectEverything, folder, lock, main, makeEarlier, old (+4 more)

### Community 80 - "bulk_backup_test.dart"
Cohesion: 0.14
Nodes (13): addBackup, addMod, backups, container, load, main, names, newContents (+5 more)

### Community 81 - "library_identity_test.dart"
Cohesion: 0.14
Nodes (13): byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults, loadExistingAssetsLists (+5 more)

### Community 82 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 83 - "delete_assets.dart"
Cohesion: 0.15
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _ownershipWarning (+3 more)

### Community 84 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 85 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 86 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 87 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 88 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 90 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 91 - "release_check.dart"
Cohesion: 0.18
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 92 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 93 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.18
Nodes (4): importBackupFromPath, importJson, _indexImport, ref

### Community 94 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 95 - "backup_catalog_test.dart"
Cohesion: 0.18
Nodes (9): add, addMod, backups, catalog, container, _linkFolder, main, paths (+1 more)

### Community 96 - "sorted_search_test.dart"
Cohesion: 0.18
Nodes (8): build, container, main, _mod, mods, name, read, reads

### Community 97 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 98 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 100 - "asset_index_state.dart"
Cohesion: 0.20
Nodes (8): assetBundles, audio, empty, images, models, ofType, pdf, withType

### Community 101 - "List"
Cohesion: 0.20
Nodes (7): label, subtypes, cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 102 - "backup.dart"
Cohesion: 0.20
Nodes (5): createBackup, ref, resetMessage, _resolveSources, _runWriter

### Community 103 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 104 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 105 - "settings.dart"
Cohesion: 0.22
Nodes (3): ref, resetToDefaultSettings, saveSettings

### Community 106 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 107 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 109 - "help_dialog.dart"
Cohesion: 0.22
Nodes (6): build, _HelpListTile, icon, onTap, showHelpDialog, title

### Community 110 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 111 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 113 - "package:tts_mod_vault/src/assets/asset_name.dart"
Cohesion: 0.25
Nodes (4): FolderNames, find, main, mapOf

### Community 114 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 115 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 116 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 117 - "usual_data_folder.dart"
Cohesion: 0.25
Nodes (6): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder

### Community 118 - "data_folder_error.dart"
Cohesion: 0.29
Nodes (5): build, DataFolderError, error, onRetry, onStartWithout

### Community 119 - "log_panel.dart"
Cohesion: 0.33
Nodes (4): filteredLogProvider, build, height, LogPanel

### Community 120 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.33
Nodes (3): backups, BackupsGrid, build

### Community 121 - "search.dart"
Cohesion: 0.60
Nodes (3): build, Search, searchQueryProvider

### Community 122 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 123 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 125 - "backup_status.dart"
Cohesion: 0.50
Nodes (3): ExistingBackupStatusEnum, isBackupOutOfDate, label

### Community 126 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 127 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1498 isolated node(s):** `main`, `build`, `AppPage`, `modsAsyncValue`, `downloadBusy` (+1493 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1673 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **10 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `win32_window.cpp`, `FlutterWindow`, `flutter_window.h`, `.MessageHandler`, `Size`?**
  _High betweenness centrality (0.041) - this node is a cross-community bridge._
- **What connects `main`, `build`, `AppPage` to the rest of the system?**
  _1498 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.020833333333333332 - nodes in this community are weakly interconnected._
- **Why does `modsProvider` connect `modsProvider` to `bulk_actions.dart`, `settingsProvider`, `directories.dart`, `existing_backups.dart`, `HookConsumerWidget`, `library.dart`, `splash_page.dart`, `cleanup.dart`, `package:tts_mod_vault/src/library/mod.dart`, `library_providers.dart`, `package:hooks_riverpod/legacy.dart`?**
  _High betweenness centrality (0.014) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.038461538461538464 - nodes in this community are weakly interconnected._
- **Why does `_SlowFile` connect `Fake` to `dart:io`?**
  _High betweenness centrality (0.010) - this node is a cross-community bridge._
- **Should `zip_central_directory_reader.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0425531914893617 - nodes in this community are weakly interconnected._
