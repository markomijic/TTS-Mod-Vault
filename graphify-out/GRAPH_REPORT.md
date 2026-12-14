# Graph Report - TTS-Mod-Vault  (2026-12-14)

## Corpus Check
- 189 files · ~69,744 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2046 nodes · 3605 edges · 125 communities (108 shown, 17 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- storage.dart
- backup_state.dart
- modsProvider
- workshop_install.dart
- zip_central_directory_reader.dart
- library_loader.dart
- bulk_actions.dart
- download.dart
- settings_dialog.dart
- package:hooks_riverpod/hooks_riverpod.dart
- mod.dart
- settings_state.dart
- package:tts_mod_vault/src/settings/settings_providers.dart
- sidebar.dart
- package:tts_mod_vault/src/library/mod.dart
- library.dart
- settingsProvider
- my_application.cc
- help_dialog.dart
- mods_grid_card.dart
- backup_writer.dart
- mods_page.dart
- sort_and_filter.dart
- package:material_ui/material_ui.dart
- delete_assets_test.dart
- graphify.py
- restore_test.dart
- library_providers.dart
- select_directories_widget_test.dart
- app_providers.dart
- selected_mod_view.dart
- library_identity_test.dart
- directories_state.dart
- pdf_thumbnail_renderer.dart
- HookConsumerWidget
- AppDelegate
- delete_assets_state.dart
- backup.dart
- sort_and_filter_state.dart
- existing_backups.dart
- debug_console.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- download_validation_dialog.dart
- images_viewer_grid_card.dart
- backup_providers.dart
- bulk_results.dart
- utils.cpp
- StatelessWidget
- asset_index.dart
- List
- delete_assets.dart
- package:flutter_hooks/flutter_hooks.dart
- backup_lookup.dart
- directories.dart
- download_by_id_result.dart
- Win32Window
- win32_window.cpp
- backup_cache.dart
- pdf_thumbnail.dart
- bulk_actions_state.dart
- package:tts_mod_vault/src/storage/storage_providers.dart
- backup_sort_and_filter_state.dart
- mod_update_result.dart
- url_check_results_dialog.dart
- app_localizations.dart
- backup_sort_and_filter.dart
- cleanup.dart
- storageProvider
- bulk_url_check_results_dialog.dart
- desktop_picker.dart
- workshop_test.dart
- dart:io
- custom_tooltip.dart
- desktop_picker_test.dart
- .MessageHandler
- url_replacement_preset.dart
- asset_name.dart
- asset_deletion.dart
- bulkActionsProvider
- existing_backups_state.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- WindowClassRegistrar
- FlutterWindow
- BulkActionsNotifier
- existing_backup.dart
- bulk_update_results_dialog.dart
- editable_list.dart
- confirmation.dart
- backup_catalog_test.dart
- .MessageHandler
- ConsumerWidget
- asset_index_state.dart
- package:hooks_riverpod/legacy.dart
- library_state.dart
- main.dart
- asset_lists.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- app_localizations_en.dart
- log_entry.dart
- app.dart
- cleanup_state.dart
- zip_asset_counter.dart
- mod_url_check_result.dart
- search.dart
- package:flutter_test/flutter_test.dart
- AppLocalizations
- message_progress_indicator.dart
- Fake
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
- `_Storage` --implements--> `Storage`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/storage/storage.dart
- `_Storage` --inherits--> `Storage`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/storage/storage.dart
- `_Storage` --inherits--> `Storage`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/storage/storage.dart

## Import Cycles
- None detected.

## Communities (125 total, 17 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, allProcessedMods, allStorageUpdates, assetKeys, assets, _assetUrlRegex, batches, buildAssetListsFromUrls (+89 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "storage.dart"
Cohesion: 0.05
Nodes (42): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+34 more)

### Community 3 - "backup_state.dart"
Cohesion: 0.05
Nodes (37): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+29 more)

### Community 4 - "modsProvider"
Cohesion: 0.09
Nodes (38): build, SelectDirectoriesWidget, build, SplashPage, ExistingAssetsNotifier, deleteAssetsProvider, existingAssetListsProvider, CleanupNotifier (+30 more)

### Community 5 - "workshop_install.dart"
Cohesion: 0.05
Nodes (31): checkForUpdatesOnGitHub, _checkIfLatestVersionIsNewer, currentParts, false, getGitHubReleaseUrl, latestParts, create, _discard (+23 more)

### Community 6 - "zip_central_directory_reader.dart"
Cohesion: 0.05
Nodes (33): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+25 more)

### Community 7 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 8 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (36): backupProvider, useBackupSnackbar, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+28 more)

### Community 9 - "download.dart"
Cohesion: 0.06
Nodes (29): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+21 more)

### Community 10 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 11 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.12
Nodes (3): bulkActionLimited, selectedMod, main

