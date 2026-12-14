# Graph Report - TTS-Mod-Vault  (2026-12-14)

## Corpus Check
- 193 files · ~70,495 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2071 nodes · 3659 edges · 116 communities (102 shown, 14 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- modsProvider
- backup_restore.dart
- zip_central_directory_reader.dart
- help_dialog.dart
- selected_mod_actions_menu.dart
- bulk_actions.dart
- storage.dart
- library_loader.dart
- mod.dart
- settings_dialog.dart
- library.dart
- download.dart
- existing_backups.dart
- HookConsumerWidget
- actionInProgressProvider
- settings_state.dart
- backup_state.dart
- package:material_ui/material_ui.dart
- mod_context_menu.dart
- pdf_thumbnail_renderer.dart
- package:tts_mod_vault/src/backups/backup_providers.dart
- my_application.cc
- backup_writer.dart
- sort_and_filter.dart
- dart:ui
- select_directories_widget_test.dart
- package:tts_mod_vault/src/library/mod.dart
- delete_assets_test.dart
- win32_window.cpp
- graphify.py
- restore_test.dart
- FlutterWindow
- dart:io
- backup_catalog_test.dart
- selected_mod_view.dart
- library_identity_test.dart
- library_providers.dart
- directories_state.dart
- package:hooks_riverpod/hooks_riverpod.dart
- workshop_install.dart
- AppDelegate
- String?
- package:tts_mod_vault/src/library/library_providers.dart
- workshop_test.dart
- release_check.dart
- delete_assets_state.dart
- sort_and_filter_state.dart
- directories.dart
- Win32Window
- debug_console.dart
- replace_url_dialog.dart
- List
- download_validation_dialog.dart
- pdf_thumbnail.dart
- workshop_file.dart
- utils.cpp
- StatelessWidget
- asset_index.dart
- delete_assets.dart
- backup_lookup.dart
- package:hooks_riverpod/legacy.dart
- bulkActionsProvider
- url_check_results_dialog.dart
- download_by_id_result.dart
- backup_cache.dart
- bulk_actions_state.dart
- mod_update_result.dart
- app_localizations.dart
- backup_sort_and_filter.dart
- cleanup.dart
- backup_sort_and_filter_state.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- url_replacement_preset.dart
- sidebar.dart
- asset_name.dart
- asset_deletion.dart
- existing_backups_state.dart
- import_backup.dart
- desktop_picker.dart
- download_validation_result.dart
- existing_backup.dart
- bulk_results.dart
- bulk_update_results_dialog.dart
- editable_list.dart
- confirmation.dart
- .MessageHandler
- release_check_test.dart
- library_state.dart
- dart:typed_data
- grid_cover.dart
- asset_index_state.dart
- asset_lists.dart
- backup_filename.dart
- download_state.dart
- app_localizations_en.dart
- log_entry.dart
- app.dart
- zip_asset_counter.dart
- mod_url_check_result.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- json_conflict_dialog.dart
- AppLocalizations
- message_progress_indicator.dart
- links.dart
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
2. `settingsProvider` - 42 edges
3. `actionInProgressProvider` - 37 edges
4. `directoriesProvider` - 36 edges
5. `selectedModTypeProvider` - 30 edges
6. `Win32Window` - 26 edges
7. `storageProvider` - 24 edges
8. `downloadProvider` - 18 edges
9. `ModsStateNotifier` - 15 edges
10. `Mod` - 15 edges

## Surprising Connections (you probably didn't know these)
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/library/library.dart
- `_Storage` --implements--> `Storage`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/storage/storage.dart
- `_Storage` --inherits--> `Storage`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/storage/storage.dart
- `_Storage` --inherits--> `Storage`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/storage/storage.dart

## Import Cycles
- None detected.

## Communities (116 total, 14 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, allProcessedMods, allStorageUpdates, assetKeys, assets, _assetUrlRegex, batches, buildAssetListsFromUrls (+89 more)

### Community 1 - "modsProvider"
Cohesion: 0.07
Nodes (52): build, build, SelectDirectoriesWidget, build, SplashPage, ExistingAssetsNotifier, ExistingAssetsListsState, existingAssetListsProvider (+44 more)

### Community 2 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 3 - "zip_central_directory_reader.dart"
Cohesion: 0.04
Nodes (36): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+28 more)

