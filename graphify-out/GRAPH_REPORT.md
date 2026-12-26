# Graph Report - TTS-Mod-Vault  (2026-12-26)

## Corpus Check
- 225 files · ~94,054 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2588 nodes · 4588 edges · 146 communities (134 shown, 12 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- settingsProvider
- library.dart
- mod.dart
- library_loader.dart
- storage.dart
- package:tts_mod_vault/src/library/mod.dart
- delete_assets.dart
- bulk_actions.dart
- HookConsumerWidget
- download.dart
- settings_dialog.dart
- backups_list_item.dart
- backup_state.dart
- asset_file_map.dart
- dart:io
- settings_state.dart
- package:material_ui/material_ui.dart
- dart:ui
- library_providers.dart
- backup_writer.dart
- my_application.cc
- bulk_backup_test.dart
- mods_page.dart
- log_test.dart
- select_directories_widget_test.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- log_entry.dart
- package:hooks_riverpod/hooks_riverpod.dart
- data_folder_error_test.dart
- restore_test.dart
- selected_mod_actions_menu.dart
- win32_window.cpp
- graphify.py
- desktop_picker_test.dart
- data_folder_test.dart
- FlutterWindow
- asset_folder_worker.dart
- zip_central_directory_reader.dart
- selected_mod_view.dart
- directories_state.dart
- workshop_install.dart
- help_dialog.dart
- log_panel_test.dart
- asset_index.dart
- folder_listing.dart
- pdf_thumbnail.dart
- existing_backups.dart
- AppDelegate
- log.dart
- data_folder.dart
- logProvider
- asset_urls.dart
- delete_assets_state.dart
- backup_target.dart
- mod_context_menu.dart
- bulk_url_check_results_dialog.dart
- sort_and_filter_state.dart
- log_panel.dart
- delete_assets_test.dart
- download_validation_dialog.dart
- log_file.dart
- workshop_test.dart
- dart:convert
- backup_thumbnail_test.dart
- String?
- StatelessWidget
- modsProvider
- log_panel_state.dart
- Win32Window
- ConsumerWidget
- backup.dart
- debug_console.dart
- asset_folder_worker_test.dart
- backup_providers.dart
- library_identity_test.dart
- workshop_file.dart
- bulk_actions_state.dart
- utils.cpp
- asset_lists.dart
- backup_lookup.dart
- url_check_results_dialog.dart
- library_urls.dart
- directories.dart
- download_by_id_result.dart
- backup_cache.dart
- dart:typed_data
- sidebar.dart
- backup_sort_and_filter_state.dart
- mod_update_result.dart
- mods_grid.dart
- app_localizations.dart
- backup_sort_and_filter.dart
- return
- error_message.dart
- import_backup.dart
- asset_index_state.dart
- pdf_thumbnail_test.dart
- sorted_search_test.dart
- custom_tooltip.dart
- pdf_thumbnail_renderer.dart
- int get
- asset_name.dart
- cleanup.dart
- asset_deletion.dart
- package:path/path.dart
- backup_catalog_test.dart
- download_validation_result.dart
- app_providers.dart
- List
- existing_backups_state.dart
- bulk_update_results_dialog.dart
- library_state.dart
- log_entry_row.dart
- editable_list.dart
- confirmation.dart
- .MessageHandler
- files.dart
- String get
- package:dio/dio.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- startup_update.dart
- asset_file_map_test.dart
- shared_asset_helpers.dart
- zip_asset_counter.dart
- bundled_pdfium.dart
- AppLocalizations
- message_progress_indicator.dart
- links.dart
- asset_extension.dart
- section_header.dart
- Size
- url_help.dart
- clickable_popup_menu_item.dart
- _PresetEditorDialog
- AssetFileMap
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 58 edges
2. `settingsProvider` - 44 edges
3. `actionInProgressProvider` - 39 edges
4. `logProvider` - 38 edges
5. `directoriesProvider` - 34 edges
6. `selectedModTypeProvider` - 31 edges
7. `Win32Window` - 26 edges
8. `downloadProvider` - 18 edges
9. `ModsStateNotifier` - 18 edges
10. `libraryUrlsProvider` - 18 edges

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

## Communities (146 total, 12 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, assetKeys, assets, _assetUrlRegex, before, buffer, buildAssetListsFromUrls, bytes (+89 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "settingsProvider"
Cohesion: 0.08
Nodes (47): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, ToolsMenu (+39 more)

### Community 3 - "library.dart"
Cohesion: 0.05
Nodes (45): startCleanup, getModsSharingAsset, _plan, updateUrlPrefixesAllMods, checkAllModAndSaveDomains, addSingleMod, build, deleteMod (+37 more)

### Community 4 - "mod.dart"
Cohesion: 0.04
Nodes (43): ExistingBackupStatusEnum, isBackupOutOfDate, label, copyWith, ExistingBackup, filename, filepath, fileSize (+35 more)

### Community 5 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 6 - "storage.dart"
Cohesion: 0.05
Nodes (39): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+31 more)

