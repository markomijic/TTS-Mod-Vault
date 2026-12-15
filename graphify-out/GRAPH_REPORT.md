# Graph Report - TTS-Mod-Vault  (2026-12-15)

## Corpus Check
- 193 files · ~70,804 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2073 nodes · 3662 edges · 120 communities (105 shown, 15 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- dart:io
- backup_restore.dart
- app_localizations.dart
- storage.dart
- zip_central_directory_reader.dart
- backup_state.dart
- library_loader.dart
- download.dart
- bulk_backup_dialog.dart
- settings_dialog.dart
- mod.dart
- package:path/path.dart
- library.dart
- package:tts_mod_vault/src/library/library_providers.dart
- directories.dart
- settings_state.dart
- cleanup.dart
- HookConsumerWidget
- sort_and_filter.dart
- my_application.cc
- bulk_actions.dart
- directoriesProvider
- backup_writer.dart
- package:hooks_riverpod/hooks_riverpod.dart
- help_dialog.dart
- settingsProvider
- graphify.py
- actionInProgressProvider
- mod_context_menu.dart
- mods_grid_card.dart
- backup_providers.dart
- mods_page.dart
- selected_mod_view.dart
- delete_assets_test.dart
- select_directories_widget_test.dart
- modsProvider
- library_providers.dart
- directories_state.dart
- workshop_install.dart
- AppDelegate
- replace_url_dialog.dart
- delete_assets.dart
- selected_mod_actions_menu.dart
- workshop_test.dart
- dart:ui
- package:flutter_hooks/flutter_hooks.dart
- delete_assets_state.dart
- package:tts_mod_vault/src/shared/widgets/snack_bar.dart
- sort_and_filter_state.dart
- existing_backups.dart
- debug_console.dart
- sidebar.dart
- List
- logProvider
- download_validation_dialog.dart
- ConsumerWidget
- workshop_file.dart
- utils.cpp
- asset_index.dart
- backup_lookup.dart
- download_by_id_result.dart
- Win32Window
- win32_window.cpp
- backup_cache.dart
- pdf_thumbnail.dart
- pdf_thumbnail_renderer.dart
- package:material_ui/material_ui.dart
- mod_update_result.dart
- url_check_results_dialog.dart
- StatelessWidget
- release_check.dart
- backup_sort_and_filter_state.dart
- backups_grid_card.dart
- desktop_picker_test.dart
- .MessageHandler
- url_replacement_preset.dart
- asset_name.dart
- existing_backups_state.dart
- desktop_picker.dart
- WindowClassRegistrar
- FlutterWindow
- return
- app_providers.dart
- existing_backup.dart
- bulk_update_results_dialog.dart
- editable_list.dart
- confirmation.dart
- .MessageHandler
- bulk_results.dart
- library_state.dart
- files.dart
- dart:typed_data
- main.dart
- asset_index_state.dart
- asset_lists.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- Storage
- app.dart
- cleanup_state.dart
- bulk_results_test.dart
- json_conflict_dialog.dart
- mod_url_check_result.dart
- pdf_thumbnail_test.dart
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
- `_Storage` --inherits--> `Storage`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/storage/storage.dart
- `_Storage` --inherits--> `Storage`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/storage/storage.dart
- `_buildHeader` --references--> `actionInProgressProvider`  [EXTRACTED]
  lib/src/library/ui/details/selected_mod_view.dart → lib/src/app/app_providers.dart

## Import Cycles
- None detected.

## Communities (120 total, 15 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, allProcessedMods, allStorageUpdates, assetKeys, assets, _assetUrlRegex, batches, buildAssetListsFromUrls (+89 more)

### Community 1 - "dart:io"
Cohesion: 0.05
Nodes (32): build, path, _Directory, add, addMod, backups, catalog, container (+24 more)

### Community 2 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 3 - "app_localizations.dart"
Cohesion: 0.05
Nodes (31): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter, addFilteredFolder, addFilteredMatchStatus, BackupSortAndFilterNotifier, clearFilteredFolders (+23 more)

### Community 4 - "storage.dart"
Cohesion: 0.05
Nodes (42): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+34 more)

### Community 5 - "zip_central_directory_reader.dart"
Cohesion: 0.05
Nodes (35): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+27 more)

### Community 6 - "backup_state.dart"
Cohesion: 0.05
Nodes (37): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+29 more)

### Community 7 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 8 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 9 - "bulk_backup_dialog.dart"
Cohesion: 0.06
Nodes (26): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, label (+18 more)

### Community 10 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 11 - "mod.dart"
Cohesion: 0.06
Nodes (30): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, cacheUpdate, createdAtTimestamp (+22 more)

### Community 12 - "package:path/path.dart"
Cohesion: 0.08
Nodes (22): ref, resetMessage, _resolveSources, _runWriter, main, root, send, source (+14 more)

### Community 13 - "library.dart"
Cohesion: 0.08
Nodes (29): updateUrlPrefixesAllMods, checkAllModAndSaveDomains, addSingleMod, build, deleteMod, _findAffectedModsStatic, getAllMods, _getAssetsByType (+21 more)

