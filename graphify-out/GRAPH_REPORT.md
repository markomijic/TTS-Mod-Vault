# Graph Report - TTS-Mod-Vault  (2026-12-14)

## Corpus Check
- 191 files · ~69,911 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2050 nodes · 3613 edges · 122 communities (110 shown, 12 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- app_localizations.dart
- existing_backups.dart
- mod.dart
- storage.dart
- backup_state.dart
- package:material_ui/material_ui.dart
- library_loader.dart
- download.dart
- package:tts_mod_vault/src/library/mod.dart
- bulk_actions.dart
- settings_dialog.dart
- package:tts_mod_vault/src/library/library_providers.dart
- package:path/path.dart
- settings_state.dart
- directoriesProvider
- selected_mod_actions_menu.dart
- my_application.cc
- backup_writer.dart
- modsProvider
- package:hooks_riverpod/hooks_riverpod.dart
- sort_and_filter.dart
- select_directories_widget_test.dart
- library.dart
- delete_assets_test.dart
- win32_window.cpp
- graphify.py
- restore_test.dart
- selected_mod_view.dart
- FlutterWindow
- HookConsumerWidget
- library_identity_test.dart
- url_check_results_dialog.dart
- library_providers.dart
- directories_state.dart
- pdf_thumbnail_renderer.dart
- help_dialog.dart
- zip_central_directory_reader.dart
- AppDelegate
- workshop_test.dart
- app_providers.dart
- delete_assets_state.dart
- sort_and_filter_state.dart
- download_validation_dialog.dart
- directories.dart
- workshop_install.dart
- Win32Window
- debug_console.dart
- StateNotifier
- pdf_thumbnail.dart
- workshop_file.dart
- utils.cpp
- StatelessWidget
- replace_url_dialog.dart
- asset_index.dart
- delete_assets.dart
- images_viewer_grid_card.dart
- backup_lookup.dart
- package:hooks_riverpod/legacy.dart
- download_by_id_result.dart
- backup_cache.dart
- bulk_actions_state.dart
- package:tts_mod_vault/src/storage/storage_providers.dart
- mod_update_result.dart
- build
- dart:io
- log_entry.dart
- bulkActionsProvider
- cleanup.dart
- backup_sort_and_filter_state.dart
- bulk_url_check_results_dialog.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- url_replacement_preset.dart
- sidebar.dart
- release_check.dart
- asset_name.dart
- asset_deletion.dart
- backups_page.dart
- existing_backups_state.dart
- ConsumerWidget
- package:tts_mod_vault/src/assets/asset_type.dart
- String?
- storageProvider
- existing_backup.dart
- bulk_update_results_dialog.dart
- mod_context_menu.dart
- log_notifier.dart
- editable_list.dart
- confirmation.dart
- backup_catalog_test.dart
- .MessageHandler
- List
- library_state.dart
- files.dart
- asset_index_state.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- app.dart
- log_panel.dart
- mod_url_check_result.dart
- log_providers.dart
- error_message.dart
- package:flutter_test/flutter_test.dart
- backups_list.dart
- mods_list.dart
- search.dart
- message_progress_indicator.dart
- links.dart
- section_header.dart
- Size
- DeleteAssetsNotifier
- url_help.dart
- snack_bar.dart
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
- `_Storage` --implements--> `Storage`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/storage/storage.dart
- `_Storage` --inherits--> `Storage`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/storage/storage.dart
- `_Storage` --inherits--> `Storage`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/storage/storage.dart

## Import Cycles
- None detected.

## Communities (122 total, 12 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, allProcessedMods, allStorageUpdates, assetKeys, assets, _assetUrlRegex, batches, buildAssetListsFromUrls (+89 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "app_localizations.dart"
Cohesion: 0.05
Nodes (29): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter, addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses (+21 more)

### Community 3 - "existing_backups.dart"
Cohesion: 0.05
Nodes (33): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+25 more)

### Community 4 - "mod.dart"
Cohesion: 0.05
Nodes (39): assetBundles, AssetLists, audio, copyWith, images, models, pdf, ExistingBackupStatusEnum (+31 more)

### Community 5 - "storage.dart"
Cohesion: 0.05
Nodes (42): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+34 more)

### Community 6 - "backup_state.dart"
Cohesion: 0.05
Nodes (37): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+29 more)

### Community 7 - "package:material_ui/material_ui.dart"
Cohesion: 0.07
Nodes (21): CHANGE, getChangelog, showChangelogDialog, darkTheme, buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog (+13 more)

### Community 8 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 9 - "download.dart"
Cohesion: 0.05
Nodes (29): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+21 more)

### Community 10 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.08
Nodes (11): BulkResult, bulkActionLimited, navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results (+3 more)

