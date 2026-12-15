# Graph Report - TTS-Mod-Vault  (2026-12-15)

## Corpus Check
- 194 files · ~71,068 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2076 nodes · 3669 edges · 131 communities (113 shown, 18 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- library.dart
- HookConsumerWidget
- storage.dart
- modsProvider
- zip_central_directory_reader.dart
- library_loader.dart
- download.dart
- settings_dialog.dart
- bulk_actions.dart
- package:path/path.dart
- package:hooks_riverpod/hooks_riverpod.dart
- mod.dart
- settings_state.dart
- backup_state.dart
- selected_mod_action_buttons.dart
- sort_and_filter.dart
- my_application.cc
- mods_page.dart
- backup_writer.dart
- select_directories_widget_test.dart
- help_dialog.dart
- delete_assets_test.dart
- graphify.py
- restore_test.dart
- selected_mod_view.dart
- package:material_ui/material_ui.dart
- release_check.dart
- library_identity_test.dart
- package:flutter_hooks/flutter_hooks.dart
- backups_grid_card.dart
- library_providers.dart
- directories_state.dart
- pdf_thumbnail_renderer.dart
- workshop_install.dart
- AppDelegate
- selected_mod_actions_menu.dart
- workshop_test.dart
- delete_assets_state.dart
- package:tts_mod_vault/src/library/mod.dart
- sort_and_filter_state.dart
- existing_backups.dart
- bulkActionsProvider
- images_viewer_grid_card.dart
- download_validation_dialog.dart
- directories.dart
- dart:io
- debug_console.dart
- backup_providers.dart
- pdf_thumbnail.dart
- workshop_file.dart
- utils.cpp
- StatelessWidget
- replace_url_dialog.dart
- asset_index.dart
- delete_assets.dart
- backup_sort_and_filter_state.dart
- backup_lookup.dart
- download_by_id_result.dart
- Win32Window
- win32_window.cpp
- backup_cache.dart
- bulk_actions_state.dart
- package:tts_mod_vault/src/storage/storage_providers.dart
- mod_update_result.dart
- url_check_results_dialog.dart
- app_localizations.dart
- backup_sort_and_filter.dart
- selectedModProvider
- cleanup.dart
- bulk_url_check_results_dialog.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- .MessageHandler
- url_replacement_preset.dart
- sidebar.dart
- asset_name.dart
- asset_deletion.dart
- existing_backups_state.dart
- desktop_picker.dart
- WindowClassRegistrar
- download_validation_result.dart
- FlutterWindow
- app_providers.dart
- existing_backup.dart
- bulk_update_results_dialog.dart
- mod_context_menu.dart
- editable_list.dart
- confirmation.dart
- backup_catalog_test.dart
- .MessageHandler
- List
- library_state.dart
- files.dart
- dart:typed_data
- main.dart
- asset_index_state.dart
- asset_lists.dart
- backup_filename.dart
- import_backup.dart
- import_backup_state.dart
- download_state.dart
- app_localizations_en.dart
- app.dart
- cleanup_state.dart
- zip_asset_counter.dart
- log_entry.dart
- mod_url_check_result.dart
- log_line_item.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- backups_list.dart
- mods_grid.dart
- mods_list.dart
- AppLocalizations
- message_progress_indicator.dart
- links.dart
- section_header.dart
- Size
- backup_status.dart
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

## Communities (131 total, 18 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (96): allAssets, allProcessedMods, allStorageUpdates, assetKeys, assets, _assetUrlRegex, batches, buildAssetListsFromUrls (+88 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "library.dart"
Cohesion: 0.05
Nodes (45): ExistingAssetsNotifier, ExistingAssetsListsState, existingAssetListsProvider, CleanupNotifier, DeleteAssetsNotifier, _plan, DeleteAssetsState, ImportBackupNotifier (+37 more)

### Community 3 - "HookConsumerWidget"
Cohesion: 0.08
Nodes (41): build, HelpMenu, build, SelectDirectoriesWidget, build, SplashPage, BackupNotifier, createBackup (+33 more)

### Community 4 - "storage.dart"
Cohesion: 0.05
Nodes (42): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+34 more)

### Community 5 - "modsProvider"
Cohesion: 0.09
Nodes (39): actionInProgressProvider, deleteAssetsProvider, backupSortAndFilterProvider, _publish, BackupFilterButton, build, BackupSortButton, build (+31 more)

### Community 6 - "zip_central_directory_reader.dart"
Cohesion: 0.05
Nodes (33): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+25 more)

### Community 7 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 8 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 9 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 10 - "bulk_actions.dart"
Cohesion: 0.10
Nodes (32): backupProvider, useBackupSnackbar, backupAllMods, BulkActionsNotifier, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll (+24 more)

