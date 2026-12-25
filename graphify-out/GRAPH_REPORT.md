# Graph Report - TTS-Mod-Vault  (2026-12-25)

## Corpus Check
- 208 files · ~81,014 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2328 nodes · 4072 edges · 134 communities (120 shown, 14 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- mod.dart
- startup_update.dart
- bulk_actions.dart
- library_loader.dart
- settingsProvider
- bulk_actions_state.dart
- storage.dart
- download.dart
- asset_file_map.dart
- settings_dialog.dart
- library.dart
- backups_list_item.dart
- modsProvider
- select_directories_widget_test.dart
- HookConsumerWidget
- backup_state.dart
- sidebar.dart
- settings_state.dart
- package:hooks_riverpod/hooks_riverpod.dart
- directoriesProvider
- package:material_ui/material_ui.dart
- package:tts_mod_vault/src/backups/backup_providers.dart
- library_providers.dart
- my_application.cc
- package:tts_mod_vault/src/library/mod.dart
- backup_writer.dart
- package:tts_mod_vault/src/settings/settings_providers.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- graphify.py
- dart:convert
- pdf_thumbnail_test.dart
- restore_test.dart
- package:path/path.dart
- package:flutter_test/flutter_test.dart
- asset_folder_worker.dart
- workshop_test.dart
- asset_folder_worker_test.dart
- selected_mod_view.dart
- directories_state.dart
- package:tts_mod_vault/src/assets/asset.dart
- asset_index.dart
- folder_listing.dart
- zip_central_directory_reader.dart
- workshop_install.dart
- AppDelegate
- asset_urls.dart
- pdf_thumbnail.dart
- app_localizations.dart
- download_validation_dialog.dart
- delete_assets_state.dart
- sort_and_filter_state.dart
- delete_assets_test.dart
- debug_console.dart
- existing_backups.dart
- library_identity_test.dart
- url_extraction_test.dart
- backup_catalog_test.dart
- app_providers.dart
- StatelessWidget
- images_viewer_grid_card.dart
- backup_providers.dart
- workshop_file.dart
- utils.cpp
- asset_lists.dart
- bulkActionsProvider
- asset_index_state.dart
- delete_assets.dart
- backup_lookup.dart
- url_check_results_dialog.dart
- library_urls.dart
- directories.dart
- download_by_id_result.dart
- Win32Window
- win32_window.cpp
- backup_cache.dart
- package:hooks_riverpod/legacy.dart
- mod_update_result.dart
- log_providers.dart
- backup_sort_and_filter.dart
- backup_sort_and_filter_state.dart
- sorted_search_test.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- .MessageHandler
- url_replacement_preset.dart
- asset_name.dart
- cleanup.dart
- asset_deletion.dart
- existing_backups_state.dart
- desktop_picker.dart
- WindowClassRegistrar
- download_validation_result.dart
- FlutterWindow
- library_state.dart
- log_notifier.dart
- editable_list.dart
- confirmation.dart
- backup_thumbnail_test.dart
- .MessageHandler
- main.dart
- List
- files.dart
- dart:io
- dart:typed_data
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- app_localizations_en.dart
- asset_file_map_test.dart
- cleanup_state.dart
- zip_asset_counter.dart
- import_backup.dart
- log_entry.dart
- mod_url_check_result.dart
- log_line_item.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- mods_grid.dart
- mods_list.dart
- message_progress_indicator.dart
- links.dart
- String?
- section_header.dart
- Size
- url_help.dart
- _PresetEditorDialog
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh
- SendPort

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

## Communities (134 total, 14 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (95): allAssets, assetKeys, assets, _assetUrlRegex, buffer, buildAssetListsFromUrls, bytes, chunkSize (+87 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "mod.dart"
Cohesion: 0.04
Nodes (42): ExistingBackupStatusEnum, label, copyWith, ExistingBackup, filename, filepath, fileSize, fileSizeMB (+34 more)

### Community 3 - "startup_update.dart"
Cohesion: 0.06
Nodes (26): App, build, build, _HelpListTile, icon, onTap, showHelpDialog, title (+18 more)

### Community 4 - "bulk_actions.dart"
Cohesion: 0.07
Nodes (36): backupProvider, BackupsPage, BackupsList, useBackupSnackbar, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll (+28 more)

### Community 5 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 6 - "settingsProvider"
Cohesion: 0.10
Nodes (38): actionInProgressProvider, build, ToolsMenu, selectedUrlProvider, AssetsUrl, build, backupSortAndFilterProvider, BackupFilterButton (+30 more)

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

### Community 11 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 12 - "library.dart"
Cohesion: 0.06
Nodes (31): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetListsFromUrls, _getAssetMapByType, _getAssetsByType, getCompleteMod (+23 more)

### Community 13 - "backups_list_item.dart"
Cohesion: 0.08
Nodes (19): JsonConflictChoice, result, showJsonConflictDialog, backup, build, backup, _BackupCover, BackupsListItem (+11 more)

### Community 14 - "modsProvider"
Cohesion: 0.10
Nodes (30): existingAssetListsProvider, CleanupNotifier, startCleanup, DeleteAssetsNotifier, getModsSharingAsset, _plan, DeleteAssetsState, BackupSortAndFilterNotifier (+22 more)

### Community 15 - "select_directories_widget_test.dart"
Cohesion: 0.07
Nodes (24): BackupCache, Storage, _Cache, _Directory, exists, getBackupsDir, getModsDir, getSavesDir (+16 more)

### Community 16 - "HookConsumerWidget"
Cohesion: 0.08
Nodes (29): deleteAssetsProvider, showAssetContextMenu, build, ImagesViewerGridCard, build, ImagesViewerPage, BackupProgressBar, build (+21 more)

### Community 17 - "backup_state.dart"
Cohesion: 0.06
Nodes (30): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+22 more)

