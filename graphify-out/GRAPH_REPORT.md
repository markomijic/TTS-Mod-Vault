# Graph Report - TTS-Mod-Vault  (2026-12-25)

## Corpus Check
- 215 files · ~84,486 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2401 nodes · 4187 edges · 128 communities (118 shown, 10 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- modsProvider
- backup_restore.dart
- package:hooks_riverpod/hooks_riverpod.dart
- zip_central_directory_reader.dart
- mod.dart
- backup_state.dart
- library_loader.dart
- sidebar.dart
- bulk_actions.dart
- bulk_url_check_results_dialog.dart
- storage.dart
- asset_file_map.dart
- select_directories_widget_test.dart
- startup_update.dart
- download.dart
- package:tts_mod_vault/src/settings/settings_providers.dart
- backup_catalog_test.dart
- settings_dialog.dart
- settingsProvider
- backups_list_item.dart
- selected_mod_view.dart
- library.dart
- settings_state.dart
- library_providers.dart
- workshop_test.dart
- my_application.cc
- dart:io
- backup_writer.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- data_folder_error_test.dart
- asset_folder_worker.dart
- graphify.py
- desktop_picker_test.dart
- restore_test.dart
- package:material_ui/material_ui.dart
- FlutterWindow
- mods_page.dart
- existing_backups.dart
- directories_state.dart
- data_folder.dart
- HookConsumerWidget
- asset_index.dart
- asset_folder_worker_test.dart
- folder_listing.dart
- pdf_thumbnail.dart
- workshop_install.dart
- win32_window.cpp
- AppDelegate
- bulkActionsProvider
- asset_urls.dart
- delete_assets_state.dart
- sort_and_filter_state.dart
- package:path/path.dart
- delete_assets_test.dart
- download_validation_dialog.dart
- backup_cache.dart
- debug_console.dart
- app_providers.dart
- StatelessWidget
- backup_providers.dart
- library_identity_test.dart
- Win32Window
- workshop_file.dart
- bulk_actions_state.dart
- utils.cpp
- asset_lists.dart
- List
- backup_lookup.dart
- library_urls.dart
- directories.dart
- download_by_id_result.dart
- data_folder_test.dart
- delete_assets.dart
- backup_sort_and_filter_state.dart
- package:hooks_riverpod/legacy.dart
- mod_update_result.dart
- url_check_results_dialog.dart
- selected_mod_actions_menu.dart
- sorted_search_test.dart
- app_localizations.dart
- backup_sort_and_filter.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- pdf_thumbnail_renderer.dart
- release_check.dart
- asset_index_state.dart
- cleanup.dart
- pdf_thumbnail_test.dart
- ConsumerWidget
- custom_tooltip.dart
- backup_thumbnail_test.dart
- url_replacement_preset.dart
- String?
- asset_name.dart
- asset_deletion.dart
- existing_backups_state.dart
- import_backup.dart
- library_state.dart
- editable_list.dart
- confirmation.dart
- .MessageHandler
- dart:convert
- .Create
- dart:typed_data
- package:tts_mod_vault/src/assets/asset_name.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- String get
- shared_asset_helpers.dart
- zip_asset_counter.dart
- package:flutter/services.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- asset.dart
- backups_list.dart
- AppLocalizations
- message_progress_indicator.dart
- links.dart
- section_header.dart
- return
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

## Communities (128 total, 10 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (95): allAssets, assetKeys, assets, _assetUrlRegex, buffer, buildAssetListsFromUrls, bytes, chunkSize (+87 more)

### Community 1 - "modsProvider"
Cohesion: 0.07
Nodes (56): build, SelectDirectoriesWidget, build, SplashPage, ExistingAssetsNotifier, existingAssetListsProvider, CleanupNotifier, DeleteAssetsNotifier (+48 more)

### Community 2 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 3 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.10
Nodes (9): message, bulkActionLimited, Mod, selectedMod, mod, save, main, main (+1 more)

### Community 4 - "zip_central_directory_reader.dart"
Cohesion: 0.04
Nodes (38): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+30 more)

### Community 5 - "mod.dart"
Cohesion: 0.04
Nodes (42): ExistingBackupStatusEnum, label, copyWith, ExistingBackup, filename, filepath, fileSize, fileSizeMB (+34 more)

### Community 6 - "backup_state.dart"
Cohesion: 0.05
Nodes (39): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+31 more)

### Community 7 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 8 - "sidebar.dart"
Cohesion: 0.09
Nodes (15): icon, isDisabled, isExpanded, label, onPressed, width, asset, showBackupContextMenu (+7 more)

### Community 9 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (38): backupProvider, useBackupSnackbar, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+30 more)

### Community 10 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.05
Nodes (30): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains, navigator, presentDownloads, presentUpdates (+22 more)

### Community 11 - "storage.dart"
Cohesion: 0.05
Nodes (37): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+29 more)

### Community 12 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, AssetFileMap, _bytes, _candidate, containsKey, _current, empty (+24 more)

### Community 13 - "select_directories_widget_test.dart"
Cohesion: 0.06
Nodes (20): App, build, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize (+12 more)