### Community 11 - "bulk_actions.dart"
Cohesion: 0.10
Nodes (33): backupProvider, build, useBackupSnackbar, backupAllMods, BulkActionsNotifier, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll (+25 more)

### Community 12 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 13 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.11
Nodes (13): asset, type, importBackupFromPath, importJson, _indexImport, ref, fixed, fixFilename (+5 more)

### Community 14 - "package:path/path.dart"
Cohesion: 0.09
Nodes (13): ref, resetMessage, _resolveSources, _runWriter, ExistingBackup, JsonConflictChoice, showBackupContextMenu, result (+5 more)

### Community 15 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 16 - "directoriesProvider"
Cohesion: 0.11
Nodes (26): build, SelectDirectoriesWidget, build, SplashPage, createBackup, backupCacheProvider, existingBackupsProvider, ExistingBackupsStateNotifier (+18 more)

### Community 17 - "selected_mod_actions_menu.dart"
Cohesion: 0.08
Nodes (19): cleanUpNotifier, cleanUpState, Mod, allMods, hasSharedAssets, includeShared, modEntries, modNameMap (+11 more)

### Community 18 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 19 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 20 - "modsProvider"
Cohesion: 0.20
Nodes (24): actionInProgressProvider, build, ToolsMenu, deleteAssetsProvider, validateModAfterDownload, _getAssetListsFromUrls, modsProvider, multiModsProvider (+16 more)

### Community 21 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.13
Nodes (3): initialModsDirExists, initialSavesDirExists, message

### Community 22 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 23 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (17): BackupCache, _Cache, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize (+9 more)

### Community 24 - "library.dart"
Cohesion: 0.08
Nodes (22): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetsByType, getCompleteMod, getModBackupStatus, _getModWithBackup (+14 more)

### Community 25 - "delete_assets_test.dart"
Cohesion: 0.09
Nodes (20): Storage, build, bundle, container, deleteUnshared, duplicate, getAllModUrls, getModUrlsBulk (+12 more)

### Community 26 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 27 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 28 - "restore_test.dart"
Cohesion: 0.10
Nodes (17): main, root, send, source, target, write, archive, container (+9 more)

### Community 29 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+7 more)

### Community 30 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 31 - "HookConsumerWidget"
Cohesion: 0.11
Nodes (20): selectedUrlProvider, AssetsUrl, build, backupSortAndFilterProvider, _publish, BackupFilterButton, build, BackupProgressBar (+12 more)

### Community 32 - "library_identity_test.dart"
Cohesion: 0.11
Nodes (13): _Directory, byPath, container, failWrites, fixture, main, restart, root (+5 more)

### Community 33 - "url_check_results_dialog.dart"
Cohesion: 0.10
Nodes (16): build, DownloadProgressBar, build, UrlCheckProgressBar, build, cached, index, _InvalidUrlRow (+8 more)

### Community 34 - "library_providers.dart"
Cohesion: 0.10
Nodes (17): allMods, data, filteredMods, list, map, modsByPath, modsState, modType (+9 more)

### Community 35 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 36 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.11
Nodes (11): _acquire, _active, completer, doc, _maxConcurrent, _release, _renderDpi, renderPdfFirstPage (+3 more)

### Community 37 - "help_dialog.dart"
Cohesion: 0.14
Nodes (10): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, latestVersion (+2 more)

### Community 38 - "zip_central_directory_reader.dart"
Cohesion: 0.11
Nodes (18): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+10 more)

### Community 39 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 40 - "workshop_test.dart"
Cohesion: 0.13
Nodes (9): main, container, main, mod, original, requests, root, steam (+1 more)

### Community 41 - "app_providers.dart"
Cohesion: 0.12
Nodes (9): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+1 more)

### Community 42 - "delete_assets_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, currentFile, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo (+8 more)

### Community 43 - "sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+8 more)

### Community 44 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, icon (+7 more)

### Community 45 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 46 - "workshop_install.dart"
Cohesion: 0.12
Nodes (14): _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus, installWorkshopItem (+6 more)

### Community 47 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 48 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 49 - "StateNotifier"
Cohesion: 0.14
Nodes (14): ExistingAssetsNotifier, ExistingAssetsListsState, existingAssetListsProvider, CleanupNotifier, BackupSortAndFilterNotifier, BackupSortAndFilterState, ImportBackupNotifier, _downloadGroup (+6 more)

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
Nodes (12): _GradientDivider, _SidebarItem, build, HelpTooltip, _GroupedResult, _MissingFilesButton, _OpenImagesViewerButton, SettingsFeaturesColumn (+4 more)

### Community 54 - "replace_url_dialog.dart"
Cohesion: 0.15
Nodes (12): Asset, type, fileExists, filePath, AssetTypeEnum, url, asset, assetType (+4 more)

