# Graph Report - TTS-Mod-Vault  (2026-12-19)

## Corpus Check
- 198 files · ~73,823 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2142 nodes · 3788 edges · 132 communities (114 shown, 18 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- zip_central_directory_reader.dart
- app_localizations.dart
- storage.dart
- package:tts_mod_vault/src/library/library_providers.dart
- library_loader.dart
- dart:ui
- bulk_actions.dart
- download.dart
- settings_dialog.dart
- mod.dart
- startup_update.dart
- modsProvider
- backup_state.dart
- actionInProgressProvider
- selected_mod_view.dart
- settings_state.dart
- package:material_ui/material_ui.dart
- library_providers.dart
- my_application.cc
- package:tts_mod_vault/src/settings/settings_providers.dart
- library.dart
- backup_writer.dart
- sort_and_filter.dart
- settingsProvider
- select_directories_widget_test.dart
- package:tts_mod_vault/src/library/mod.dart
- mods_page.dart
- mods_grid_card.dart
- delete_assets_test.dart
- graphify.py
- ConsumerWidget
- library_identity_test.dart
- directories_state.dart
- package:path/path.dart
- pdf_thumbnail.dart
- workshop_install.dart
- AppDelegate
- delete_assets_state.dart
- sort_and_filter_state.dart
- workshop_test.dart
- dart:io
- download_validation_dialog.dart
- debug_console.dart
- directories.dart
- package:tts_mod_vault/src/storage/storage_providers.dart
- StatelessWidget
- backup_providers.dart
- existing_backups.dart
- workshop_file.dart
- utils.cpp
- HookConsumerWidget
- app_providers.dart
- asset_index.dart
- List
- delete_assets.dart
- backup_lookup.dart
- download_by_id_result.dart
- sorted_search_test.dart
- Win32Window
- win32_window.cpp
- backup_cache.dart
- bulk_actions_state.dart
- backup_sort_and_filter_state.dart
- mod_update_result.dart
- selected_mod_actions_menu.dart
- cleanup.dart
- asset_deletion.dart
- import_backup.dart
- bulk_url_check_results_dialog.dart
- pdf_thumbnail_test.dart
- restore_test.dart
- custom_tooltip.dart
- backups_list_item.dart
- desktop_picker_test.dart
- .MessageHandler
- backup_thumbnail_test.dart
- url_replacement_preset.dart
- release_check.dart
- asset_name.dart
- bulkActionsProvider
- existing_backup.dart
- existing_backups_state.dart
- desktop_picker.dart
- WindowClassRegistrar
- download_validation_result.dart
- FlutterWindow
- bulk_update_results_dialog.dart
- editable_list.dart
- confirmation.dart
- backup_catalog_test.dart
- .MessageHandler
- pdf_thumbnail_renderer.dart
- dart:typed_data
- main.dart
- String?
- asset_index_state.dart
- bulk_results.dart
- library_state.dart
- files.dart
- release_check_test.dart
- app.dart
- asset_lists.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- mod_audio_test.dart
- cleanup_state.dart
- Fake
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- mod_url_check_result.dart
- changelog.dart
- return
- backups_list.dart
- bulk_results_test.dart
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
7. `storageProvider` - 24 edges
8. `downloadProvider` - 18 edges
9. `ModsStateNotifier` - 16 edges
10. `Mod` - 16 edges

## Surprising Connections (you probably didn't know these)
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/library/sorted_search_test.dart → lib/src/library/library.dart
- `_CountingMod` --implements--> `Mod`  [EXTRACTED]
  test/library/sorted_search_test.dart → lib/src/library/mod.dart
- `_Storage` --inherits--> `Storage`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/storage/storage.dart

## Import Cycles
- None detected.

## Communities (132 total, 18 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, allProcessedMods, allStorageUpdates, assetKeys, assets, _assetUrlRegex, batches, buildAssetListsFromUrls (+89 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "zip_central_directory_reader.dart"
Cohesion: 0.04
Nodes (38): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+30 more)

### Community 3 - "app_localizations.dart"
Cohesion: 0.05
Nodes (29): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter, addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses (+21 more)

### Community 4 - "storage.dart"
Cohesion: 0.05
Nodes (42): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+34 more)

### Community 5 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.08
Nodes (11): icon, isDisabled, isExpanded, label, onPressed, width, bulkActionLimited, selectedMod (+3 more)

### Community 6 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 7 - "dart:ui"
Cohesion: 0.09
Nodes (13): asset, showBackupContextMenu, result, showBackupConfirmDialog, showDownloadResultsDialog, save, estimatedParentMenuWidth, estimatedSubmenuWidth (+5 more)

