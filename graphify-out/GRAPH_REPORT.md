# Graph Report - TTS-Mod-Vault  (2026-12-25)

## Corpus Check
- 215 files · ~84,007 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2398 nodes · 4181 edges · 134 communities (123 shown, 11 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- modsProvider
- backup_restore.dart
- package:material_ui/material_ui.dart
- app_localizations.dart
- mod.dart
- backup_state.dart
- package:tts_mod_vault/src/library/library_providers.dart
- zip_central_directory_reader.dart
- library_loader.dart
- bulk_actions_state.dart
- storage.dart
- asset_file_map.dart
- download.dart
- settings_dialog.dart
- folder_listing.dart
- backups_list_item.dart
- package:tts_mod_vault/src/library/mod.dart
- select_directories_widget_test.dart
- settings_state.dart
- restore_test.dart
- actionInProgressProvider
- bulk_actions.dart
- library_providers.dart
- package:flutter_test/flutter_test.dart
- my_application.cc
- library.dart
- backup_writer.dart
- HookConsumerWidget
- sort_and_filter.dart
- asset_url_scanner.dart
- dart:ui
- startup_update.dart
- sidebar.dart
- graphify.py
- data_folder_error_test.dart
- desktop_picker_test.dart
- asset_folder_worker.dart
- selected_mod_view.dart
- existing_backups.dart
- selected_mod_actions_menu.dart
- directories_state.dart
- ConsumerWidget
- package:path/path.dart
- asset_index.dart
- pdf_thumbnail.dart
- workshop_install.dart
- AppDelegate
- app_providers.dart
- delete_assets_state.dart
- workshop_test.dart
- dart:io
- data_folder.dart
- sort_and_filter_state.dart
- delete_assets_test.dart
- download_validation_dialog.dart
- mods_page.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- debug_console.dart
- package:tts_mod_vault/src/storage/storage_providers.dart
- StatelessWidget
- asset_folder_worker_test.dart
- backup_providers.dart
- library_identity_test.dart
- utils.cpp
- asset_lists.dart
- backups_page.dart
- backup_lookup.dart
- url_check_results_dialog.dart
- library_urls.dart
- directories.dart
- download_by_id_result.dart
- Win32Window
- win32_window.cpp
- backup_cache.dart
- delete_assets.dart
- mod_update_result.dart
- backup_sort_and_filter.dart
- release_check.dart
- asset_index_state.dart
- cleanup.dart
- backup_sort_and_filter_state.dart
- bulk_url_check_results_dialog.dart
- pdf_thumbnail_test.dart
- sorted_search_test.dart
- custom_tooltip.dart
- pdf_thumbnail_renderer.dart
- .MessageHandler
- backup_thumbnail_test.dart
- url_replacement_preset.dart
- asset_name.dart
- bulkActionsProvider
- existing_backups_state.dart
- WindowClassRegistrar
- FlutterWindow
- package:tts_mod_vault/src/library/loading/library_isolates.dart
- libraryUrlsProvider
- library_state.dart
- editable_list.dart
- confirmation.dart
- .MessageHandler
- release_check_test.dart
- url_extraction_test.dart
- String?
- List
- files.dart
- dart:typed_data
- package:tts_mod_vault/src/assets/asset_name.dart
- backup_filename.dart
- import_backup_state.dart
- package:hooks_riverpod/legacy.dart
- download_state.dart
- cleanup_state.dart
- import_backup.dart
- log_panel.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- mod_url_check_result.dart
- storageProvider
- backups_list.dart
- mods_list.dart
- search.dart
- settings.dart
- message_progress_indicator.dart
- links.dart
- section_header.dart
- return
- Size
- url_help.dart
- _PresetEditorDialog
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

## Communities (134 total, 11 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (95): allAssets, assetKeys, assets, _assetUrlRegex, buffer, buildAssetListsFromUrls, bytes, chunkSize (+87 more)

### Community 1 - "modsProvider"
Cohesion: 0.07
Nodes (51): build, SelectDirectoriesWidget, build, SplashPage, ExistingAssetsNotifier, existingAssetListsProvider, CleanupNotifier, DeleteAssetsNotifier (+43 more)

### Community 2 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 3 - "package:material_ui/material_ui.dart"
Cohesion: 0.07
Nodes (8): darkTheme, message, selectedMod, ClickablePopupMenuItem, showSnackBar, snackBar, main, main

### Community 4 - "app_localizations.dart"
Cohesion: 0.04
Nodes (36): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+28 more)

