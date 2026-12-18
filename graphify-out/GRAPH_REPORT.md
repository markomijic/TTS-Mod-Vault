# Graph Report - TTS-Mod-Vault  (2026-12-18)

## Corpus Check
- 197 files · ~72,879 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2119 nodes · 3749 edges · 123 communities (110 shown, 13 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- zip_central_directory_reader.dart
- mod.dart
- existing_backups.dart
- storage.dart
- app_localizations.dart
- backup_state.dart
- settingsProvider
- library_loader.dart
- bulk_actions.dart
- dart:ui
- download.dart
- settings_dialog.dart
- package:hooks_riverpod/hooks_riverpod.dart
- startup_update.dart
- settings_state.dart
- sidebar.dart
- my_application.cc
- library.dart
- backup_writer.dart
- sort_and_filter.dart
- select_directories_widget_test.dart
- win32_window.cpp
- graphify.py
- FlutterWindow
- backup.dart
- library_providers.dart
- delete_assets_test.dart
- library_identity_test.dart
- package:tts_mod_vault/src/library/library_providers.dart
- selected_mod_view.dart
- directories_state.dart
- selected_mod_actions_menu.dart
- pdf_thumbnail.dart
- mods_page.dart
- workshop_install.dart
- AppDelegate
- package:tts_mod_vault/src/settings/settings_providers.dart
- modsProvider
- delete_assets_state.dart
- sort_and_filter_state.dart
- workshop_test.dart
- package:material_ui/material_ui.dart
- download_validation_dialog.dart
- HookConsumerWidget
- package:flutter_test/flutter_test.dart
- actionInProgressProvider
- bulkActionsProvider
- dart:typed_data
- debug_console.dart
- release_check.dart
- package:tts_mod_vault/src/library/mod.dart
- directories.dart
- Win32Window
- StatelessWidget
- images_viewer_grid_card.dart
- workshop_file.dart
- bulk_actions_state.dart
- utils.cpp
- asset_index.dart
- delete_assets.dart
- backup_lookup.dart
- package:hooks_riverpod/legacy.dart
- url_check_results_dialog.dart
- download_by_id_result.dart
- backup_cache.dart
- package:tts_mod_vault/src/storage/storage_providers.dart
- backup_sort_and_filter_state.dart
- mod_update_result.dart
- backup_sort_and_filter.dart
- dart:io
- cleanup.dart
- single_mod_backup_dialog.dart
- bulk_results.dart
- bulk_url_check_results_dialog.dart
- restore_test.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- url_replacement_preset.dart
- asset_name.dart
- storageProvider
- asset_deletion.dart
- existing_backups_state.dart
- import_backup.dart
- desktop_picker.dart
- ConsumerWidget
- bulk_update_results_dialog.dart
- editable_list.dart
- confirmation.dart
- pdf_thumbnail_test.dart
- backup_catalog_test.dart
- .MessageHandler
- release_check_test.dart
- backup_writer_test.dart
- main.dart
- String?
- asset_index_state.dart
- List
- library_state.dart
- files.dart
- app.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- Storage
- cleanup_state.dart
- rename_old_backups_dialog.dart
- mod_url_check_result.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- mods_grid.dart
- package:flutter/services.dart
- message_progress_indicator.dart
- links.dart
- section_header.dart
- Size
- url_help.dart
- clickable_popup_menu_item.dart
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

## Communities (123 total, 13 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, allProcessedMods, allStorageUpdates, assetKeys, assets, _assetUrlRegex, batches, buildAssetListsFromUrls (+89 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "zip_central_directory_reader.dart"
Cohesion: 0.04
Nodes (38): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+30 more)

### Community 3 - "mod.dart"
Cohesion: 0.05
Nodes (40): assetBundles, AssetLists, audio, copyWith, images, models, pdf, ExistingBackupStatusEnum (+32 more)

### Community 4 - "existing_backups.dart"
Cohesion: 0.05
Nodes (30): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+22 more)

### Community 5 - "storage.dart"
Cohesion: 0.05
Nodes (42): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+34 more)

### Community 6 - "app_localizations.dart"
Cohesion: 0.05
Nodes (29): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter, copyWith, ExistingBackup, filename, filepath (+21 more)

### Community 7 - "backup_state.dart"
Cohesion: 0.05
Nodes (37): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+29 more)