### Community 8 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (37): backupProvider, build, useBackupSnackbar, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll (+29 more)

### Community 9 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 10 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 11 - "mod.dart"
Cohesion: 0.06
Nodes (32): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, cacheUpdate, createdAtTimestamp (+24 more)

### Community 12 - "startup_update.dart"
Cohesion: 0.08
Nodes (20): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, _checkingManually (+12 more)

### Community 13 - "modsProvider"
Cohesion: 0.11
Nodes (29): build, SelectDirectoriesWidget, build, SplashPage, ExistingAssetsNotifier, CleanupNotifier, DeleteAssetsNotifier, _plan (+21 more)

### Community 14 - "backup_state.dart"
Cohesion: 0.06
Nodes (29): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+21 more)

### Community 15 - "actionInProgressProvider"
Cohesion: 0.12
Nodes (29): actionInProgressProvider, deleteAssetsProvider, backupSortAndFilterProvider, _publish, BackupFilterButton, build, BackupSortButton, build (+21 more)

### Community 16 - "selected_mod_view.dart"
Cohesion: 0.08
Nodes (22): Asset, AssetTypeEnum, asset, type, asset, _AssetItem, assets, assetType (+14 more)

### Community 17 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 18 - "package:material_ui/material_ui.dart"
Cohesion: 0.14
Nodes (3): initialModsDirExists, initialSavesDirExists, message

### Community 19 - "library_providers.dart"
Cohesion: 0.07
Nodes (24): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+16 more)

### Community 20 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 21 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.10
Nodes (13): fixed, fixFilename, index, original, RenameData, BackupLocationChoice, mod, PostBackupDeletionEnum (+5 more)

### Community 22 - "library.dart"
Cohesion: 0.08
Nodes (24): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetListsFromUrls, _getAssetMapByType, _getAssetsByType, getCompleteMod (+16 more)

### Community 23 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 24 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 25 - "settingsProvider"
Cohesion: 0.14
Nodes (23): existingAssetListsProvider, BackupNotifier, existingBackupsProvider, ImportBackupNotifier, build, ImportJsonDialog, build, RenameOldBackupsDialog (+15 more)

### Community 26 - "select_directories_widget_test.dart"
Cohesion: 0.08
Nodes (18): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+10 more)

### Community 27 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.09
Nodes (19): buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog, summaryParts, build, cached, index (+11 more)

### Community 28 - "mods_page.dart"
Cohesion: 0.10
Nodes (6): filteredBackupsProvider, BackupsPage, _BackupsTitle, build, BackupsView, build

### Community 29 - "mods_grid_card.dart"
Cohesion: 0.11
Nodes (11): JsonConflictChoice, result, showJsonConflictDialog, backup, BackupsGridCard, build, mod, mod (+3 more)

### Community 30 - "delete_assets_test.dart"
Cohesion: 0.09
Nodes (22): Storage, _Storage, build, bundle, container, deleteUnshared, duplicate, getAllModUrls (+14 more)

### Community 31 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 32 - "ConsumerWidget"
Cohesion: 0.13
Nodes (19): selectedPageProvider, HelpMenu, build, Sidebar, build, ToolsMenu, build, StartupUpdatePrompt (+11 more)

### Community 33 - "library_identity_test.dart"
Cohesion: 0.11
Nodes (13): _Directory, byPath, container, failWrites, fixture, main, restart, root (+5 more)

### Community 34 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 35 - "package:path/path.dart"
Cohesion: 0.12
Nodes (11): ref, resetMessage, _resolveSources, _runWriter, main, root, send, source (+3 more)

### Community 36 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 37 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 38 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 39 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 40 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 41 - "workshop_test.dart"
Cohesion: 0.11
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 42 - "dart:io"
Cohesion: 0.14
Nodes (9): build, GridCover, path, header, main, main, read, root (+1 more)

### Community 43 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (14): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, icon (+6 more)

### Community 44 - "debug_console.dart"
Cohesion: 0.13
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 45 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 46 - "package:tts_mod_vault/src/storage/storage_providers.dart"
Cohesion: 0.15
Nodes (7): initializeSettings, ref, resetToDefaultSettings, saveSettings, container, main, root

### Community 47 - "StatelessWidget"
Cohesion: 0.13
Nodes (13): _GradientDivider, _SidebarItem, build, HelpTooltip, _PlaceholderTile, _GroupedResult, _ResultHeading, _MissingFilesButton (+5 more)

### Community 48 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 49 - "existing_backups.dart"
Cohesion: 0.13
Nodes (13): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+5 more)

### Community 50 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 51 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 52 - "HookConsumerWidget"
Cohesion: 0.20
Nodes (13): selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage (+5 more)