### Community 14 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.11
Nodes (8): bulkActionsProvider, bulkActionLimited, build, BulkActionsProgressBar, selectedModsListProvider, selectedMod, build, MultiSelectView

### Community 15 - "directories.dart"
Cohesion: 0.08
Nodes (19): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+11 more)

### Community 16 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 17 - "cleanup.dart"
Cohesion: 0.07
Nodes (23): filePath, getExtensionByType, assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete (+15 more)

### Community 18 - "HookConsumerWidget"
Cohesion: 0.09
Nodes (22): selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage (+14 more)

### Community 19 - "sort_and_filter.dart"
Cohesion: 0.07
Nodes (26): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+18 more)

### Community 20 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 21 - "bulk_actions.dart"
Cohesion: 0.10
Nodes (23): backupProvider, BackupProgressBar, build, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll (+15 more)

### Community 22 - "directoriesProvider"
Cohesion: 0.13
Nodes (22): build, HelpMenu, build, initialModsDirExists, initialSavesDirExists, SelectDirectoriesWidget, build, SplashPage (+14 more)

### Community 23 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 24 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.12
Nodes (11): backupSortAndFilterProvider, _publish, BackupFilterButton, build, BackupSortButton, build, fixed, fixFilename (+3 more)

### Community 25 - "help_dialog.dart"
Cohesion: 0.11
Nodes (13): build, _HelpListTile, icon, onTap, showHelpDialog, title, latestVersion, result (+5 more)

### Community 26 - "settingsProvider"
Cohesion: 0.10
Nodes (17): BackupLocationChoice, build, mod, SingleModBackupDialog, _BulkActionsDropDownButton, validateModAfterDownload, _getAssetListsFromUrls, filteredModsProvider (+9 more)

### Community 27 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 28 - "actionInProgressProvider"
Cohesion: 0.19
Nodes (15): actionInProgressProvider, build, BulkActionsMenu, modsSearchQueryProvider, selectedModTypeProvider, sortAndFilterProvider, build, FilterButton (+7 more)

### Community 29 - "mod_context_menu.dart"
Cohesion: 0.14
Nodes (9): asset, showBackupContextMenu, estimatedParentMenuWidth, estimatedSubmenuWidth, horizontalOffset, screenSize, _showBackupSubmenu, submenuPosition (+1 more)

### Community 30 - "mods_grid_card.dart"
Cohesion: 0.11
Nodes (16): build, HelpTooltip, multiModsProvider, resetSelectedMod, setSelectedMod, Mod, build, build (+8 more)

### Community 31 - "backup_providers.dart"
Cohesion: 0.09
Nodes (14): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+6 more)

### Community 32 - "mods_page.dart"
Cohesion: 0.10
Nodes (7): filteredBackupsProvider, BackupsPage, _BackupsTitle, build, BackupsView, build, ModsColumn

### Community 33 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (14): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+6 more)

### Community 34 - "delete_assets_test.dart"
Cohesion: 0.10
Nodes (18): build, bundle, container, deleteUnshared, duplicate, getAllModUrls, getModUrlsBulk, image (+10 more)

### Community 35 - "select_directories_widget_test.dart"
Cohesion: 0.10
Nodes (15): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, _Library (+7 more)

### Community 36 - "modsProvider"
Cohesion: 0.15
Nodes (18): ExistingAssetsNotifier, ExistingAssetsListsState, deleteAssetsProvider, existingAssetListsProvider, CleanupNotifier, ImportBackupNotifier, BulkActionsNotifier, _downloadGroup (+10 more)

### Community 37 - "library_providers.dart"
Cohesion: 0.10
Nodes (17): allMods, data, filteredMods, list, map, modsByPath, modsState, modType (+9 more)

### Community 38 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 39 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 40 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 41 - "replace_url_dialog.dart"
Cohesion: 0.12
Nodes (14): Asset, type, fileExists, filePath, AssetTypeEnum, url, asset, type (+6 more)

### Community 42 - "delete_assets.dart"
Cohesion: 0.11
Nodes (14): build, _delete, DeleteAssetsNotifier, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAsset (+6 more)

### Community 43 - "selected_mod_actions_menu.dart"
Cohesion: 0.11
Nodes (14): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+6 more)

### Community 44 - "workshop_test.dart"
Cohesion: 0.11
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 45 - "dart:ui"
Cohesion: 0.12
Nodes (11): CHANGE, getChangelog, showChangelogDialog, buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog, summaryParts (+3 more)

### Community 46 - "package:flutter_hooks/flutter_hooks.dart"
Cohesion: 0.15
Nodes (10): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, Vault, cleanupProvider (+2 more)

### Community 47 - "delete_assets_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, currentFile, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo (+8 more)