### Community 18 - "sidebar.dart"
Cohesion: 0.09
Nodes (15): icon, isDisabled, isExpanded, label, onPressed, width, showBackupContextMenu, message (+7 more)

### Community 19 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 20 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.13
Nodes (7): fixed, fixFilename, index, original, RenameData, bulkActionLimited, showUpdateUrlsDialog

### Community 21 - "directoriesProvider"
Cohesion: 0.11
Nodes (27): build, SelectDirectoriesWidget, build, SplashPage, BackupNotifier, backupCacheProvider, existingBackupsProvider, ExistingBackupsStateNotifier (+19 more)

### Community 22 - "package:material_ui/material_ui.dart"
Cohesion: 0.08
Nodes (9): CHANGE, getChangelog, showChangelogDialog, initialModsDirExists, initialSavesDirExists, darkTheme, ClickablePopupMenuItem, showSnackBar (+1 more)

### Community 23 - "package:tts_mod_vault/src/backups/backup_providers.dart"
Cohesion: 0.10
Nodes (6): filteredBackupsProvider, _BackupsTitle, build, BackupsView, build, main

### Community 24 - "library_providers.dart"
Cohesion: 0.08
Nodes (23): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+15 more)

### Community 25 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 26 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.08
Nodes (20): buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts, Mod, allMods (+12 more)

### Community 27 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 28 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.11
Nodes (6): ref, resetMessage, _resolveSources, _runWriter, selectedMod, main

### Community 29 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 30 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 31 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 32 - "dart:convert"
Cohesion: 0.10
Nodes (12): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag (+4 more)

### Community 33 - "pdf_thumbnail_test.dart"
Cohesion: 0.10
Nodes (15): _maxHeight, _maxWidth, PdfThumbnailRenderer, render, _render, _tail, dispose, disposed (+7 more)

### Community 34 - "restore_test.dart"
Cohesion: 0.10
Nodes (17): main, root, send, source, target, write, archive, container (+9 more)

### Community 35 - "package:path/path.dart"
Cohesion: 0.14
Nodes (9): result, showBackupConfirmDialog, BackupLocationChoice, mod, PostBackupDeletionEnum, initialBehavior, title, build (+1 more)

### Community 36 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.11
Nodes (11): container, entry, file, main, container, main, root, main (+3 more)

### Community 37 - "asset_folder_worker.dart"
Cohesion: 0.10
Nodes (19): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, files (+11 more)

### Community 38 - "workshop_test.dart"
Cohesion: 0.10
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 39 - "asset_folder_worker_test.dart"
Cohesion: 0.11
Nodes (11): AssetFolderWorker, find, folder, main, port, _resolve, root, show (+3 more)

### Community 40 - "selected_mod_view.dart"
Cohesion: 0.11
Nodes (14): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+6 more)

### Community 41 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 42 - "package:tts_mod_vault/src/assets/asset.dart"
Cohesion: 0.12
Nodes (14): Asset, type, fileExists, filePath, AssetTypeEnum, url, asset, type (+6 more)

### Community 43 - "asset_index.dart"
Cohesion: 0.11
Nodes (18): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+10 more)

### Community 44 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 45 - "zip_central_directory_reader.dart"
Cohesion: 0.11
Nodes (18): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+10 more)

### Community 46 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 47 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 48 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 49 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 50 - "app_localizations.dart"
Cohesion: 0.13
Nodes (13): AppLocalizations, _AppLocalizationsDelegate, appTitle, delegate, AppLocalizationsEn, isSupported, load, localeName (+5 more)

### Community 51 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, icon (+7 more)

### Community 52 - "delete_assets_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, currentFile, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo (+8 more)

### Community 53 - "sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+8 more)

### Community 54 - "delete_assets_test.dart"
Cohesion: 0.12
Nodes (15): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+7 more)

