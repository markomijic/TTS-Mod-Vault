# Graph Report - TTS-Mod-Vault  (2026-12-15)

## Corpus Check
- 195 files · ~71,545 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2081 nodes · 3678 edges · 126 communities (112 shown, 14 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- app_localizations.dart
- storage.dart
- library_loader.dart
- bulk_actions.dart
- package:tts_mod_vault/src/settings/settings_providers.dart
- library.dart
- download.dart
- settings_dialog.dart
- mod.dart
- settingsProvider
- modsProvider
- backup_state.dart
- package:hooks_riverpod/hooks_riverpod.dart
- sidebar.dart
- settings_state.dart
- my_application.cc
- help_dialog.dart
- mods_grid_card.dart
- backup_writer.dart
- sort_and_filter.dart
- package:tts_mod_vault/src/library/mod.dart
- delete_assets_test.dart
- win32_window.cpp
- graphify.py
- directoriesProvider
- library_providers.dart
- FlutterWindow
- select_directories_widget_test.dart
- app_providers.dart
- selected_mod_view.dart
- library_identity_test.dart
- directories_state.dart
- pdf_thumbnail_renderer.dart
- dart:io
- HookConsumerWidget
- zip_central_directory_reader.dart
- workshop_install.dart
- AppDelegate
- delete_assets_state.dart
- package:tts_mod_vault/src/library/library_providers.dart
- sort_and_filter_state.dart
- workshop_test.dart
- bulkActionsProvider
- existing_backups.dart
- download_validation_dialog.dart
- directories.dart
- Win32Window
- package:material_ui/material_ui.dart
- debug_console.dart
- List
- backup_providers.dart
- bulk_results.dart
- pdf_thumbnail.dart
- workshop_file.dart
- utils.cpp
- StatelessWidget
- asset_index.dart
- delete_assets.dart
- images_viewer_grid_card.dart
- backup_lookup.dart
- package:hooks_riverpod/legacy.dart
- url_check_results_dialog.dart
- download_by_id_result.dart
- backup_cache.dart
- bulk_actions_state.dart
- package:tts_mod_vault/src/storage/storage_providers.dart
- backup_sort_and_filter_state.dart
- mod_update_result.dart
- backup_sort_and_filter.dart
- release_check.dart
- cleanup.dart
- asset_deletion.dart
- bulk_url_check_results_dialog.dart
- restore_test.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- url_replacement_preset.dart
- asset_name.dart
- import_backup.dart
- log_providers.dart
- desktop_picker.dart
- download_validation_result.dart
- return
- replace_url_dialog.dart
- bulk_update_results_dialog.dart
- log_notifier.dart
- editable_list.dart
- confirmation.dart
- backup_catalog_test.dart
- .MessageHandler
- backup_writer_test.dart
- asset_index_state.dart
- bulk_actions_menu.dart
- library_state.dart
- files.dart
- dart:typed_data
- main.dart
- String?
- asset_lists.dart
- backup_filename.dart
- backups_view.dart
- import_backup_state.dart
- download_state.dart
- app.dart
- SelectedModActionButtons
- cleanup_state.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- backups_grid.dart
- mods_grid.dart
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

## Communities (126 total, 14 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, allProcessedMods, allStorageUpdates, assetKeys, assets, _assetUrlRegex, batches, buildAssetListsFromUrls (+89 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "app_localizations.dart"
Cohesion: 0.05
Nodes (33): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter, copyWith, filename, filepath, fileSize (+25 more)

### Community 3 - "storage.dart"
Cohesion: 0.05
Nodes (42): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+34 more)

### Community 4 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 5 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (36): backupProvider, BackupsPage, useBackupSnackbar, backupAllMods, BulkActionsNotifier, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll (+28 more)

### Community 6 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.08
Nodes (16): initialModsDirExists, initialSavesDirExists, ref, resetMessage, _resolveSources, _runWriter, result, showBackupConfirmDialog (+8 more)

