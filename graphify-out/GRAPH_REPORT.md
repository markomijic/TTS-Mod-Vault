# Graph Report - TTS-Mod-Vault  (2026-12-19)

## Corpus Check
- 199 files · ~73,931 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2144 nodes · 3796 edges · 136 communities (120 shown, 16 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- storage.dart
- app_localizations.dart
- settingsProvider
- backup_state.dart
- library_loader.dart
- existing_backups.dart
- download.dart
- settings_dialog.dart
- mod.dart
- package:hooks_riverpod/hooks_riverpod.dart
- bulk_actions.dart
- settings_state.dart
- select_directories_widget_test.dart
- library_providers.dart
- sidebar.dart
- package:tts_mod_vault/src/library/library_providers.dart
- package:tts_mod_vault/src/settings/settings_providers.dart
- my_application.cc
- library.dart
- backup_writer.dart
- sort_and_filter.dart
- package:tts_mod_vault/src/library/mod.dart
- graphify.py
- restore_test.dart
- delete_assets_test.dart
- package:material_ui/material_ui.dart
- selected_mod_action_buttons.dart
- library_identity_test.dart
- selected_mod_view.dart
- directories_state.dart
- actionInProgressProvider
- selected_mod_actions_menu.dart
- pdf_thumbnail.dart
- zip_central_directory_reader.dart
- workshop_install.dart
- AppDelegate
- HookConsumerWidget
- modsProvider
- delete_assets_state.dart
- sort_and_filter_state.dart
- workshop_test.dart
- dart:io
- download_validation_dialog.dart
- debug_console.dart
- release_check.dart
- images_viewer_grid_card.dart
- directories.dart
- app_providers.dart
- StatelessWidget
- List
- workshop_file.dart
- utils.cpp
- asset_index.dart
- delete_assets.dart
- backup_lookup.dart
- package:hooks_riverpod/legacy.dart
- url_check_results_dialog.dart
- download_by_id_result.dart
- sorted_search_test.dart
- Win32Window
- win32_window.cpp
- backup_cache.dart
- bulk_actions_state.dart
- backup_sort_and_filter_state.dart
- mod_update_result.dart
- backup_sort_and_filter.dart
- package:tts_mod_vault/src/storage/storage_providers.dart
- Sidebar
- mods_page.dart
- cleanup.dart
- storageProvider
- bulk_url_check_results_dialog.dart
- pdf_thumbnail_test.dart
- pdf_thumbnail_renderer.dart
- custom_tooltip.dart
- backups_list_item.dart
- desktop_picker_test.dart
- .MessageHandler
- backup_thumbnail_test.dart
- url_replacement_preset.dart
- asset_name.dart
- asset_deletion.dart
- bulkActionsProvider
- existing_backups_state.dart
- import_backup.dart
- desktop_picker.dart
- WindowClassRegistrar
- ConsumerWidget
- FlutterWindow
- replace_url_dialog.dart
- bulk_update_results_dialog.dart
- log_notifier.dart
- editable_list.dart
- confirmation.dart
- backup_catalog_test.dart
- .MessageHandler
- release_check_test.dart
- main.dart
- String?
- asset_index_state.dart
- library_state.dart
- files.dart
- dart:typed_data
- help_dialog.dart
- app.dart
- asset_lists.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- log_entry.dart
- startup_update.dart
- cleanup_state.dart
- package:flutter/services.dart
- update_dialog.dart
- rename_old_backups_dialog.dart
- mod_url_check_result.dart
- log_providers.dart
- help_menu.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- mods_grid.dart
- mods_list.dart
- log_line_item.dart
- error_message.dart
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
- `_Storage` --implements--> `Storage`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/storage/storage.dart

## Import Cycles
- None detected.

## Communities (136 total, 16 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, allProcessedMods, allStorageUpdates, assetKeys, assets, _assetUrlRegex, batches, buildAssetListsFromUrls (+89 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "storage.dart"
Cohesion: 0.05
Nodes (42): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+34 more)

### Community 3 - "app_localizations.dart"
Cohesion: 0.05
Nodes (29): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter, copyWith, ExistingBackup, filename, filepath (+21 more)

### Community 4 - "settingsProvider"
Cohesion: 0.09
Nodes (39): build, SelectDirectoriesWidget, build, SplashPage, ExistingAssetsNotifier, existingAssetListsProvider, CleanupNotifier, BackupNotifier (+31 more)

### Community 5 - "backup_state.dart"
Cohesion: 0.05
Nodes (37): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+29 more)

### Community 6 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 7 - "existing_backups.dart"
Cohesion: 0.06
Nodes (28): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, filteredBackupsProvider, forceJsonName (+20 more)

### Community 8 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 9 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 10 - "mod.dart"
Cohesion: 0.06
Nodes (32): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, cacheUpdate, createdAtTimestamp (+24 more)

### Community 12 - "bulk_actions.dart"
Cohesion: 0.11
Nodes (30): backupProvider, BackupProgressBar, build, useBackupSnackbar, backupAllMods, BulkActionsNotifier, _cancelAllBackups, cancelBulkAction (+22 more)