### Community 14 - "startup_update.dart"
Cohesion: 0.06
Nodes (24): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, DataFolderError (+16 more)

### Community 15 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 16 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.08
Nodes (16): initialModsDirExists, initialSavesDirExists, fixed, fixFilename, index, original, RenameData, BackupLocationChoice (+8 more)

### Community 17 - "backup_catalog_test.dart"
Cohesion: 0.07
Nodes (21): main, _Directory, add, addMod, backups, catalog, container, _linkFolder (+13 more)

### Community 18 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 19 - "settingsProvider"
Cohesion: 0.12
Nodes (33): actionInProgressProvider, build, ToolsMenu, selectedUrlProvider, AssetsUrl, build, backupSortAndFilterProvider, _publish (+25 more)

### Community 20 - "backups_list_item.dart"
Cohesion: 0.08
Nodes (17): JsonConflictChoice, result, showJsonConflictDialog, backup, BackupsGridCard, build, backup, _BackupCover (+9 more)

### Community 21 - "selected_mod_view.dart"
Cohesion: 0.08
Nodes (22): Asset, AssetTypeEnum, asset, type, asset, _AssetItem, assets, assetType (+14 more)

### Community 22 - "library.dart"
Cohesion: 0.07
Nodes (28): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetListsFromUrls, _getAssetMapByType, _getAssetsByType, getCompleteMod (+20 more)

### Community 23 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 24 - "library_providers.dart"
Cohesion: 0.07
Nodes (24): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+16 more)

### Community 25 - "workshop_test.dart"
Cohesion: 0.08
Nodes (17): dio, main, adapter, container, dio, fields, fileStatus, main (+9 more)

### Community 26 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 27 - "dart:io"
Cohesion: 0.09
Nodes (15): bundledPdfiumPath, contents, setUpPdfium, build, GridCover, path, main, read (+7 more)

### Community 28 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 29 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 30 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 31 - "data_folder_error_test.dart"
Cohesion: 0.09
Nodes (17): DataFolder, Storage, emptyError, error, _Folder, initializeStorage, main, opened (+9 more)

### Community 32 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (21): add, AssetFolderResult, AssetFolderWorker, cancel, _cancelled, _countAssets, existing, _fail (+13 more)

### Community 33 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 34 - "desktop_picker_test.dart"
Cohesion: 0.09
Nodes (17): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+9 more)

### Community 35 - "restore_test.dart"
Cohesion: 0.10
Nodes (17): main, root, send, source, target, write, archive, container (+9 more)

### Community 36 - "package:material_ui/material_ui.dart"
Cohesion: 0.10
Nodes (9): CHANGE, getChangelog, showChangelogDialog, darkTheme, result, showBackupConfirmDialog, ClickablePopupMenuItem, showSnackBar (+1 more)

### Community 37 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 38 - "mods_page.dart"
Cohesion: 0.11
Nodes (6): filteredBackupsProvider, BackupsPage, _BackupsTitle, build, BackupsView, build

### Community 39 - "existing_backups.dart"
Cohesion: 0.10
Nodes (18): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, files (+10 more)

### Community 40 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 41 - "data_folder.dart"
Cohesion: 0.11
Nodes (16): _boxes, cause, _copy, CopyFailed, DataInUse, _expectSame, _filesToCopy, _isReady (+8 more)

### Community 42 - "HookConsumerWidget"
Cohesion: 0.15
Nodes (18): deleteAssetsProvider, showAssetContextMenu, build, ImagesViewerGridCard, build, ImagesViewerPage, BackupProgressBar, build (+10 more)

### Community 43 - "asset_index.dart"
Cohesion: 0.11
Nodes (18): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+10 more)

### Community 44 - "asset_folder_worker_test.dart"
Cohesion: 0.11
Nodes (9): find, folder, main, port, _resolve, root, show, summarize (+1 more)

### Community 45 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 46 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 47 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 48 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::GetClientArea(), Win32Window::GetHandle(), Win32Window::Show(), EnableNonClientDpiScaling, WindowClassRegistrar, class_registered_, instance_

### Community 49 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 50 - "bulkActionsProvider"
Cohesion: 0.16
Nodes (18): selectedPageProvider, build, build, Sidebar, build, StartupUpdatePrompt, updateChecksProvider, build (+10 more)

### Community 51 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 52 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 53 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 54 - "package:path/path.dart"
Cohesion: 0.11
Nodes (12): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl, checkDocuments, documents (+4 more)

### Community 55 - "delete_assets_test.dart"
Cohesion: 0.11
Nodes (16): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+8 more)

### Community 56 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (14): build, color, confirmBackupAfterCancellation, confirmed, description, _DownloadValidationResultsDialog, icon, issueResults (+6 more)

### Community 57 - "backup_cache.dart"
Cohesion: 0.13
Nodes (12): BackupCache, _box, _boxName, cacheKey, clear, getAll, initialize, _initialized (+4 more)

### Community 58 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 59 - "app_providers.dart"
Cohesion: 0.13
Nodes (12): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+4 more)