### Community 7 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.08
Nodes (10): bulkActionLimited, navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results, selectedMod (+2 more)

### Community 8 - "delete_assets.dart"
Cohesion: 0.08
Nodes (22): Asset, AssetTypeEnum, build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic (+14 more)

### Community 9 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (35): backupProvider, build, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+27 more)

### Community 10 - "HookConsumerWidget"
Cohesion: 0.10
Nodes (36): actionInProgressProvider, deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard (+28 more)

### Community 11 - "download.dart"
Cohesion: 0.06
Nodes (32): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+24 more)

### Community 12 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 13 - "backups_list_item.dart"
Cohesion: 0.08
Nodes (18): JsonConflictChoice, result, showJsonConflictDialog, backup, BackupsGridCard, build, backup, _BackupCover (+10 more)

### Community 14 - "backup_state.dart"
Cohesion: 0.06
Nodes (32): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+24 more)

### Community 15 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 16 - "dart:io"
Cohesion: 0.08
Nodes (16): failureReason, build, GridCover, path, main, mod, root, target (+8 more)

### Community 17 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 18 - "package:material_ui/material_ui.dart"
Cohesion: 0.10
Nodes (12): darkTheme, fixed, fixFilename, index, original, RenameData, modToRevealProvider, path (+4 more)

### Community 19 - "dart:ui"
Cohesion: 0.09
Nodes (16): CHANGE, getChangelog, showChangelogDialog, initialModsDirExists, initialSavesDirExists, result, showBackupConfirmDialog, BackupLocationChoice (+8 more)

### Community 20 - "library_providers.dart"
Cohesion: 0.08
Nodes (23): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+15 more)

### Community 21 - "backup_writer.dart"
Cohesion: 0.08
Nodes (22): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+14 more)

### Community 22 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 23 - "bulk_backup_test.dart"
Cohesion: 0.08
Nodes (18): main, addBackup, addMod, backups, container, load, main, names (+10 more)

### Community 24 - "mods_page.dart"
Cohesion: 0.09
Nodes (6): filteredBackupsProvider, BackupsPage, _BackupsTitle, build, BackupsView, build

### Community 25 - "log_test.dart"
Cohesion: 0.08
Nodes (17): entries, folder, levels, query, text, color, icon, backups (+9 more)

### Community 26 - "select_directories_widget_test.dart"
Cohesion: 0.08
Nodes (20): BackupCache, _Cache, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize (+12 more)

### Community 27 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 28 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 29 - "log_entry.dart"
Cohesion: 0.08
Nodes (21): ModTypeEnum, _clock, contains, _date, details, id, _indent, isProblem (+13 more)

### Community 30 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.15
Nodes (7): isHidden, mod, true, main, container, main, root

### Community 31 - "data_folder_error_test.dart"
Cohesion: 0.09
Nodes (19): DataFolder, Storage, emptyError, error, _Folder, initializeStorage, main, opened (+11 more)

### Community 32 - "restore_test.dart"
Cohesion: 0.09
Nodes (17): main, root, send, source, target, write, archive, container (+9 more)

### Community 33 - "selected_mod_actions_menu.dart"
Cohesion: 0.09
Nodes (17): Mod, allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result (+9 more)

### Community 34 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 35 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 36 - "desktop_picker_test.dart"
Cohesion: 0.09
Nodes (17): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+9 more)

### Community 37 - "data_folder_test.dart"
Cohesion: 0.10
Nodes (15): contents, current, expectEverything, folder, lock, main, makeEarlier, old (+7 more)

### Community 38 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 39 - "asset_folder_worker.dart"
Cohesion: 0.10
Nodes (19): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, files (+11 more)

### Community 40 - "zip_central_directory_reader.dart"
Cohesion: 0.10
Nodes (18): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+10 more)

### Community 41 - "selected_mod_view.dart"
Cohesion: 0.11
Nodes (14): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+6 more)