### Community 12 - "mod.dart"
Cohesion: 0.06
Nodes (30): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, cacheUpdate, createdAtTimestamp (+22 more)

### Community 13 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 14 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.11
Nodes (12): initialModsDirExists, initialSavesDirExists, result, showBackupConfirmDialog, BackupLocationChoice, mod, PostBackupDeletionEnum, initialBehavior (+4 more)

### Community 15 - "sidebar.dart"
Cohesion: 0.08
Nodes (15): icon, isDisabled, isExpanded, label, onPressed, width, showBackupContextMenu, message (+7 more)

### Community 16 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.08
Nodes (22): buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog, summaryParts, Mod, allMods, hasSharedAssets (+14 more)

### Community 17 - "library.dart"
Cohesion: 0.07
Nodes (24): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetListsFromUrls, _getAssetMapByType, _getAssetsByType, getCompleteMod (+16 more)

### Community 18 - "settingsProvider"
Cohesion: 0.16
Nodes (25): actionInProgressProvider, backupSortAndFilterProvider, BackupFilterButton, build, BackupSortButton, build, build, BulkActionsMenu (+17 more)

### Community 19 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 20 - "help_dialog.dart"
Cohesion: 0.10
Nodes (15): build, _HelpListTile, icon, onTap, packageInfo, showHelpDialog, title, build (+7 more)

### Community 21 - "mods_grid_card.dart"
Cohesion: 0.10
Nodes (14): ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backup, build, backup, BackupsListItem (+6 more)

### Community 22 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 23 - "mods_page.dart"
Cohesion: 0.09
Nodes (6): filteredBackupsProvider, BackupsPage, _BackupsTitle, build, BackupsView, build

### Community 24 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 25 - "package:material_ui/material_ui.dart"
Cohesion: 0.09
Nodes (8): CHANGE, getChangelog, showChangelogDialog, darkTheme, openUrl, ClickablePopupMenuItem, showSnackBar, snackBar

### Community 26 - "delete_assets_test.dart"
Cohesion: 0.09
Nodes (21): Storage, build, bundle, container, deleteUnshared, duplicate, getAllModUrls, getModUrlsBulk (+13 more)

### Community 27 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 28 - "restore_test.dart"
Cohesion: 0.10
Nodes (17): main, root, send, source, target, write, archive, container (+9 more)

### Community 29 - "library_providers.dart"
Cohesion: 0.09
Nodes (18): allMods, data, filteredMods, list, map, modsByPath, modsState, modType (+10 more)

### Community 30 - "select_directories_widget_test.dart"
Cohesion: 0.10
Nodes (15): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, _Library (+7 more)

### Community 31 - "app_providers.dart"
Cohesion: 0.10
Nodes (12): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+4 more)

### Community 32 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (14): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+6 more)

### Community 33 - "library_identity_test.dart"
Cohesion: 0.11
Nodes (13): _Directory, byPath, container, failWrites, fixture, main, restart, root (+5 more)

### Community 34 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 35 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.11
Nodes (11): _acquire, _active, completer, doc, _maxConcurrent, _release, _renderDpi, renderPdfFirstPage (+3 more)

### Community 36 - "HookConsumerWidget"
Cohesion: 0.13
Nodes (18): selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage (+10 more)

### Community 37 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 38 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 39 - "backup.dart"
Cohesion: 0.11
Nodes (9): ref, resetMessage, _resolveSources, _runWriter, importBackupFromPath, importJson, _indexImport, ref (+1 more)

### Community 40 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 41 - "existing_backups.dart"
Cohesion: 0.12
Nodes (14): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+6 more)

### Community 42 - "debug_console.dart"
Cohesion: 0.13
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 43 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.14
Nodes (10): Asset, type, filePath, getExtensionByType, fileExists, filePath, AssetTypeEnum, url (+2 more)

### Community 44 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DownloadValidationResultsDialog, _GroupedResult, icon (+7 more)

### Community 46 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 47 - "bulk_results.dart"
Cohesion: 0.14
Nodes (8): BulkResult, navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results, main

### Community 48 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 49 - "StatelessWidget"
Cohesion: 0.14
Nodes (12): _GradientDivider, _SidebarItem, build, HelpTooltip, _DomainReachabilityResultsDialog, _MissingFilesButton, _OpenImagesViewerButton, SettingsFeaturesColumn (+4 more)

### Community 50 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 51 - "List"
Cohesion: 0.14
Nodes (8): label, subtypes, build, mods, ModsGrid, build, mods, ModsList

### Community 52 - "delete_assets.dart"
Cohesion: 0.14
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAsset, getModsSharingAssetStatic (+3 more)

### Community 53 - "package:flutter_hooks/flutter_hooks.dart"
Cohesion: 0.18
Nodes (6): fixed, fixFilename, index, original, RenameData, showUpdateUrlsDialog