### Community 13 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 14 - "select_directories_widget_test.dart"
Cohesion: 0.07
Nodes (22): BackupCache, _Cache, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize (+14 more)

### Community 15 - "library_providers.dart"
Cohesion: 0.07
Nodes (24): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+16 more)

### Community 16 - "sidebar.dart"
Cohesion: 0.09
Nodes (14): icon, isDisabled, isExpanded, label, onPressed, width, showBackupContextMenu, estimatedParentMenuWidth (+6 more)

### Community 17 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.11
Nodes (10): JsonConflictChoice, result, showJsonConflictDialog, backup, build, Mod, mod, showUpdateUrlsDialog (+2 more)

### Community 18 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.13
Nodes (10): result, showBackupConfirmDialog, BackupLocationChoice, mod, PostBackupDeletionEnum, initialBehavior, title, build (+2 more)

### Community 19 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 20 - "library.dart"
Cohesion: 0.08
Nodes (24): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetListsFromUrls, _getAssetMapByType, _getAssetsByType, getCompleteMod (+16 more)

### Community 21 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 22 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 23 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.13
Nodes (7): ref, resetMessage, _resolveSources, _runWriter, BulkResult, bulkActionLimited, main

### Community 24 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 25 - "restore_test.dart"
Cohesion: 0.10
Nodes (17): main, root, send, source, target, write, archive, container (+9 more)

### Community 26 - "delete_assets_test.dart"
Cohesion: 0.10
Nodes (21): Storage, build, bundle, container, deleteUnshared, duplicate, getAllModUrls, getModUrlsBulk (+13 more)

### Community 27 - "package:material_ui/material_ui.dart"
Cohesion: 0.10
Nodes (12): CHANGE, getChangelog, showChangelogDialog, darkTheme, buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog (+4 more)

### Community 28 - "selected_mod_action_buttons.dart"
Cohesion: 0.10
Nodes (8): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results, selectedMod, main

### Community 29 - "library_identity_test.dart"
Cohesion: 0.11
Nodes (13): _Directory, byPath, container, failWrites, fixture, main, restart, root (+5 more)

### Community 30 - "selected_mod_view.dart"
Cohesion: 0.11
Nodes (14): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+6 more)

### Community 31 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 32 - "actionInProgressProvider"
Cohesion: 0.16
Nodes (19): actionInProgressProvider, backupSortAndFilterProvider, _publish, BackupFilterButton, build, BackupSortButton, build, build (+11 more)

### Community 33 - "selected_mod_actions_menu.dart"
Cohesion: 0.11
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 34 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 35 - "zip_central_directory_reader.dart"
Cohesion: 0.11
Nodes (18): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+10 more)

### Community 36 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 37 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 38 - "HookConsumerWidget"
Cohesion: 0.14
Nodes (17): selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage (+9 more)

### Community 39 - "modsProvider"
Cohesion: 0.19
Nodes (17): deleteAssetsProvider, modsProvider, multiModsProvider, build, SelectedModActionButtons, build, SelectedModActionsMenu, build (+9 more)

### Community 40 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 41 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 42 - "workshop_test.dart"
Cohesion: 0.11
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 43 - "dart:io"
Cohesion: 0.14
Nodes (9): build, GridCover, path, header, main, main, read, root (+1 more)

### Community 44 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (14): build, color, confirmBackupAfterCancellation, confirmed, description, _DownloadValidationResultsDialog, icon, issueResults (+6 more)

### Community 45 - "debug_console.dart"
Cohesion: 0.13
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 46 - "release_check.dart"
Cohesion: 0.13
Nodes (10): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag (+2 more)

### Community 48 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 49 - "app_providers.dart"
Cohesion: 0.13
Nodes (12): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+4 more)

### Community 50 - "StatelessWidget"
Cohesion: 0.13
Nodes (13): _GradientDivider, _SidebarItem, build, HelpTooltip, _PlaceholderTile, _DomainReachabilityResultsDialog, _GroupedResult, _MissingFilesButton (+5 more)

### Community 51 - "List"
Cohesion: 0.14
Nodes (8): label, subtypes, backups, BackupsGrid, build, backups, BackupsList, build

### Community 52 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 53 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 54 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 55 - "delete_assets.dart"
Cohesion: 0.14
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAsset, getModsSharingAssetStatic (+3 more)

### Community 56 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 57 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.16
Nodes (4): initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 58 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 59 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 60 - "sorted_search_test.dart"
Cohesion: 0.14
Nodes (9): build, container, _Library, main, _mod, mods, name, read (+1 more)

### Community 61 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 62 - "win32_window.cpp"
Cohesion: 0.19
Nodes (4): Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 63 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 64 - "bulk_actions_state.dart"
Cohesion: 0.15
Nodes (11): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, label (+3 more)

### Community 65 - "backup_sort_and_filter_state.dart"
Cohesion: 0.15
Nodes (11): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel (+3 more)

### Community 66 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 67 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 68 - "package:tts_mod_vault/src/storage/storage_providers.dart"
Cohesion: 0.18
Nodes (7): container, entry, file, main, container, main, root