### Community 4 - "help_dialog.dart"
Cohesion: 0.05
Nodes (28): build, _HelpListTile, icon, onTap, showHelpDialog, title, HelpMenu, latestVersion (+20 more)

### Community 5 - "selected_mod_actions_menu.dart"
Cohesion: 0.06
Nodes (32): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+24 more)

### Community 6 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (39): backupProvider, useBackupSnackbar, backupAllMods, BulkActionsNotifier, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll (+31 more)

### Community 7 - "storage.dart"
Cohesion: 0.05
Nodes (42): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+34 more)

### Community 8 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 9 - "mod.dart"
Cohesion: 0.06
Nodes (32): ExistingBackupStatusEnum, label, assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus (+24 more)

### Community 10 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 11 - "library.dart"
Cohesion: 0.07
Nodes (31): DeleteAssetsNotifier, _plan, DeleteAssetsState, checkAllModAndSaveDomains, addSingleMod, build, deleteMod, _findAffectedModsStatic (+23 more)

### Community 12 - "download.dart"
Cohesion: 0.06
Nodes (29): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+21 more)

### Community 13 - "existing_backups.dart"
Cohesion: 0.06
Nodes (24): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+16 more)

### Community 14 - "HookConsumerWidget"
Cohesion: 0.08
Nodes (28): selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage (+20 more)

### Community 15 - "actionInProgressProvider"
Cohesion: 0.11
Nodes (29): actionInProgressProvider, deleteAssetsProvider, backupSortAndFilterProvider, BackupFilterButton, build, BackupSortButton, build, BulkActionsMenu (+21 more)

### Community 16 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 17 - "backup_state.dart"
Cohesion: 0.07
Nodes (28): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+20 more)

### Community 18 - "package:material_ui/material_ui.dart"
Cohesion: 0.08
Nodes (15): darkTheme, buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog, summaryParts, basenameWithoutExtension, getFileNameFromPath (+7 more)

### Community 19 - "mod_context_menu.dart"
Cohesion: 0.12
Nodes (10): asset, showBackupContextMenu, showDownloadResultsDialog, estimatedParentMenuWidth, estimatedSubmenuWidth, horizontalOffset, screenSize, _showBackupSubmenu (+2 more)

### Community 20 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.08
Nodes (17): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize, _acquire, _active (+9 more)

### Community 22 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 23 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 24 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 25 - "dart:ui"
Cohesion: 0.10
Nodes (14): CHANGE, getChangelog, showChangelogDialog, result, showBackupConfirmDialog, BackupLocationChoice, mod, PostBackupDeletionEnum (+6 more)

### Community 26 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (17): BackupCache, _Cache, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize (+9 more)

### Community 27 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.13
Nodes (7): ref, resetMessage, _resolveSources, _runWriter, BulkResult, bulkActionLimited, main

### Community 28 - "delete_assets_test.dart"
Cohesion: 0.09
Nodes (20): Storage, build, bundle, container, deleteUnshared, duplicate, getAllModUrls, getModUrlsBulk (+12 more)

### Community 29 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 30 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 31 - "restore_test.dart"
Cohesion: 0.10
Nodes (17): main, root, send, source, target, write, archive, container (+9 more)

### Community 32 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 33 - "dart:io"
Cohesion: 0.14
Nodes (10): ExistingBackup, backup, build, backup, build, mod, mod, container (+2 more)

### Community 34 - "backup_catalog_test.dart"
Cohesion: 0.10
Nodes (13): add, addMod, backups, catalog, container, main, paths, root (+5 more)

### Community 35 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (14): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+6 more)

### Community 36 - "library_identity_test.dart"
Cohesion: 0.11
Nodes (13): _Directory, byPath, container, failWrites, fixture, main, restart, root (+5 more)

### Community 37 - "library_providers.dart"
Cohesion: 0.10
Nodes (17): allMods, data, filteredMods, list, map, modsByPath, modsState, modType (+9 more)

### Community 38 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 39 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.19
Nodes (4): initialModsDirExists, initialSavesDirExists, message, save

### Community 40 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 41 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 42 - "String?"
Cohesion: 0.11
Nodes (13): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status, cancelled, copyWith (+5 more)

### Community 43 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.16
Nodes (8): asset, type, fixed, fixFilename, index, original, RenameData, showUpdateUrlsDialog

### Community 44 - "workshop_test.dart"
Cohesion: 0.11
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 45 - "release_check.dart"
Cohesion: 0.12
Nodes (9): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag (+1 more)