### Community 7 - "library.dart"
Cohesion: 0.05
Nodes (33): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+25 more)

### Community 8 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 9 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 10 - "mod.dart"
Cohesion: 0.06
Nodes (31): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, cacheUpdate, createdAtTimestamp (+23 more)

### Community 11 - "settingsProvider"
Cohesion: 0.13
Nodes (30): actionInProgressProvider, backupSortAndFilterProvider, _publish, BackupFilterButton, build, BackupSortButton, build, build (+22 more)

### Community 12 - "modsProvider"
Cohesion: 0.11
Nodes (29): build, SelectDirectoriesWidget, build, SplashPage, ExistingAssetsNotifier, CleanupNotifier, DeleteAssetsNotifier, _plan (+21 more)

### Community 13 - "backup_state.dart"
Cohesion: 0.06
Nodes (29): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+21 more)

### Community 14 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.10
Nodes (4): selectedMod, build, searchQueryProvider, main

### Community 15 - "sidebar.dart"
Cohesion: 0.09
Nodes (15): icon, isDisabled, isExpanded, label, onPressed, width, showBackupContextMenu, message (+7 more)

### Community 16 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 17 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 18 - "help_dialog.dart"
Cohesion: 0.10
Nodes (15): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, HelpMenu (+7 more)

### Community 19 - "mods_grid_card.dart"
Cohesion: 0.10
Nodes (14): ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backup, build, backup, BackupsListItem (+6 more)

### Community 20 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 21 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 22 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.09
Nodes (18): buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog, summaryParts, Mod, allMods, hasSharedAssets (+10 more)

### Community 23 - "delete_assets_test.dart"
Cohesion: 0.09
Nodes (21): Storage, build, bundle, container, deleteUnshared, duplicate, getAllModUrls, getModUrlsBulk (+13 more)

### Community 24 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 25 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 26 - "directoriesProvider"
Cohesion: 0.12
Nodes (22): existingAssetListsProvider, BackupNotifier, existingBackupsProvider, ImportBackupNotifier, build, ImportJsonDialog, build, RenameOldBackupsDialog (+14 more)

### Community 27 - "library_providers.dart"
Cohesion: 0.09
Nodes (18): allMods, data, filteredMods, list, map, modsByPath, modsState, modType (+10 more)

### Community 28 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 29 - "select_directories_widget_test.dart"
Cohesion: 0.10
Nodes (15): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, _Library (+7 more)

### Community 30 - "app_providers.dart"
Cohesion: 0.10
Nodes (12): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+4 more)

### Community 31 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (14): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+6 more)

### Community 32 - "library_identity_test.dart"
Cohesion: 0.11
Nodes (13): _Directory, byPath, container, failWrites, fixture, main, restart, root (+5 more)

### Community 33 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 34 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.11
Nodes (11): _acquire, _active, completer, doc, _maxConcurrent, _release, _renderDpi, renderPdfFirstPage (+3 more)

### Community 35 - "dart:io"
Cohesion: 0.12
Nodes (9): build, path, header, main, main, read, root, main (+1 more)

### Community 36 - "HookConsumerWidget"
Cohesion: 0.13
Nodes (18): selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage (+10 more)

### Community 37 - "zip_central_directory_reader.dart"
Cohesion: 0.11
Nodes (18): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+10 more)

### Community 38 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 39 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 40 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 41 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.16
Nodes (6): fixed, fixFilename, index, original, RenameData, showUpdateUrlsDialog

### Community 42 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 43 - "workshop_test.dart"
Cohesion: 0.11
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 44 - "bulkActionsProvider"
Cohesion: 0.17
Nodes (17): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, Vault, cleanupProvider (+9 more)

### Community 45 - "existing_backups.dart"
Cohesion: 0.12
Nodes (13): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+5 more)

### Community 47 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+7 more)

### Community 48 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 49 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 50 - "package:material_ui/material_ui.dart"
Cohesion: 0.13
Nodes (7): CHANGE, getChangelog, showChangelogDialog, darkTheme, ClickablePopupMenuItem, showSnackBar, snackBar