### Community 8 - "settingsProvider"
Cohesion: 0.10
Nodes (38): HelpMenu, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt, updateChecksProvider (+30 more)

### Community 9 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 10 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (37): DeleteAssetsNotifier, backupProvider, build, useBackupSnackbar, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll (+29 more)

### Community 11 - "dart:ui"
Cohesion: 0.07
Nodes (20): JsonConflictChoice, result, showBackupConfirmDialog, result, showJsonConflictDialog, backup, build, backup (+12 more)

### Community 12 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 13 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 15 - "startup_update.dart"
Cohesion: 0.08
Nodes (20): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, _checkingManually (+12 more)

### Community 16 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 17 - "sidebar.dart"
Cohesion: 0.09
Nodes (14): icon, isDisabled, isExpanded, label, onPressed, width, showBackupContextMenu, estimatedParentMenuWidth (+6 more)

### Community 18 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 19 - "library.dart"
Cohesion: 0.08
Nodes (24): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetListsFromUrls, _getAssetMapByType, _getAssetsByType, getCompleteMod (+16 more)

### Community 20 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 21 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 22 - "select_directories_widget_test.dart"
Cohesion: 0.08
Nodes (18): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+10 more)

### Community 23 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 24 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 25 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 26 - "backup.dart"
Cohesion: 0.10
Nodes (13): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+5 more)

### Community 27 - "library_providers.dart"
Cohesion: 0.10
Nodes (18): allMods, data, filteredMods, list, map, modsByPath, modsState, modType (+10 more)

### Community 28 - "delete_assets_test.dart"
Cohesion: 0.10
Nodes (18): build, bundle, container, deleteUnshared, duplicate, getAllModUrls, getModUrlsBulk, image (+10 more)

### Community 29 - "library_identity_test.dart"
Cohesion: 0.11
Nodes (13): _Directory, byPath, container, failWrites, fixture, main, restart, root (+5 more)

### Community 30 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.12
Nodes (9): Asset, AssetTypeEnum, asset, type, asset, assetType, mod, showReplaceUrlDialog (+1 more)

### Community 31 - "selected_mod_view.dart"
Cohesion: 0.11
Nodes (14): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+6 more)

### Community 32 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 33 - "selected_mod_actions_menu.dart"
Cohesion: 0.11
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 34 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 35 - "mods_page.dart"
Cohesion: 0.12
Nodes (5): filteredBackupsProvider, BackupsPage, _BackupsTitle, build, build

### Community 36 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 37 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 38 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.21
Nodes (4): initialModsDirExists, initialSavesDirExists, message, save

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

### Community 43 - "package:material_ui/material_ui.dart"
Cohesion: 0.12
Nodes (9): CHANGE, getChangelog, showChangelogDialog, darkTheme, cleanUpNotifier, cleanUpState, useCleanupSnackbar, showSnackBar (+1 more)

### Community 44 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, icon (+7 more)

### Community 45 - "HookConsumerWidget"
Cohesion: 0.15
Nodes (16): selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage (+8 more)

### Community 46 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.12
Nodes (10): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover (+2 more)

### Community 47 - "actionInProgressProvider"
Cohesion: 0.19
Nodes (17): actionInProgressProvider, backupSortAndFilterProvider, BackupFilterButton, build, BackupSortButton, build, build, BulkActionsMenu (+9 more)

### Community 48 - "bulkActionsProvider"
Cohesion: 0.16
Nodes (17): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, Vault, cleanupProvider (+9 more)

### Community 49 - "dart:typed_data"
Cohesion: 0.12
Nodes (10): PdfThumbnailRenderer, render, _render, _renderDpi, _tail, close, closed, fetch (+2 more)

### Community 50 - "debug_console.dart"
Cohesion: 0.13
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 51 - "release_check.dart"
Cohesion: 0.13
Nodes (10): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag (+2 more)

### Community 52 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.16
Nodes (7): buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog, summaryParts, bulkActionLimited, main

### Community 53 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 54 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 55 - "StatelessWidget"
Cohesion: 0.13
Nodes (13): _GradientDivider, _SidebarItem, build, HelpTooltip, _PlaceholderTile, _GroupedResult, _MissingFilesButton, _OpenImagesViewerButton (+5 more)