### Community 53 - "app_providers.dart"
Cohesion: 0.14
Nodes (11): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+3 more)

### Community 54 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 55 - "List"
Cohesion: 0.14
Nodes (8): label, subtypes, build, mods, ModsGrid, build, mods, ModsList

### Community 56 - "delete_assets.dart"
Cohesion: 0.14
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAsset, getModsSharingAssetStatic (+3 more)

### Community 57 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 58 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 59 - "sorted_search_test.dart"
Cohesion: 0.14
Nodes (9): build, container, _Library, main, _mod, mods, name, read (+1 more)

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

### Community 64 - "backup_sort_and_filter_state.dart"
Cohesion: 0.15
Nodes (11): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel (+3 more)

### Community 65 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 66 - "selected_mod_actions_menu.dart"
Cohesion: 0.15
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 67 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 68 - "asset_deletion.dart"
Cohesion: 0.17
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 69 - "import_backup.dart"
Cohesion: 0.17
Nodes (5): importBackupFromPath, importJson, _indexImport, ref, height

### Community 70 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 71 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 72 - "restore_test.dart"
Cohesion: 0.17
Nodes (11): archive, container, image, importer, main, mods, newer, older (+3 more)

### Community 73 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 74 - "backups_list_item.dart"
Cohesion: 0.18
Nodes (9): backup, _BackupCover, BackupsListItem, build, hashCode, loadImage, operator, side (+1 more)

### Community 75 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 77 - "backup_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover

### Community 78 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 79 - "release_check.dart"
Cohesion: 0.18
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 80 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 81 - "bulkActionsProvider"
Cohesion: 0.20
Nodes (11): createBackup, bulkActionsProvider, _BulkActionsDropDownButton, build, BulkActionsProgressBar, filteredModsProvider, selectedModsListProvider, build (+3 more)

### Community 82 - "existing_backup.dart"
Cohesion: 0.18
Nodes (10): copyWith, ExistingBackup, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath (+2 more)

### Community 83 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 84 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 85 - "WindowClassRegistrar"
Cohesion: 0.18
Nodes (4): Win32Window::Destroy(), WindowClassRegistrar, class_registered_, instance_

### Community 86 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 87 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 89 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 90 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 91 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 92 - "backup_catalog_test.dart"
Cohesion: 0.20
Nodes (8): add, addMod, backups, catalog, container, main, paths, root

### Community 94 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.22
Nodes (5): _maxHeight, _maxWidth, render, _render, _tail

### Community 95 - "dart:typed_data"
Cohesion: 0.22
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 96 - "main.dart"
Cohesion: 0.22
Nodes (6): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize

### Community 97 - "String?"
Cohesion: 0.22
Nodes (5): UpdateChecks, type, fileExists, filePath, url

### Community 98 - "asset_index_state.dart"
Cohesion: 0.22
Nodes (7): assetBundles, audio, copyWith, ExistingAssetsListsState, images, models, pdf

### Community 99 - "bulk_results.dart"
Cohesion: 0.22
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 100 - "library_state.dart"
Cohesion: 0.22
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 101 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 105 - "asset_lists.dart"
Cohesion: 0.25
Nodes (7): assetBundles, AssetLists, audio, copyWith, images, models, pdf

### Community 106 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 107 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 108 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 109 - "mod_audio_test.dart"
Cohesion: 0.29
Nodes (4): container, entry, file, main

### Community 110 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 111 - "Fake"
Cohesion: 0.33
Nodes (5): PdfThumbnailRenderer, BackupCache, _Cache, _RecordingRenderer, _CountingMod

### Community 112 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.33
Nodes (3): backups, BackupsGrid, build

### Community 113 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 114 - "changelog.dart"
Cohesion: 0.40
Nodes (3): CHANGE, getChangelog, showChangelogDialog

### Community 116 - "backups_list.dart"
Cohesion: 0.40
Nodes (3): backups, BackupsList, build

### Community 118 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 119 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 121 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 122 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1258 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1253 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1429 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **18 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DirectoriesNotifier` connect `modsProvider` to `directories_state.dart`, `settings_dialog.dart`, `directories.dart`?**
  _High betweenness centrality (0.020) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1258 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `Win32Window` connect `Win32Window` to `flutter_window.h`, `win32_window.cpp`, `WindowClassRegistrar`, `FlutterWindow`, `Size`, `.MessageHandler`?**
  _High betweenness centrality (0.019) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `modsProvider`?**
  _High betweenness centrality (0.018) - this node is a cross-community bridge._
- **Should `zip_central_directory_reader.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0425531914893617 - nodes in this community are weakly interconnected._