### Community 46 - "delete_assets_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, currentFile, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo (+8 more)

### Community 47 - "sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+8 more)

### Community 49 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 50 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 51 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 52 - "replace_url_dialog.dart"
Cohesion: 0.14
Nodes (12): Asset, type, fileExists, filePath, AssetTypeEnum, url, asset, assetType (+4 more)

### Community 53 - "List"
Cohesion: 0.14
Nodes (8): label, subtypes, backups, BackupsGrid, build, backups, BackupsList, build

### Community 54 - "download_validation_dialog.dart"
Cohesion: 0.13
Nodes (14): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, icon, issueResults (+6 more)

### Community 55 - "pdf_thumbnail.dart"
Cohesion: 0.14
Nodes (10): asset, build, fileName, icon, iconColor, label, PdfThumbnail, _PlaceholderTile (+2 more)

### Community 56 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 57 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 58 - "StatelessWidget"
Cohesion: 0.14
Nodes (12): _GradientDivider, _SidebarItem, build, HelpTooltip, _DownloadValidationResultsDialog, _GroupedResult, _MissingFilesButton, _OpenImagesViewerButton (+4 more)

### Community 59 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 60 - "delete_assets.dart"
Cohesion: 0.14
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAsset, getModsSharingAssetStatic (+3 more)

### Community 61 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 62 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.16
Nodes (4): initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 63 - "bulkActionsProvider"
Cohesion: 0.18
Nodes (11): bulkActionsProvider, build, _BulkActionsDropDownButton, build, BulkActionsProgressBar, filteredModsProvider, selectedModsListProvider, build (+3 more)

### Community 64 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 65 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 66 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 67 - "bulk_actions_state.dart"
Cohesion: 0.15
Nodes (11): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, label (+3 more)

### Community 68 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 69 - "app_localizations.dart"
Cohesion: 0.17
Nodes (9): appTitle, delegate, isSupported, load, localeName, localizationsDelegates, lookupAppLocalizations, shouldReload (+1 more)

### Community 70 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 71 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 72 - "backup_sort_and_filter_state.dart"
Cohesion: 0.17
Nodes (10): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel, initial (+2 more)

### Community 73 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 74 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 75 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 76 - "sidebar.dart"
Cohesion: 0.18
Nodes (6): icon, isDisabled, isExpanded, label, onPressed, width

### Community 77 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 78 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 79 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 80 - "import_backup.dart"
Cohesion: 0.18
Nodes (5): importBackupFromPath, importJson, _indexImport, ref, height

### Community 81 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 82 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 83 - "existing_backup.dart"
Cohesion: 0.20
Nodes (9): copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath, parentFolderName (+1 more)

### Community 84 - "bulk_results.dart"
Cohesion: 0.20
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 85 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 86 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 87 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 90 - "library_state.dart"
Cohesion: 0.22
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 92 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 93 - "grid_cover.dart"
Cohesion: 0.25
Nodes (4): build, GridCover, path, main

### Community 94 - "asset_index_state.dart"
Cohesion: 0.25
Nodes (6): assetBundles, audio, copyWith, images, models, pdf

### Community 95 - "asset_lists.dart"
Cohesion: 0.25
Nodes (7): assetBundles, AssetLists, audio, copyWith, images, models, pdf

### Community 96 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 97 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 99 - "log_entry.dart"
Cohesion: 0.29
Nodes (5): level, LogEntry, LogLevel, message, timestamp

### Community 101 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 102 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 104 - "json_conflict_dialog.dart"
Cohesion: 0.40
Nodes (3): JsonConflictChoice, result, showJsonConflictDialog

### Community 105 - "AppLocalizations"
Cohesion: 0.40
Nodes (4): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of

### Community 106 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 107 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 108 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 109 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1205 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1200 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1379 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **14 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `FlutterWindow`, `Size`, `.MessageHandler`, `flutter_window.h`, `win32_window.cpp`?**
  _High betweenness centrality (0.029) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1205 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `modsProvider` to `directories.dart`, `settings_dialog.dart`, `library.dart`, `directories_state.dart`?**
  _High betweenness centrality (0.020) - this node is a cross-community bridge._
- **Should `modsProvider` be split into smaller, more focused modules?**
  _Cohesion score 0.07477288609364081 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `modsProvider`?**
  _High betweenness centrality (0.019) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