### Community 51 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 52 - "List"
Cohesion: 0.13
Nodes (10): label, subtypes, cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains, build (+2 more)

### Community 53 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 54 - "bulk_results.dart"
Cohesion: 0.14
Nodes (8): BulkResult, navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results, main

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
Nodes (12): _GradientDivider, _SidebarItem, build, HelpTooltip, _ResultHeading, _MissingFilesButton, _OpenImagesViewerButton, SettingsFeaturesColumn (+4 more)

### Community 59 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 60 - "delete_assets.dart"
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

### Community 67 - "bulk_actions_state.dart"
Cohesion: 0.15
Nodes (11): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, label (+3 more)

### Community 68 - "package:tts_mod_vault/src/storage/storage_providers.dart"
Cohesion: 0.17
Nodes (7): container, entry, file, main, container, main, root

### Community 69 - "backup_sort_and_filter_state.dart"
Cohesion: 0.15
Nodes (11): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel (+3 more)

### Community 70 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 71 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 72 - "release_check.dart"
Cohesion: 0.17
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 73 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 74 - "asset_deletion.dart"
Cohesion: 0.17
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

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

### Community 81 - "import_backup.dart"
Cohesion: 0.18
Nodes (5): importBackupFromPath, importJson, _indexImport, ref, height

### Community 82 - "log_providers.dart"
Cohesion: 0.18
Nodes (7): logs, lowerQuery, where, build, _copyToClipboard, entry, LogLineItem

### Community 83 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 84 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 85 - "return"
Cohesion: 0.22
Nodes (3): dio, dio, main

### Community 86 - "replace_url_dialog.dart"
Cohesion: 0.22
Nodes (8): Asset, AssetTypeEnum, asset, type, asset, assetType, mod, showReplaceUrlDialog

### Community 87 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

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

### Community 93 - "backup_writer_test.dart"
Cohesion: 0.22
Nodes (6): main, root, send, source, target, write

### Community 94 - "asset_index_state.dart"
Cohesion: 0.22
Nodes (7): assetBundles, audio, copyWith, ExistingAssetsListsState, images, models, pdf

### Community 96 - "library_state.dart"
Cohesion: 0.22
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 97 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 99 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 100 - "main.dart"
Cohesion: 0.25
Nodes (6): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize

### Community 101 - "String?"
Cohesion: 0.25
Nodes (4): type, fileExists, filePath, url

### Community 102 - "asset_lists.dart"
Cohesion: 0.25
Nodes (7): assetBundles, AssetLists, audio, copyWith, images, models, pdf

### Community 103 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 104 - "backups_view.dart"
Cohesion: 0.29
Nodes (5): filteredBackupsProvider, _BackupsTitle, build, BackupsView, build

### Community 105 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 106 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 108 - "SelectedModActionButtons"
Cohesion: 0.29
Nodes (6): deleteAssetsProvider, build, SelectedModActionButtons, build, SelectedModActionsMenu, showModContextMenu

### Community 109 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 110 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.33
Nodes (3): backups, BackupsList, build

### Community 112 - "backups_grid.dart"
Cohesion: 0.40
Nodes (3): backups, BackupsGrid, build

### Community 113 - "mods_grid.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsGrid

### Community 114 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 115 - "Fake"
Cohesion: 0.50
Nodes (3): BackupCache, _Cache, _Storage

### Community 116 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 118 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 119 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1213 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1208 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1387 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **14 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `flutter_window.h`, `.MessageHandler`, `Size`, `win32_window.cpp`, `FlutterWindow`?**
  _High betweenness centrality (0.024) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1213 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `modsProvider` to `directories.dart`, `directories_state.dart`, `settings_dialog.dart`?**
  _High betweenness centrality (0.020) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `modsProvider`?**
  _High betweenness centrality (0.019) - this node is a cross-community bridge._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.04521276595744681 - nodes in this community are weakly interconnected._