### Community 11 - "package:path/path.dart"
Cohesion: 0.09
Nodes (16): initialModsDirExists, initialSavesDirExists, cleanUpNotifier, cleanUpState, result, showBackupConfirmDialog, BackupLocationChoice, mod (+8 more)

### Community 12 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.12
Nodes (5): asset, type, showUpdateUrlsDialog, mod, mod

### Community 13 - "mod.dart"
Cohesion: 0.06
Nodes (31): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, cacheUpdate, createdAtTimestamp (+23 more)

### Community 14 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 15 - "backup_state.dart"
Cohesion: 0.07
Nodes (28): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+20 more)

### Community 16 - "selected_mod_action_buttons.dart"
Cohesion: 0.09
Nodes (10): BulkResult, navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results, selectedMod (+2 more)

### Community 17 - "sort_and_filter.dart"
Cohesion: 0.07
Nodes (26): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+18 more)

### Community 18 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 19 - "mods_page.dart"
Cohesion: 0.09
Nodes (10): filteredBackupsProvider, BackupsPage, _BackupsTitle, build, BackupsView, build, _AudioAssetsButton, ModsColumn (+2 more)

### Community 20 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 21 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (17): BackupCache, _Cache, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize (+9 more)

### Community 22 - "help_dialog.dart"
Cohesion: 0.11
Nodes (13): build, _HelpListTile, icon, onTap, showHelpDialog, title, latestVersion, result (+5 more)

### Community 23 - "delete_assets_test.dart"
Cohesion: 0.09
Nodes (20): Storage, build, bundle, container, deleteUnshared, duplicate, getAllModUrls, getModUrlsBulk (+12 more)

### Community 24 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 25 - "restore_test.dart"
Cohesion: 0.10
Nodes (17): main, root, send, source, target, write, archive, container (+9 more)

### Community 26 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+7 more)

### Community 27 - "package:material_ui/material_ui.dart"
Cohesion: 0.10
Nodes (12): CHANGE, getChangelog, showChangelogDialog, darkTheme, buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog (+4 more)

### Community 28 - "release_check.dart"
Cohesion: 0.11
Nodes (11): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag (+3 more)

### Community 29 - "library_identity_test.dart"
Cohesion: 0.11
Nodes (13): _Directory, byPath, container, failWrites, fixture, main, restart, root (+5 more)

### Community 30 - "package:flutter_hooks/flutter_hooks.dart"
Cohesion: 0.13
Nodes (6): fixed, fixFilename, index, original, RenameData, message

### Community 31 - "backups_grid_card.dart"
Cohesion: 0.13
Nodes (9): ExistingBackup, JsonConflictChoice, showBackupContextMenu, result, showJsonConflictDialog, backup, build, backup (+1 more)

### Community 32 - "library_providers.dart"
Cohesion: 0.10
Nodes (17): allMods, data, filteredMods, list, map, modsByPath, modsState, modType (+9 more)

### Community 33 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 34 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.11
Nodes (11): _acquire, _active, completer, doc, _maxConcurrent, _release, _renderDpi, renderPdfFirstPage (+3 more)

### Community 35 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 36 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 37 - "selected_mod_actions_menu.dart"
Cohesion: 0.11
Nodes (14): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+6 more)

### Community 38 - "workshop_test.dart"
Cohesion: 0.11
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 39 - "delete_assets_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, currentFile, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo (+8 more)

### Community 40 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.18
Nodes (5): ref, resetMessage, _resolveSources, _runWriter, bulkActionLimited

### Community 41 - "sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+8 more)

### Community 42 - "existing_backups.dart"
Cohesion: 0.12
Nodes (13): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+5 more)

### Community 43 - "bulkActionsProvider"
Cohesion: 0.17
Nodes (16): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, Vault, cleanupProvider (+8 more)

### Community 45 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DownloadValidationResultsDialog, _GroupedResult, icon (+7 more)

### Community 46 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 47 - "dart:io"
Cohesion: 0.14
Nodes (6): build, path, header, main, main, main

### Community 48 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 49 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 50 - "pdf_thumbnail.dart"
Cohesion: 0.14
Nodes (10): asset, build, fileName, icon, iconColor, label, PdfThumbnail, _PlaceholderTile (+2 more)

### Community 51 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 52 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 53 - "StatelessWidget"
Cohesion: 0.14
Nodes (12): _GradientDivider, _SidebarItem, build, HelpTooltip, _DomainReachabilityResultsDialog, _MissingFilesButton, _OpenImagesViewerButton, SettingsFeaturesColumn (+4 more)