### Community 5 - "mod.dart"
Cohesion: 0.04
Nodes (42): ExistingBackupStatusEnum, label, copyWith, ExistingBackup, filename, filepath, fileSize, fileSizeMB (+34 more)

### Community 6 - "backup_state.dart"
Cohesion: 0.05
Nodes (39): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+31 more)

### Community 7 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.08
Nodes (19): Asset, AssetTypeEnum, asset, type, asset, cleanUpNotifier, cleanUpState, showBackupContextMenu (+11 more)

### Community 8 - "zip_central_directory_reader.dart"
Cohesion: 0.05
Nodes (35): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+27 more)

### Community 9 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 10 - "bulk_actions_state.dart"
Cohesion: 0.05
Nodes (27): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+19 more)

### Community 11 - "storage.dart"
Cohesion: 0.05
Nodes (37): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+29 more)

### Community 12 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, AssetFileMap, _bytes, _candidate, containsKey, _current, empty (+24 more)

### Community 13 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 14 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 15 - "folder_listing.dart"
Cohesion: 0.06
Nodes (28): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+20 more)

### Community 16 - "backups_list_item.dart"
Cohesion: 0.08
Nodes (18): JsonConflictChoice, result, showJsonConflictDialog, backup, BackupsGridCard, build, backup, _BackupCover (+10 more)

### Community 17 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.12
Nodes (11): BackupLocationChoice, mod, PostBackupDeletionEnum, bulkActionLimited, initialBehavior, title, build, title (+3 more)

### Community 18 - "select_directories_widget_test.dart"
Cohesion: 0.07
Nodes (19): App, build, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize (+11 more)

### Community 19 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 20 - "restore_test.dart"
Cohesion: 0.08
Nodes (21): ref, resetMessage, _resolveSources, _runWriter, main, root, send, source (+13 more)

### Community 21 - "actionInProgressProvider"
Cohesion: 0.12
Nodes (27): actionInProgressProvider, backupSortAndFilterProvider, _publish, BackupFilterButton, build, BackupSortButton, build, build (+19 more)

### Community 22 - "bulk_actions.dart"
Cohesion: 0.13
Nodes (26): backupAllMods, BulkActionsNotifier, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll, _cancelDownloadAndBackupAll (+18 more)

### Community 23 - "library_providers.dart"
Cohesion: 0.08
Nodes (23): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+15 more)

### Community 24 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.09
Nodes (17): _Directory, add, addMod, backups, catalog, container, _linkFolder, main (+9 more)

### Community 25 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 26 - "library.dart"
Cohesion: 0.08
Nodes (24): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetsByType, getCompleteMod, getModBackupStatus, _getModWithBackup (+16 more)

### Community 27 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 28 - "HookConsumerWidget"
Cohesion: 0.12
Nodes (24): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+16 more)

### Community 29 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 30 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 31 - "dart:ui"
Cohesion: 0.08
Nodes (17): CHANGE, getChangelog, showChangelogDialog, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog (+9 more)

### Community 32 - "startup_update.dart"
Cohesion: 0.10
Nodes (15): build, _HelpListTile, icon, onTap, showHelpDialog, title, _checkingManually, child (+7 more)

### Community 33 - "sidebar.dart"
Cohesion: 0.09
Nodes (15): icon, isDisabled, isExpanded, label, onPressed, width, build, DataFolderError (+7 more)

### Community 34 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 35 - "data_folder_error_test.dart"
Cohesion: 0.10
Nodes (17): BackupCache, DataFolder, Storage, error, _Folder, initializeStorage, main, opened (+9 more)

### Community 36 - "desktop_picker_test.dart"
Cohesion: 0.09
Nodes (17): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+9 more)