### Community 55 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 56 - "delete_assets.dart"
Cohesion: 0.14
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAsset, getModsSharingAssetStatic (+3 more)

### Community 57 - "images_viewer_grid_card.dart"
Cohesion: 0.20
Nodes (5): showAssetContextMenu, asset, build, ImagesViewerGridCard, main

### Community 58 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 59 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.16
Nodes (4): initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 60 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 61 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 62 - "bulk_actions_state.dart"
Cohesion: 0.15
Nodes (11): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, label (+3 more)

### Community 63 - "package:tts_mod_vault/src/storage/storage_providers.dart"
Cohesion: 0.17
Nodes (7): container, entry, file, main, container, main, root

### Community 64 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 65 - "build"
Cohesion: 0.18
Nodes (10): build, _BulkActionsDropDownButton, BulkActionsMenu, filteredModsProvider, modsSearchQueryProvider, sortAndFilterProvider, build, ModsView (+2 more)

### Community 66 - "dart:io"
Cohesion: 0.17
Nodes (8): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize, build, path

### Community 67 - "log_entry.dart"
Cohesion: 0.17
Nodes (9): level, LogEntry, LogLevel, message, timestamp, build, _copyToClipboard, entry (+1 more)

### Community 68 - "bulkActionsProvider"
Cohesion: 0.24
Nodes (12): selectedPageProvider, build, Sidebar, build, Vault, cleanupProvider, useCleanupSnackbar, BackupNotifier (+4 more)

### Community 69 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 70 - "backup_sort_and_filter_state.dart"
Cohesion: 0.17
Nodes (10): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel, initial (+2 more)

### Community 71 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 72 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 73 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 74 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 75 - "sidebar.dart"
Cohesion: 0.18
Nodes (6): icon, isDisabled, isExpanded, label, onPressed, width

### Community 76 - "release_check.dart"
Cohesion: 0.18
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 77 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 78 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 79 - "backups_page.dart"
Cohesion: 0.20
Nodes (5): filteredBackupsProvider, _BackupsTitle, build, BackupsView, build

### Community 80 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 81 - "ConsumerWidget"
Cohesion: 0.20
Nodes (7): HelpMenu, BackupsPage, _AudioAssetsButton, build, mods, ModsGrid, ModsColumn

### Community 82 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.20
Nodes (4): filePath, getExtensionByType, build, ImagesViewerPage

### Community 83 - "String?"
Cohesion: 0.20
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 84 - "storageProvider"
Cohesion: 0.20
Nodes (10): _plan, updateUrlPrefixesAllMods, checkAllModAndSaveDomains, deleteMod, getUrlsByMod, _indexEntry, setAudioVisibility, updateSelectedMod (+2 more)

### Community 85 - "existing_backup.dart"
Cohesion: 0.20
Nodes (9): copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath, parentFolderName (+1 more)

### Community 86 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 87 - "mod_context_menu.dart"
Cohesion: 0.20
Nodes (7): estimatedParentMenuWidth, estimatedSubmenuWidth, horizontalOffset, screenSize, _showBackupSubmenu, submenuPosition, submenuX

### Community 88 - "log_notifier.dart"
Cohesion: 0.20
Nodes (8): _addEntry, addError, addInfo, addSuccess, addWarning, clear, LogNotifier, maxEntries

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

### Community 97 - "asset_index_state.dart"
Cohesion: 0.25
Nodes (6): assetBundles, audio, copyWith, images, models, pdf

### Community 98 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 99 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 100 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 103 - "log_panel.dart"
Cohesion: 0.33
Nodes (4): filteredLogProvider, build, height, LogPanel

### Community 104 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 105 - "log_providers.dart"
Cohesion: 0.33
Nodes (3): logs, lowerQuery, where

### Community 106 - "error_message.dart"
Cohesion: 0.33
Nodes (4): build, e, ErrorMessage, onRetry

### Community 108 - "backups_list.dart"
Cohesion: 0.40
Nodes (3): backups, BackupsList, build

### Community 109 - "mods_list.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsList

### Community 110 - "search.dart"
Cohesion: 0.60
Nodes (3): build, Search, searchQueryProvider

### Community 111 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 112 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 113 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 114 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1192 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1187 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1365 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **12 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DirectoriesNotifier` connect `StateNotifier` to `directories_state.dart`, `settings_dialog.dart`, `directories.dart`, `modsProvider`, `storageProvider`?**
  _High betweenness centrality (0.030) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1192 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `Win32Window` connect `Win32Window` to `flutter_window.h`, `Size`, `win32_window.cpp`, `.MessageHandler`, `FlutterWindow`?**
  _High betweenness centrality (0.025) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `StateNotifier`?**
  _High betweenness centrality (0.019) - this node is a cross-community bridge._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.05094130675526024 - nodes in this community are weakly interconnected._