### Community 69 - "Sidebar"
Cohesion: 0.24
Nodes (12): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, StartupUpdatePrompt, updateChecksProvider (+4 more)

### Community 71 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 72 - "storageProvider"
Cohesion: 0.17
Nodes (11): DeleteAssetsNotifier, _plan, updateUrlPrefixesAllMods, checkAllModAndSaveDomains, deleteMod, getUrlsByMod, _indexEntry, setAudioVisibility (+3 more)

### Community 73 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 74 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 75 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.18
Nodes (7): _maxHeight, _maxWidth, PdfThumbnailRenderer, render, _render, _tail, _RecordingRenderer

### Community 76 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 77 - "backups_list_item.dart"
Cohesion: 0.18
Nodes (9): backup, _BackupCover, BackupsListItem, build, hashCode, loadImage, operator, side (+1 more)

### Community 78 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 80 - "backup_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover

### Community 81 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 82 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 83 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 84 - "bulkActionsProvider"
Cohesion: 0.20
Nodes (11): createBackup, bulkActionsProvider, _BulkActionsDropDownButton, build, BulkActionsProgressBar, filteredModsProvider, selectedModsListProvider, build (+3 more)

### Community 85 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 86 - "import_backup.dart"
Cohesion: 0.18
Nodes (5): importBackupFromPath, importJson, _indexImport, ref, height

### Community 87 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 88 - "WindowClassRegistrar"
Cohesion: 0.18
Nodes (4): Win32Window::Destroy(), WindowClassRegistrar, class_registered_, instance_

### Community 89 - "ConsumerWidget"
Cohesion: 0.20
Nodes (7): BackupsPage, build, DownloadProgressBar, build, UrlCheckProgressBar, ModsColumn, ErrorMessage

### Community 90 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 91 - "replace_url_dialog.dart"
Cohesion: 0.22
Nodes (8): Asset, AssetTypeEnum, asset, type, asset, assetType, mod, showReplaceUrlDialog

### Community 92 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 93 - "log_notifier.dart"
Cohesion: 0.20
Nodes (8): _addEntry, addError, addInfo, addSuccess, addWarning, clear, LogNotifier, maxEntries

### Community 94 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 95 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 96 - "backup_catalog_test.dart"
Cohesion: 0.20
Nodes (8): add, addMod, backups, catalog, container, main, paths, root

### Community 99 - "main.dart"
Cohesion: 0.22
Nodes (6): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize

### Community 100 - "String?"
Cohesion: 0.22
Nodes (5): UpdateChecks, type, fileExists, filePath, url

### Community 101 - "asset_index_state.dart"
Cohesion: 0.22
Nodes (7): assetBundles, audio, copyWith, ExistingAssetsListsState, images, models, pdf

### Community 102 - "library_state.dart"
Cohesion: 0.22
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 103 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 105 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 106 - "help_dialog.dart"
Cohesion: 0.25
Nodes (6): build, _HelpListTile, icon, onTap, showHelpDialog, title

### Community 108 - "asset_lists.dart"
Cohesion: 0.25
Nodes (7): assetBundles, AssetLists, audio, copyWith, images, models, pdf

### Community 109 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 110 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 111 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 112 - "log_entry.dart"
Cohesion: 0.29
Nodes (5): level, LogEntry, LogLevel, message, timestamp

### Community 113 - "startup_update.dart"
Cohesion: 0.29
Nodes (6): _checkingManually, child, clear, manual, start, _startup

### Community 114 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 115 - "package:flutter/services.dart"
Cohesion: 0.29
Nodes (4): copyToClipboard, setData, showSnackBarAfterCopying, main

### Community 116 - "update_dialog.dart"
Cohesion: 0.33
Nodes (3): latestVersion, result, showDownloadLatestVersionDialog

### Community 117 - "rename_old_backups_dialog.dart"
Cohesion: 0.33
Nodes (5): fixed, fixFilename, index, original, RenameData

### Community 118 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 119 - "log_providers.dart"
Cohesion: 0.33
Nodes (3): logs, lowerQuery, where

### Community 122 - "mods_grid.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsGrid

### Community 123 - "mods_list.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsList

### Community 124 - "log_line_item.dart"
Cohesion: 0.40
Nodes (4): build, _copyToClipboard, entry, LogLineItem

### Community 125 - "error_message.dart"
Cohesion: 0.40
Nodes (3): build, e, onRetry

### Community 126 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 127 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 128 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 129 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1259 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1254 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1430 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **16 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `.MessageHandler`, `Size`, `flutter_window.h`, `WindowClassRegistrar`, `FlutterWindow`, `win32_window.cpp`?**
  _High betweenness centrality (0.023) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1259 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `settingsProvider` to `modsProvider`, `storageProvider`, `settings_dialog.dart`, `directories.dart`, `directories_state.dart`?**
  _High betweenness centrality (0.020) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `settingsProvider`?**
  _High betweenness centrality (0.018) - this node is a cross-community bridge._
- **Should `storage.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.046511627906976744 - nodes in this community are weakly interconnected._