### Community 37 - "asset_folder_worker.dart"
Cohesion: 0.10
Nodes (19): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, files (+11 more)

### Community 38 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+7 more)

### Community 39 - "existing_backups.dart"
Cohesion: 0.10
Nodes (18): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, files (+10 more)

### Community 40 - "selected_mod_actions_menu.dart"
Cohesion: 0.10
Nodes (15): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+7 more)

### Community 41 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 42 - "ConsumerWidget"
Cohesion: 0.14
Nodes (18): selectedPageProvider, build, HelpMenu, build, Sidebar, build, ToolsMenu, build (+10 more)

### Community 43 - "package:path/path.dart"
Cohesion: 0.11
Nodes (13): main, contents, current, expectEverything, folder, lock, main, makeEarlier (+5 more)

### Community 44 - "asset_index.dart"
Cohesion: 0.11
Nodes (18): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+10 more)

### Community 45 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 46 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 47 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 48 - "app_providers.dart"
Cohesion: 0.12
Nodes (9): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+1 more)

### Community 49 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 50 - "workshop_test.dart"
Cohesion: 0.11
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 51 - "dart:io"
Cohesion: 0.12
Nodes (11): bundledPdfiumPath, contents, build, GridCover, path, checkDocuments, documents, folder (+3 more)

### Community 52 - "data_folder.dart"
Cohesion: 0.12
Nodes (14): _boxes, _copy, DataInUse, _expectSame, _filesToCopy, _isReady, _last, _lockBoxes (+6 more)

### Community 53 - "sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+8 more)

### Community 54 - "delete_assets_test.dart"
Cohesion: 0.12
Nodes (15): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+7 more)

### Community 55 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (14): build, color, confirmBackupAfterCancellation, confirmed, description, _DownloadValidationResultsDialog, icon, issueResults (+6 more)

### Community 56 - "mods_page.dart"
Cohesion: 0.13
Nodes (3): initialModsDirExists, initialSavesDirExists, ModsColumn

### Community 57 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.12
Nodes (12): filePath, getExtensionByType, counts, deleted, deletePlannedAssets, details, exclusive, owners (+4 more)

### Community 58 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 59 - "package:tts_mod_vault/src/storage/storage_providers.dart"
Cohesion: 0.13
Nodes (8): _configurePdfiumModulePath, main, pdfium, pdfrxInitialize, container, entry, file, main

### Community 60 - "StatelessWidget"
Cohesion: 0.13
Nodes (13): _GradientDivider, _SidebarItem, build, HelpTooltip, _PlaceholderTile, _DomainReachabilityResultsDialog, _GroupedResult, _MissingFilesButton (+5 more)

### Community 61 - "asset_folder_worker_test.dart"
Cohesion: 0.13
Nodes (11): AssetFolderWorker, find, folder, main, port, Extension on AssetFolderWorker, _resolve, root (+3 more)

### Community 62 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 63 - "library_identity_test.dart"
Cohesion: 0.13
Nodes (14): _AssetIndex, byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults (+6 more)

### Community 64 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 65 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 66 - "backups_page.dart"
Cohesion: 0.16
Nodes (6): filteredBackupsProvider, BackupsPage, _BackupsTitle, build, BackupsView, build

### Community 67 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 68 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 69 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 70 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 71 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 72 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 73 - "win32_window.cpp"
Cohesion: 0.19
Nodes (4): Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 74 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 75 - "delete_assets.dart"
Cohesion: 0.15
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _ownershipWarning (+3 more)

### Community 76 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 77 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 78 - "release_check.dart"
Cohesion: 0.17
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 79 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (10): assetBundles, audio, empty, ExistingAssetsListsState, images, models, ofType, pdf (+2 more)

### Community 80 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 81 - "backup_sort_and_filter_state.dart"
Cohesion: 0.17
Nodes (10): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel, initial (+2 more)

### Community 82 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 83 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 84 - "sorted_search_test.dart"
Cohesion: 0.17
Nodes (8): build, container, main, _mod, mods, name, read, reads

### Community 85 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 86 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.18
Nodes (7): _maxHeight, _maxWidth, PdfThumbnailRenderer, render, _render, _tail, _RecordingRenderer