### Community 42 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 43 - "workshop_install.dart"
Cohesion: 0.10
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 44 - "help_dialog.dart"
Cohesion: 0.12
Nodes (11): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, HelpMenu (+3 more)

### Community 45 - "log_panel_test.dart"
Cohesion: 0.11
Nodes (12): App, build, container, log, main, mods, named, open (+4 more)

### Community 46 - "asset_index.dart"
Cohesion: 0.11
Nodes (18): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+10 more)

### Community 47 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 48 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 49 - "existing_backups.dart"
Cohesion: 0.11
Nodes (17): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+9 more)

### Community 50 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 51 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 52 - "data_folder.dart"
Cohesion: 0.12
Nodes (16): _boxes, cause, _copy, CopyFailed, DataInUse, _expectSame, _filesToCopy, _isReady (+8 more)

### Community 53 - "logProvider"
Cohesion: 0.16
Nodes (18): selectedPageProvider, build, Vault, deleteBackup, _indexImport, logFailedRenames, _logLoaded, saveAsMod (+10 more)

### Community 54 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 55 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 56 - "backup_target.dart"
Cohesion: 0.12
Nodes (17): BulkBackupPlan, file, FileVersion, folder, isKnown, isPathTaken, _isUnchanged, KeepBackup (+9 more)

### Community 57 - "mod_context_menu.dart"
Cohesion: 0.13
Nodes (9): showBackupContextMenu, showDownloadResultsDialog, estimatedParentMenuWidth, estimatedSubmenuWidth, horizontalOffset, screenSize, _showBackupSubmenu, submenuPosition (+1 more)

### Community 58 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.11
Nodes (16): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains, build, _buildSummary, _buildSummaryItem (+8 more)

### Community 59 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 60 - "log_panel.dart"
Cohesion: 0.11
Nodes (12): child, count, icon, isOn, isOpen, level, onDone, onDrag (+4 more)

### Community 61 - "delete_assets_test.dart"
Cohesion: 0.11
Nodes (16): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+8 more)

### Community 62 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+7 more)

### Community 63 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 64 - "workshop_test.dart"
Cohesion: 0.12
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 65 - "dart:convert"
Cohesion: 0.12
Nodes (9): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag (+1 more)

### Community 66 - "backup_thumbnail_test.dart"
Cohesion: 0.13
Nodes (10): backups, build, bytes, decodedSize, image, main, picture, recorder (+2 more)

### Community 67 - "String?"
Cohesion: 0.12
Nodes (11): UpdateChecks, type, fileExists, filePath, url, CleanUpState, CleanUpStatusEnum, copyWith (+3 more)

### Community 68 - "StatelessWidget"
Cohesion: 0.12
Nodes (14): build, HelpTooltip, _PlaceholderTile, _ResultHeading, _MissingFilesButton, _OpenImagesViewerButton, _LevelButton, _ResizeHandle (+6 more)

### Community 69 - "modsProvider"
Cohesion: 0.22
Nodes (15): modsProvider, modsSearchQueryProvider, multiModsProvider, revealMod, build, build, build, build (+7 more)

### Community 70 - "log_panel_state.dart"
Cohesion: 0.13
Nodes (14): copyWith, height, isOpen, levels, LogPanelNotifier, LogPanelState, maxHeight, minHeight (+6 more)

### Community 71 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 72 - "ConsumerWidget"
Cohesion: 0.14
Nodes (14): DeleteAssetsNotifier, BackupsList, bulkActionsProvider, _BulkActionsDropDownButton, build, BulkActionsProgressBar, filteredModsProvider, selectedModsListProvider (+6 more)

### Community 73 - "backup.dart"
Cohesion: 0.14
Nodes (7): createBackup, ref, _resolveSources, _runWriter, ref, resetToDefaultSettings, saveSettings

### Community 74 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 75 - "asset_folder_worker_test.dart"
Cohesion: 0.13
Nodes (11): AssetFolderWorker, find, folder, main, port, Extension on AssetFolderWorker, _resolve, root (+3 more)

### Community 76 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 77 - "library_identity_test.dart"
Cohesion: 0.13
Nodes (14): _AssetIndex, byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults (+6 more)

### Community 78 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 79 - "bulk_actions_state.dart"
Cohesion: 0.14
Nodes (12): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+4 more)

### Community 80 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 81 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 82 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 83 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 84 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 85 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 86 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 87 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 88 - "dart:typed_data"
Cohesion: 0.18
Nodes (7): compare, main, header, left, main, path, readIntoSync