### Community 55 - "debug_console.dart"
Cohesion: 0.13
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 56 - "existing_backups.dart"
Cohesion: 0.12
Nodes (14): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+6 more)

### Community 57 - "library_identity_test.dart"
Cohesion: 0.12
Nodes (13): byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults, loadExistingAssetsLists (+5 more)

### Community 58 - "url_extraction_test.dart"
Cohesion: 0.14
Nodes (8): compare, main, header, left, main, path, readIntoSync, _SlowFile

### Community 59 - "backup_catalog_test.dart"
Cohesion: 0.13
Nodes (11): add, addMod, backups, catalog, container, main, paths, root (+3 more)

### Community 60 - "app_providers.dart"
Cohesion: 0.13
Nodes (12): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+4 more)

### Community 61 - "StatelessWidget"
Cohesion: 0.13
Nodes (13): _GradientDivider, _SidebarItem, build, HelpTooltip, _PlaceholderTile, _GroupedResult, _MissingFilesButton, _OpenImagesViewerButton (+5 more)

### Community 63 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 64 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 65 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 66 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 67 - "bulkActionsProvider"
Cohesion: 0.21
Nodes (14): selectedPageProvider, build, Sidebar, build, Vault, cleanupProvider, createBackup, importBackupProvider (+6 more)

### Community 68 - "asset_index_state.dart"
Cohesion: 0.14
Nodes (12): ExistingAssetsNotifier, assetBundles, audio, empty, ExistingAssetsListsState, images, models, ofType (+4 more)

### Community 69 - "delete_assets.dart"
Cohesion: 0.14
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _ownershipWarning (+3 more)

### Community 70 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 71 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 72 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 73 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 74 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 75 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 76 - "win32_window.cpp"
Cohesion: 0.19
Nodes (4): Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 77 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 78 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.18
Nodes (3): ref, resetToDefaultSettings, saveSettings

### Community 79 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 80 - "log_providers.dart"
Cohesion: 0.17
Nodes (7): filteredLogProvider, logs, lowerQuery, where, build, height, LogPanel

### Community 81 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 82 - "backup_sort_and_filter_state.dart"
Cohesion: 0.17
Nodes (10): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel, initial (+2 more)

### Community 83 - "sorted_search_test.dart"
Cohesion: 0.17
Nodes (8): build, container, main, _mod, mods, name, read, reads

### Community 84 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 85 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 87 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 88 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 89 - "cleanup.dart"
Cohesion: 0.18
Nodes (10): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+2 more)

### Community 90 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 91 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 92 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 93 - "WindowClassRegistrar"
Cohesion: 0.18
Nodes (4): Win32Window::Destroy(), WindowClassRegistrar, class_registered_, instance_

### Community 94 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 95 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 96 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 97 - "log_notifier.dart"
Cohesion: 0.20
Nodes (8): _addEntry, addError, addInfo, addSuccess, addWarning, clear, LogNotifier, maxEntries

### Community 98 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 99 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 100 - "backup_thumbnail_test.dart"
Cohesion: 0.20
Nodes (8): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover

### Community 102 - "main.dart"
Cohesion: 0.22
Nodes (6): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize

### Community 103 - "List"
Cohesion: 0.22
Nodes (5): label, subtypes, backups, BackupsGrid, build

### Community 104 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 105 - "dart:io"
Cohesion: 0.25
Nodes (3): build, path, main

### Community 107 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 108 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 109 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 110 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 112 - "asset_file_map_test.dart"
Cohesion: 0.29
Nodes (4): FolderNames, find, main, mapOf

### Community 113 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 114 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 115 - "import_backup.dart"
Cohesion: 0.29
Nodes (4): importBackupFromPath, importJson, _indexImport, ref

### Community 116 - "log_entry.dart"
Cohesion: 0.33
Nodes (4): level, LogLevel, message, timestamp

### Community 117 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 118 - "log_line_item.dart"
Cohesion: 0.33
Nodes (5): LogEntry, build, _copyToClipboard, entry, LogLineItem

### Community 121 - "mods_grid.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsGrid

### Community 122 - "mods_list.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsList

### Community 123 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 124 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 126 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 127 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1410 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1405 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1584 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **14 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `.MessageHandler`, `flutter_window.h`, `win32_window.cpp`, `Size`, `WindowClassRegistrar`, `FlutterWindow`?**
  _High betweenness centrality (0.037) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1410 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.020833333333333332 - nodes in this community are weakly interconnected._
- **Why does `FlutterWindow` connect `FlutterWindow` to `flutter_window.h`, `Win32Window`, `.MessageHandler`?**
  _High betweenness centrality (0.024) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `PostBackupDeletionEnum` connect `package:path/path.dart` to `bulk_actions_state.dart`?**
  _High betweenness centrality (0.021) - this node is a cross-community bridge._
- **Should `mod.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.043478260869565216 - nodes in this community are weakly interconnected._