### Community 88 - "backup_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover

### Community 89 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 90 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 91 - "bulkActionsProvider"
Cohesion: 0.20
Nodes (11): createBackup, bulkActionsProvider, _BulkActionsDropDownButton, build, BulkActionsProgressBar, filteredModsProvider, selectedModsListProvider, build (+3 more)

### Community 92 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 93 - "WindowClassRegistrar"
Cohesion: 0.18
Nodes (4): Win32Window::Destroy(), WindowClassRegistrar, class_registered_, instance_

### Community 94 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 95 - "package:tts_mod_vault/src/library/loading/library_isolates.dart"
Cohesion: 0.20
Nodes (5): compare, main, main, read, root

### Community 96 - "libraryUrlsProvider"
Cohesion: 0.20
Nodes (10): getModsSharingAsset, _plan, updateUrlPrefixesAllMods, checkAllModAndSaveDomains, getUrlsByMod, _indexEntry, libraryUrlsProvider, updateModInvalidUrls (+2 more)

### Community 97 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 98 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 99 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 102 - "url_extraction_test.dart"
Cohesion: 0.22
Nodes (6): header, left, main, path, readIntoSync, _SlowFile

### Community 103 - "String?"
Cohesion: 0.22
Nodes (5): UpdateChecks, type, fileExists, filePath, url

### Community 104 - "List"
Cohesion: 0.22
Nodes (5): label, subtypes, build, mods, ModsGrid

### Community 105 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 107 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 108 - "package:tts_mod_vault/src/assets/asset_name.dart"
Cohesion: 0.25
Nodes (4): FolderNames, find, main, mapOf

### Community 109 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 110 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 111 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.25
Nodes (3): logs, lowerQuery, where

### Community 112 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 113 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 114 - "import_backup.dart"
Cohesion: 0.29
Nodes (4): importBackupFromPath, importJson, _indexImport, ref

### Community 115 - "log_panel.dart"
Cohesion: 0.33
Nodes (4): filteredLogProvider, build, height, LogPanel

### Community 116 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.33
Nodes (3): backups, BackupsGrid, build

### Community 117 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 118 - "storageProvider"
Cohesion: 0.33
Nodes (6): deleteMod, setAudioVisibility, initializeDirectories, saveDirectories, initializeSettings, storageProvider

### Community 119 - "backups_list.dart"
Cohesion: 0.40
Nodes (3): backups, BackupsList, build

### Community 120 - "mods_list.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsList

### Community 121 - "search.dart"
Cohesion: 0.60
Nodes (3): build, Search, searchQueryProvider

### Community 122 - "settings.dart"
Cohesion: 0.40
Nodes (3): ref, resetToDefaultSettings, saveSettings

### Community 124 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 125 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 126 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 128 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1460 isolated node(s):** `pdfium`, `main`, `pdfrxInitialize`, `_configurePdfiumModulePath`, `build` (+1455 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1637 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **11 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `Size`, `.MessageHandler`, `win32_window.cpp`, `flutter_window.h`, `WindowClassRegistrar`, `FlutterWindow`?**
  _High betweenness centrality (0.030) - this node is a cross-community bridge._
- **What connects `pdfium`, `main`, `pdfrxInitialize` to the rest of the system?**
  _1460 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.020833333333333332 - nodes in this community are weakly interconnected._
- **Why does `FlutterWindow` connect `FlutterWindow` to `Win32Window`, `flutter_window.h`, `.MessageHandler`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **Should `modsProvider` be split into smaller, more focused modules?**
  _Cohesion score 0.07407407407407407 - nodes in this community are weakly interconnected._
- **Why does `modsProvider` connect `modsProvider` to `libraryUrlsProvider`, `directories.dart`, `existing_backups.dart`, `selected_mod_actions_menu.dart`, `ConsumerWidget`, `cleanup.dart`, `import_backup.dart`, `actionInProgressProvider`, `bulk_actions.dart`, `library_providers.dart`, `bulkActionsProvider`, `HookConsumerWidget`?**
  _High betweenness centrality (0.010) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