### Community 89 - "sidebar.dart"
Cohesion: 0.15
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 90 - "backup_sort_and_filter_state.dart"
Cohesion: 0.15
Nodes (11): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel (+3 more)

### Community 91 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 92 - "mods_grid.dart"
Cohesion: 0.15
Nodes (8): build, crossAxisCount, _Grid, mods, ModsGrid, build, mods, ModsList

### Community 93 - "app_localizations.dart"
Cohesion: 0.17
Nodes (9): appTitle, delegate, isSupported, load, localeName, localizationsDelegates, lookupAppLocalizations, shouldReload (+1 more)

### Community 94 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 95 - "return"
Cohesion: 0.17
Nodes (4): dio, dioProvider, dio, main

### Community 96 - "error_message.dart"
Cohesion: 0.17
Nodes (9): build, DataFolderError, error, onRetry, onStartWithout, build, e, ErrorMessage (+1 more)

### Community 97 - "import_backup.dart"
Cohesion: 0.18
Nodes (3): importBackupFromPath, importJson, ref

### Community 98 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (10): assetBundles, audio, empty, ExistingAssetsListsState, images, models, ofType, pdf (+2 more)

### Community 99 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 100 - "sorted_search_test.dart"
Cohesion: 0.17
Nodes (9): build, container, _Library, main, _mod, mods, name, read (+1 more)

### Community 101 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 102 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.18
Nodes (8): _maxHeight, _maxWidth, PdfThumbnailRenderer, _ready, render, _render, _tail, _RecordingRenderer

### Community 103 - "int get"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 104 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 105 - "cleanup.dart"
Cohesion: 0.18
Nodes (10): assetType, cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, filesToDelete (+2 more)

### Community 106 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 107 - "package:path/path.dart"
Cohesion: 0.18
Nodes (7): checkDocuments, documents, folder, _name, supportFolder, usualDataFolder, main

### Community 108 - "backup_catalog_test.dart"
Cohesion: 0.18
Nodes (9): add, addMod, backups, catalog, container, _linkFolder, main, paths (+1 more)

### Community 109 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 110 - "app_providers.dart"
Cohesion: 0.20
Nodes (9): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+1 more)

### Community 111 - "List"
Cohesion: 0.20
Nodes (6): fileLabel, label, subtypes, backups, BackupsGrid, build

### Community 112 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 113 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 114 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 115 - "log_entry_row.dart"
Cohesion: 0.20
Nodes (8): LogEntry, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod, onToggle

### Community 116 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 117 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 119 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 120 - "String get"
Cohesion: 0.25
Nodes (3): appTitle, countOf, formatTimestamp

### Community 122 - "package:dio/dio.dart"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 123 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 124 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 125 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 126 - "startup_update.dart"
Cohesion: 0.29
Nodes (6): _checkingManually, child, clear, manual, start, _startup

### Community 127 - "asset_file_map_test.dart"
Cohesion: 0.29
Nodes (4): FolderNames, find, main, mapOf

### Community 129 - "shared_asset_helpers.dart"
Cohesion: 0.29
Nodes (6): buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 130 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 131 - "bundled_pdfium.dart"
Cohesion: 0.40
Nodes (3): bundledPdfiumPath, contents, setUpPdfium

### Community 132 - "AppLocalizations"
Cohesion: 0.40
Nodes (4): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of

### Community 134 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 135 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 137 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 138 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1594 isolated node(s):** `main`, `build`, `AppPage`, `modsAsyncValue`, `downloadBusy` (+1589 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1767 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **12 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `win32_window.cpp`, `FlutterWindow`, `Size`, `.MessageHandler`, `flutter_window.h`?**
  _High betweenness centrality (0.021) - this node is a cross-community bridge._
- **What connects `main`, `build`, `AppPage` to the rest of the system?**
  _1594 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `FlutterWindow` connect `FlutterWindow` to `flutter_window.h`, `Win32Window`?**
  _High betweenness centrality (0.013) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.038461538461538464 - nodes in this community are weakly interconnected._
- **Why does `BulkActionsNotifier` connect `settingsProvider` to `library.dart`, `modsProvider`, `bulk_actions.dart`, `HookConsumerWidget`, `bulk_actions_state.dart`, `logProvider`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **Should `settingsProvider` be split into smaller, more focused modules?**
  _Cohesion score 0.07908163265306123 - nodes in this community are weakly interconnected._