### Community 54 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 55 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 56 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 57 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 58 - "win32_window.cpp"
Cohesion: 0.19
Nodes (4): Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 59 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 60 - "pdf_thumbnail.dart"
Cohesion: 0.15
Nodes (10): asset, build, fileName, icon, iconColor, label, PdfThumbnail, _PlaceholderTile (+2 more)

### Community 61 - "bulk_actions_state.dart"
Cohesion: 0.15
Nodes (11): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, label (+3 more)

### Community 62 - "package:tts_mod_vault/src/storage/storage_providers.dart"
Cohesion: 0.17
Nodes (7): container, entry, file, main, container, main, root

### Community 63 - "backup_sort_and_filter_state.dart"
Cohesion: 0.15
Nodes (11): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel (+3 more)

### Community 64 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 65 - "url_check_results_dialog.dart"
Cohesion: 0.15
Nodes (12): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, showUrlCheckResults (+4 more)

### Community 66 - "app_localizations.dart"
Cohesion: 0.17
Nodes (9): appTitle, delegate, isSupported, load, localeName, localizationsDelegates, lookupAppLocalizations, shouldReload (+1 more)

### Community 67 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 68 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 69 - "storageProvider"
Cohesion: 0.17
Nodes (12): _plan, updateUrlPrefixesAllMods, checkAllModAndSaveDomains, deleteMod, getUrlsByMod, _indexEntry, setAudioVisibility, updateSelectedMod (+4 more)

### Community 70 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 71 - "desktop_picker.dart"
Cohesion: 0.17
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 72 - "workshop_test.dart"
Cohesion: 0.17
Nodes (8): container, main, mod, original, requests, root, steam, workshop

### Community 73 - "dart:io"
Cohesion: 0.18
Nodes (7): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, build, path

### Community 75 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 76 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 78 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 79 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 80 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 81 - "bulkActionsProvider"
Cohesion: 0.22
Nodes (11): BackupNotifier, createBackup, existingBackupsProvider, build, RenameOldBackupsDialog, bulkActionsProvider, build, BulkActionsProgressBar (+3 more)

### Community 82 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 83 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.18
Nodes (6): backups, BackupsGrid, build, backups, BackupsList, build

### Community 84 - "WindowClassRegistrar"
Cohesion: 0.18
Nodes (4): Win32Window::Destroy(), WindowClassRegistrar, class_registered_, instance_

### Community 85 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 86 - "BulkActionsNotifier"
Cohesion: 0.29
Nodes (10): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, Vault, cleanupProvider (+2 more)

### Community 87 - "existing_backup.dart"
Cohesion: 0.20
Nodes (9): copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath, parentFolderName (+1 more)

### Community 88 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 89 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 90 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 91 - "backup_catalog_test.dart"
Cohesion: 0.20
Nodes (8): add, addMod, backups, catalog, container, main, paths, root

### Community 93 - "ConsumerWidget"
Cohesion: 0.22
Nodes (8): _BulkActionsDropDownButton, DownloadProgressBar, UrlCheckProgressBar, filteredModsProvider, _AudioAssetsButton, ModsColumn, build, ModsView

### Community 94 - "asset_index_state.dart"
Cohesion: 0.22
Nodes (7): assetBundles, audio, copyWith, ExistingAssetsListsState, images, models, pdf

### Community 95 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.22
Nodes (4): initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 96 - "library_state.dart"
Cohesion: 0.22
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 97 - "main.dart"
Cohesion: 0.25
Nodes (6): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize

### Community 98 - "asset_lists.dart"
Cohesion: 0.25
Nodes (7): assetBundles, AssetLists, audio, copyWith, images, models, pdf

### Community 99 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 100 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 101 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 103 - "log_entry.dart"
Cohesion: 0.29
Nodes (5): level, LogEntry, LogLevel, message, timestamp

### Community 105 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 106 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 108 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 111 - "AppLocalizations"
Cohesion: 0.40
Nodes (4): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of

### Community 113 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 114 - "Fake"
Cohesion: 0.50
Nodes (3): BackupCache, _Cache, _Storage

### Community 115 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 116 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 117 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1188 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1183 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1363 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **17 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `String?`, `WindowClassRegistrar`, `FlutterWindow`, `Size`, `win32_window.cpp`, `.MessageHandler`?**
  _High betweenness centrality (0.029) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1188 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `modsProvider` to `directories_state.dart`, `settings_dialog.dart`, `storageProvider`, `directories.dart`?**
  _High betweenness centrality (0.020) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `modsProvider`?**
  _High betweenness centrality (0.018) - this node is a cross-community bridge._
- **Should `storage.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.046511627906976744 - nodes in this community are weakly interconnected._