### Community 60 - "StatelessWidget"
Cohesion: 0.13
Nodes (13): _GradientDivider, _SidebarItem, build, HelpTooltip, _PlaceholderTile, _DomainReachabilityResultsDialog, _GroupedResult, _MissingFilesButton (+5 more)

### Community 61 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 62 - "library_identity_test.dart"
Cohesion: 0.13
Nodes (14): _AssetIndex, byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults (+6 more)

### Community 63 - "Win32Window"
Cohesion: 0.17
Nodes (7): FlutterWindow::OnCreate(), Win32Window::Destroy(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 64 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 65 - "bulk_actions_state.dart"
Cohesion: 0.14
Nodes (12): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+4 more)

### Community 66 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 67 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 68 - "List"
Cohesion: 0.14
Nodes (8): label, subtypes, build, mods, ModsGrid, build, mods, ModsList

### Community 69 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 70 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 71 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 72 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 73 - "data_folder_test.dart"
Cohesion: 0.14
Nodes (12): contents, current, expectEverything, folder, lock, main, makeEarlier, old (+4 more)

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

### Community 78 - "url_check_results_dialog.dart"
Cohesion: 0.15
Nodes (12): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, showUrlCheckResults (+4 more)

### Community 79 - "selected_mod_actions_menu.dart"
Cohesion: 0.15
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 80 - "sorted_search_test.dart"
Cohesion: 0.15
Nodes (9): build, container, _Library, main, _mod, mods, name, read (+1 more)

### Community 81 - "app_localizations.dart"
Cohesion: 0.17
Nodes (9): appTitle, delegate, isSupported, load, localeName, localizationsDelegates, lookupAppLocalizations, shouldReload (+1 more)

### Community 82 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 83 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.17
Nodes (6): filePath, getExtensionByType, ref, resetMessage, _resolveSources, _runWriter

### Community 84 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.17
Nodes (8): _maxHeight, _maxWidth, PdfThumbnailRenderer, _ready, render, _render, _tail, _RecordingRenderer

### Community 85 - "release_check.dart"
Cohesion: 0.17
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 86 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (10): assetBundles, audio, empty, ExistingAssetsListsState, images, models, ofType, pdf (+2 more)

### Community 87 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 88 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 89 - "ConsumerWidget"
Cohesion: 0.20
Nodes (7): HelpMenu, DownloadProgressBar, UrlCheckProgressBar, filteredModsProvider, ModsColumn, build, ModsView

### Community 90 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 91 - "backup_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover

### Community 92 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 93 - "String?"
Cohesion: 0.18
Nodes (7): UpdateChecks, CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 94 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 95 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 96 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 97 - "import_backup.dart"
Cohesion: 0.18
Nodes (5): importBackupFromPath, importJson, _indexImport, ref, height

### Community 98 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 99 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 100 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 102 - "dart:convert"
Cohesion: 0.22
Nodes (3): main, compare, main

### Community 103 - ".Create"
Cohesion: 0.22
Nodes (5): Scale(), Size, height, width, Win32Window::Win32Window()

### Community 105 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 106 - "package:tts_mod_vault/src/assets/asset_name.dart"
Cohesion: 0.25
Nodes (4): FolderNames, find, main, mapOf

### Community 107 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 108 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 109 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 111 - "shared_asset_helpers.dart"
Cohesion: 0.29
Nodes (6): buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 112 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 113 - "package:flutter/services.dart"
Cohesion: 0.29
Nodes (4): copyToClipboard, setData, showSnackBarAfterCopying, main

### Community 115 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.33
Nodes (3): backups, BackupsGrid, build

### Community 116 - "asset.dart"
Cohesion: 0.40
Nodes (4): type, fileExists, filePath, url

### Community 117 - "backups_list.dart"
Cohesion: 0.40
Nodes (3): backups, BackupsList, build

### Community 118 - "AppLocalizations"
Cohesion: 0.40
Nodes (4): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of

### Community 119 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 120 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 121 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

## Knowledge Gaps
- **1461 isolated node(s):** `main`, `build`, `AppPage`, `modsAsyncValue`, `downloadBusy` (+1456 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1637 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **10 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `.MessageHandler`, `FlutterWindow`, `.Create`, `flutter_window.h`, `win32_window.cpp`?**
  _High betweenness centrality (0.025) - this node is a cross-community bridge._
- **What connects `main`, `build`, `AppPage` to the rest of the system?**
  _1461 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.020833333333333332 - nodes in this community are weakly interconnected._
- **Why does `FlutterWindow` connect `FlutterWindow` to `flutter_window.h`, `Win32Window`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **Should `modsProvider` be split into smaller, more focused modules?**
  _Cohesion score 0.06545879602571596 - nodes in this community are weakly interconnected._
- **Why does `PostBackupDeletionEnum` connect `package:tts_mod_vault/src/settings/settings_providers.dart` to `bulk_actions_state.dart`?**
  _High betweenness centrality (0.009) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.038461538461538464 - nodes in this community are weakly interconnected._