### Community 57 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 58 - "bulk_actions_state.dart"
Cohesion: 0.14
Nodes (12): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+4 more)

### Community 59 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 60 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 61 - "delete_assets.dart"
Cohesion: 0.14
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAsset, getModsSharingAssetStatic (+3 more)

### Community 62 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 63 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.16
Nodes (4): initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 64 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 65 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 66 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 67 - "package:tts_mod_vault/src/storage/storage_providers.dart"
Cohesion: 0.17
Nodes (7): container, entry, file, main, container, main, root

### Community 68 - "backup_sort_and_filter_state.dart"
Cohesion: 0.15
Nodes (11): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel (+3 more)

### Community 69 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 70 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 71 - "dart:io"
Cohesion: 0.18
Nodes (7): build, path, header, main, main, read, root

### Community 72 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 73 - "single_mod_backup_dialog.dart"
Cohesion: 0.23
Nodes (7): BackupLocationChoice, mod, PostBackupDeletionEnum, initialBehavior, title, build, title

### Community 74 - "bulk_results.dart"
Cohesion: 0.17
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 75 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 76 - "restore_test.dart"
Cohesion: 0.17
Nodes (11): archive, container, image, importer, main, mods, newer, older (+3 more)

### Community 77 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 78 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 79 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 80 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 81 - "storageProvider"
Cohesion: 0.18
Nodes (11): CleanupNotifier, _plan, checkAllModAndSaveDomains, deleteMod, getUrlsByMod, _indexEntry, setAudioVisibility, updateSelectedMod (+3 more)

### Community 82 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 83 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 84 - "import_backup.dart"
Cohesion: 0.18
Nodes (5): importBackupFromPath, importJson, _indexImport, ref, height

### Community 85 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 86 - "ConsumerWidget"
Cohesion: 0.20
Nodes (9): BackupsView, _BulkActionsDropDownButton, DownloadProgressBar, UrlCheckProgressBar, filteredModsProvider, _AudioAssetsButton, ModsColumn, build (+1 more)

### Community 87 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 88 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 89 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 90 - "pdf_thumbnail_test.dart"
Cohesion: 0.22
Nodes (6): dispose, disposed, _Document, main, _page, readPages

### Community 91 - "backup_catalog_test.dart"
Cohesion: 0.20
Nodes (8): add, addMod, backups, catalog, container, main, paths, root

### Community 94 - "backup_writer_test.dart"
Cohesion: 0.22
Nodes (6): main, root, send, source, target, write

### Community 95 - "main.dart"
Cohesion: 0.22
Nodes (6): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize

### Community 96 - "String?"
Cohesion: 0.22
Nodes (5): UpdateChecks, type, fileExists, filePath, url

### Community 97 - "asset_index_state.dart"
Cohesion: 0.22
Nodes (7): assetBundles, audio, copyWith, ExistingAssetsListsState, images, models, pdf

### Community 98 - "List"
Cohesion: 0.22
Nodes (5): label, subtypes, build, mods, ModsList

### Community 99 - "library_state.dart"
Cohesion: 0.22
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 100 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 103 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 104 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 105 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 106 - "Storage"
Cohesion: 0.29
Nodes (6): BackupCache, Storage, _Cache, _Storage, _Storage, _Storage

### Community 107 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 108 - "rename_old_backups_dialog.dart"
Cohesion: 0.33
Nodes (5): fixed, fixFilename, index, original, RenameData

### Community 109 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 111 - "mods_grid.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsGrid

### Community 112 - "package:flutter/services.dart"
Cohesion: 0.40
Nodes (3): copyToClipboard, setData, showSnackBarAfterCopying

### Community 113 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 114 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 115 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 116 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1240 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1235 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1410 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **13 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DirectoriesNotifier` connect `storageProvider` to `directories_state.dart`, `modsProvider`, `settingsProvider`, `settings_dialog.dart`, `directories.dart`?**
  _High betweenness centrality (0.039) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1240 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `storageProvider`?**
  _High betweenness centrality (0.038) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `Win32Window` connect `Win32Window` to `flutter_window.h`, `Size`, `win32_window.cpp`, `FlutterWindow`, `.MessageHandler`?**
  _High betweenness centrality (0.024) - this node is a cross-community bridge._
- **Should `zip_central_directory_reader.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0425531914893617 - nodes in this community are weakly interconnected._