### Community 48 - "package:tts_mod_vault/src/shared/widgets/snack_bar.dart"
Cohesion: 0.13
Nodes (10): build, ImportJsonDialog, message, useBackupSnackbar, ModTypeEnum, build, save, SaveAsModDialog (+2 more)

### Community 49 - "sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+8 more)

### Community 50 - "existing_backups.dart"
Cohesion: 0.12
Nodes (13): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+5 more)

### Community 51 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 52 - "sidebar.dart"
Cohesion: 0.13
Nodes (8): icon, isDisabled, isExpanded, label, onPressed, width, cleanUpNotifier, cleanUpState

### Community 53 - "List"
Cohesion: 0.14
Nodes (8): label, subtypes, backups, BackupsGrid, build, backups, BackupsList, build

### Community 54 - "logProvider"
Cohesion: 0.16
Nodes (10): checkUrlsAllMods, deleteAssetsAllMods, filteredLogProvider, logProvider, logs, lowerQuery, where, build (+2 more)

### Community 55 - "download_validation_dialog.dart"
Cohesion: 0.13
Nodes (14): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, icon (+6 more)

### Community 56 - "ConsumerWidget"
Cohesion: 0.14
Nodes (9): DownloadProgressBar, UrlCheckProgressBar, _AudioAssetsButton, build, mods, ModsGrid, build, mods (+1 more)

### Community 57 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 58 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 59 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 60 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 61 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 62 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 63 - "win32_window.cpp"
Cohesion: 0.19
Nodes (4): Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 64 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 65 - "pdf_thumbnail.dart"
Cohesion: 0.15
Nodes (10): asset, build, fileName, icon, iconColor, label, PdfThumbnail, _PlaceholderTile (+2 more)

### Community 66 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.15
Nodes (9): _acquire, _active, completer, doc, _maxConcurrent, _release, _renderDpi, renderPdfFirstPage (+1 more)

### Community 67 - "package:material_ui/material_ui.dart"
Cohesion: 0.17
Nodes (4): darkTheme, ClickablePopupMenuItem, showSnackBar, snackBar

### Community 68 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 69 - "url_check_results_dialog.dart"
Cohesion: 0.15
Nodes (12): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, showUrlCheckResults (+4 more)

### Community 70 - "StatelessWidget"
Cohesion: 0.17
Nodes (11): _GradientDivider, _SidebarItem, _GroupedResult, _ResultHeading, _MissingFilesButton, _OpenImagesViewerButton, SettingsFeaturesColumn, SettingsFoldersColumn (+3 more)

### Community 71 - "release_check.dart"
Cohesion: 0.17
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 72 - "backup_sort_and_filter_state.dart"
Cohesion: 0.17
Nodes (10): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel, initial (+2 more)

### Community 73 - "backups_grid_card.dart"
Cohesion: 0.20
Nodes (7): ExistingBackup, backup, BackupsGridCard, build, backup, BackupsListItem, build

### Community 74 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 76 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 77 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 78 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 79 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 80 - "WindowClassRegistrar"
Cohesion: 0.18
Nodes (4): Win32Window::Destroy(), WindowClassRegistrar, class_registered_, instance_

### Community 81 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 82 - "return"
Cohesion: 0.22
Nodes (3): dio, dio, main

### Community 83 - "app_providers.dart"
Cohesion: 0.20
Nodes (9): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+1 more)

### Community 84 - "existing_backup.dart"
Cohesion: 0.20
Nodes (9): copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath, parentFolderName (+1 more)

### Community 85 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 86 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 87 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 89 - "bulk_results.dart"
Cohesion: 0.22
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 90 - "library_state.dart"
Cohesion: 0.22
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 91 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 93 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 94 - "main.dart"
Cohesion: 0.25
Nodes (6): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize

### Community 95 - "asset_index_state.dart"
Cohesion: 0.25
Nodes (6): assetBundles, audio, copyWith, images, models, pdf

### Community 96 - "asset_lists.dart"
Cohesion: 0.25
Nodes (7): assetBundles, AssetLists, audio, copyWith, images, models, pdf

### Community 97 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 98 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 99 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 100 - "Storage"
Cohesion: 0.29
Nodes (6): BackupCache, Storage, _Cache, _Storage, _Storage, _Storage

### Community 103 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 105 - "json_conflict_dialog.dart"
Cohesion: 0.33
Nodes (3): JsonConflictChoice, result, showJsonConflictDialog

### Community 106 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 108 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 109 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 111 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 112 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1207 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1202 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1381 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **15 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `WindowClassRegistrar`, `FlutterWindow`, `Size`, `.MessageHandler`, `flutter_window.h`, `win32_window.cpp`?**
  _High betweenness centrality (0.029) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1207 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `modsProvider` to `settings_dialog.dart`, `library.dart`, `directories_state.dart`, `directories.dart`?**
  _High betweenness centrality (0.020) - this node is a cross-community bridge._
- **Should `dart:io` be split into smaller, more focused modules?**
  _Cohesion score 0.05117845117845118 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `modsProvider`?**
  _High betweenness centrality (0.019) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