### Community 54 - "replace_url_dialog.dart"
Cohesion: 0.15
Nodes (12): Asset, type, fileExists, filePath, AssetTypeEnum, url, asset, assetType (+4 more)

### Community 55 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 56 - "delete_assets.dart"
Cohesion: 0.14
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAsset, getModsSharingAssetStatic (+3 more)

### Community 57 - "backup_sort_and_filter_state.dart"
Cohesion: 0.14
Nodes (12): BackupSortAndFilterNotifier, backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses (+4 more)

### Community 58 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 59 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 60 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 61 - "win32_window.cpp"
Cohesion: 0.19
Nodes (4): Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 62 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 63 - "bulk_actions_state.dart"
Cohesion: 0.15
Nodes (11): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, label (+3 more)

### Community 64 - "package:tts_mod_vault/src/storage/storage_providers.dart"
Cohesion: 0.17
Nodes (7): container, entry, file, main, container, main, root

### Community 65 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 66 - "url_check_results_dialog.dart"
Cohesion: 0.15
Nodes (12): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, showUrlCheckResults (+4 more)

### Community 67 - "app_localizations.dart"
Cohesion: 0.17
Nodes (9): appTitle, delegate, isSupported, load, localeName, localizationsDelegates, lookupAppLocalizations, shouldReload (+1 more)

### Community 68 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 69 - "selectedModProvider"
Cohesion: 0.18
Nodes (12): selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage (+4 more)

### Community 70 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 71 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 73 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 74 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 76 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 77 - "sidebar.dart"
Cohesion: 0.18
Nodes (6): icon, isDisabled, isExpanded, label, onPressed, width

### Community 78 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 79 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 80 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 81 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 82 - "WindowClassRegistrar"
Cohesion: 0.18
Nodes (4): Win32Window::Destroy(), WindowClassRegistrar, class_registered_, instance_

### Community 83 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 84 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 85 - "app_providers.dart"
Cohesion: 0.20
Nodes (9): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+1 more)

### Community 86 - "existing_backup.dart"
Cohesion: 0.20
Nodes (9): copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath, parentFolderName (+1 more)

### Community 87 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 88 - "mod_context_menu.dart"
Cohesion: 0.20
Nodes (7): estimatedParentMenuWidth, estimatedSubmenuWidth, horizontalOffset, screenSize, _showBackupSubmenu, submenuPosition, submenuX

### Community 89 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 90 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 91 - "backup_catalog_test.dart"
Cohesion: 0.20
Nodes (8): add, addMod, backups, catalog, container, main, paths, root

### Community 93 - "List"
Cohesion: 0.22
Nodes (5): label, subtypes, backups, BackupsGrid, build

### Community 94 - "library_state.dart"
Cohesion: 0.22
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 95 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 96 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 97 - "main.dart"
Cohesion: 0.25
Nodes (6): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize

### Community 98 - "asset_index_state.dart"
Cohesion: 0.25
Nodes (6): assetBundles, audio, copyWith, images, models, pdf

### Community 99 - "asset_lists.dart"
Cohesion: 0.25
Nodes (7): assetBundles, AssetLists, audio, copyWith, images, models, pdf

### Community 100 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 101 - "import_backup.dart"
Cohesion: 0.25
Nodes (4): importBackupFromPath, importJson, _indexImport, ref

### Community 102 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 103 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 107 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 108 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 109 - "log_entry.dart"
Cohesion: 0.33
Nodes (4): level, LogLevel, message, timestamp

### Community 110 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 111 - "log_line_item.dart"
Cohesion: 0.33
Nodes (5): LogEntry, build, _copyToClipboard, entry, LogLineItem

### Community 113 - "backups_list.dart"
Cohesion: 0.40
Nodes (3): backups, BackupsList, build

### Community 114 - "mods_grid.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsGrid

### Community 115 - "mods_list.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsList

### Community 116 - "AppLocalizations"
Cohesion: 0.40
Nodes (4): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of

### Community 118 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 119 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 120 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 121 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1209 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1204 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1383 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **18 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `String?`, `WindowClassRegistrar`, `FlutterWindow`, `Size`, `.MessageHandler`, `win32_window.cpp`?**
  _High betweenness centrality (0.024) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1209 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.020618556701030927 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `library.dart` to `directories_state.dart`, `modsProvider`, `directories.dart`, `settings_dialog.dart`?**
  _High betweenness centrality (0.020) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `library.dart`?**
  _High betweenness centrality (0.019) - this node is a cross-community bridge._
- **Should `library.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.04862745098039216 - nodes in this community are weakly interconnected._
