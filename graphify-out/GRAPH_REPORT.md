# Graph Report - TTS-Mod-Vault  (2026-12-18)

## Corpus Check
- 197 files · ~73,009 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2123 nodes · 3757 edges · 129 communities (114 shown, 15 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- zip_central_directory_reader.dart
- app_localizations.dart
- storage.dart
- backup_state.dart
- bulk_url_check_results_dialog.dart
- library_loader.dart
- settings_dialog.dart
- download.dart
- backups_list_item.dart
- mod.dart
- settingsProvider
- bulk_actions.dart
- package:path/path.dart
- sidebar.dart
- settings_state.dart
- package:hooks_riverpod/hooks_riverpod.dart
- my_application.cc
- library.dart
- backup_writer.dart
- help_dialog.dart
- actionInProgressProvider
- sort_and_filter.dart
- select_directories_widget_test.dart
- package:tts_mod_vault/src/library/library_providers.dart
- delete_assets_test.dart
- graphify.py
- library_providers.dart
- HookConsumerWidget
- library_identity_test.dart
- selected_mod_view.dart
- directories_state.dart
- pdf_thumbnail.dart
- workshop_install.dart
- AppDelegate
- dart:io
- delete_assets_state.dart
- sort_and_filter_state.dart
- workshop_test.dart
- download_validation_dialog.dart
- modsProvider
- package:tts_mod_vault/src/library/mod.dart
- directories.dart
- package:material_ui/material_ui.dart
- debug_console.dart
- StatelessWidget
- backup_providers.dart
- existing_backups.dart
- workshop_file.dart
- bulk_actions_state.dart
- utils.cpp
- asset_index.dart
- List
- delete_assets.dart
- images_viewer_grid_card.dart
- backup_lookup.dart
- bulkActionsProvider
- url_check_results_dialog.dart
- download_by_id_result.dart
- Win32Window
- win32_window.cpp
- backup_cache.dart
- package:tts_mod_vault/src/storage/storage_providers.dart
- backup_sort_and_filter_state.dart
- mod_update_result.dart
- selected_mod_actions_menu.dart
- Sidebar
- release_check.dart
- cleanup.dart
- asset_deletion.dart
- storageProvider
- pdf_thumbnail_test.dart
- restore_test.dart
- return
- custom_tooltip.dart
- desktop_picker_test.dart
- .MessageHandler
- url_replacement_preset.dart
- asset_name.dart
- existing_backup.dart
- existing_backups_state.dart
- import_backup.dart
- settings.dart
- desktop_picker.dart
- package:flutter_test/flutter_test.dart
- WindowClassRegistrar
- FlutterWindow
- app_providers.dart
- replace_url_dialog.dart
- editable_list.dart
- confirmation.dart
- backup_catalog_test.dart
- .MessageHandler
- ConsumerWidget
- backup_writer_test.dart
- pdf_thumbnail_renderer.dart
- main.dart
- String?
- asset_index_state.dart
- library_state.dart
- files.dart
- dart:typed_data
- app.dart
- startup_update.dart
- asset_lists.dart
- backup_filename.dart
- backups_view.dart
- import_backup_state.dart
- download_state.dart
- cleanup_state.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- Fake
- package:tts_mod_vault/src/assets/asset_type.dart
- use_cleanup_snackbar.dart
- mods_list.dart
- message_progress_indicator.dart
- links.dart
- section_header.dart
- Size
- backup_status.dart
- url_help.dart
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

## Communities (129 total, 15 thin omitted)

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

### Community 5 - "backup_state.dart"
Cohesion: 0.05
Nodes (37): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+29 more)

### Community 6 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.05
Nodes (30): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains, navigator, presentDownloads, presentUpdates (+22 more)

### Community 7 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 8 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (31): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+23 more)

### Community 9 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 10 - "backups_list_item.dart"
Cohesion: 0.07
Nodes (21): JsonConflictChoice, result, showJsonConflictDialog, backup, build, backup, _BackupCover, BackupsListItem (+13 more)

### Community 11 - "mod.dart"
Cohesion: 0.06
Nodes (31): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, cacheUpdate, createdAtTimestamp (+23 more)

### Community 12 - "settingsProvider"
Cohesion: 0.12
Nodes (30): build, SplashPage, ExistingAssetsNotifier, existingAssetListsProvider, CleanupNotifier, BackupNotifier, createBackup, backupCacheProvider (+22 more)

### Community 13 - "bulk_actions.dart"
Cohesion: 0.11
Nodes (31): backupProvider, useBackupSnackbar, backupAllMods, BulkActionsNotifier, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll (+23 more)

### Community 14 - "package:path/path.dart"
Cohesion: 0.10
Nodes (14): ref, resetMessage, _resolveSources, _runWriter, result, showBackupConfirmDialog, BackupLocationChoice, mod (+6 more)

### Community 15 - "sidebar.dart"
Cohesion: 0.09
Nodes (15): icon, isDisabled, isExpanded, label, onPressed, width, showBackupContextMenu, message (+7 more)

### Community 16 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 18 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 19 - "library.dart"
Cohesion: 0.08
Nodes (24): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetListsFromUrls, _getAssetMapByType, _getAssetsByType, getCompleteMod (+16 more)

### Community 20 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 21 - "help_dialog.dart"
Cohesion: 0.10
Nodes (15): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, HelpMenu (+7 more)

### Community 22 - "actionInProgressProvider"
Cohesion: 0.13
Nodes (25): actionInProgressProvider, backupSortAndFilterProvider, _publish, BackupFilterButton, build, BackupSortButton, build, BulkActionsMenu (+17 more)

### Community 23 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 24 - "select_directories_widget_test.dart"
Cohesion: 0.08
Nodes (18): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+10 more)

### Community 25 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.14
Nodes (8): initialModsDirExists, initialSavesDirExists, fixed, fixFilename, index, original, RenameData, showUpdateUrlsDialog

### Community 26 - "delete_assets_test.dart"
Cohesion: 0.09
Nodes (22): Storage, _Storage, build, bundle, container, deleteUnshared, duplicate, getAllModUrls (+14 more)

### Community 27 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 28 - "library_providers.dart"
Cohesion: 0.09
Nodes (18): allMods, data, filteredMods, list, map, modsByPath, modsState, modType (+10 more)

### Community 29 - "HookConsumerWidget"
Cohesion: 0.12
Nodes (20): selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage (+12 more)

### Community 30 - "library_identity_test.dart"
Cohesion: 0.11
Nodes (13): _Directory, byPath, container, failWrites, fixture, main, restart, root (+5 more)

### Community 31 - "selected_mod_view.dart"
Cohesion: 0.11
Nodes (14): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+6 more)

### Community 32 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 33 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 34 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 35 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 36 - "dart:io"
Cohesion: 0.12
Nodes (11): build, path, bytes, decodedSize, image, main, picture, recorder (+3 more)

### Community 37 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 38 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 39 - "workshop_test.dart"
Cohesion: 0.11
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 40 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _GroupedResult, icon (+7 more)

### Community 41 - "modsProvider"
Cohesion: 0.18
Nodes (16): build, SelectDirectoriesWidget, deleteAssetsProvider, validateModAfterDownload, loadingMessageProvider, modsProvider, build, SelectedModActionButtons (+8 more)

### Community 42 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.16
Nodes (7): buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog, summaryParts, bulkActionLimited, main

### Community 43 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 44 - "package:material_ui/material_ui.dart"
Cohesion: 0.13
Nodes (7): CHANGE, getChangelog, showChangelogDialog, darkTheme, ClickablePopupMenuItem, showSnackBar, snackBar

### Community 45 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 46 - "StatelessWidget"
Cohesion: 0.13
Nodes (13): _GradientDivider, _SidebarItem, build, HelpTooltip, _PlaceholderTile, _DownloadValidationResultsDialog, _MissingFilesButton, _OpenImagesViewerButton (+5 more)

### Community 47 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 48 - "existing_backups.dart"
Cohesion: 0.13
Nodes (13): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+5 more)

### Community 49 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 50 - "bulk_actions_state.dart"
Cohesion: 0.14
Nodes (12): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+4 more)

### Community 51 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 52 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 53 - "List"
Cohesion: 0.14
Nodes (8): label, subtypes, backups, BackupsList, build, build, mods, ModsGrid

### Community 54 - "delete_assets.dart"
Cohesion: 0.14
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _ownershipWarning (+3 more)

### Community 56 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 58 - "bulkActionsProvider"
Cohesion: 0.18
Nodes (11): bulkActionsProvider, build, _BulkActionsDropDownButton, build, BulkActionsProgressBar, filteredModsProvider, selectedModsListProvider, build (+3 more)

### Community 59 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 60 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 61 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 62 - "win32_window.cpp"
Cohesion: 0.19
Nodes (4): Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 63 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 64 - "package:tts_mod_vault/src/storage/storage_providers.dart"
Cohesion: 0.17
Nodes (7): container, entry, file, main, container, main, root

### Community 65 - "backup_sort_and_filter_state.dart"
Cohesion: 0.15
Nodes (11): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel (+3 more)

### Community 66 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 67 - "selected_mod_actions_menu.dart"
Cohesion: 0.15
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 68 - "Sidebar"
Cohesion: 0.24
Nodes (12): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, StartupUpdatePrompt, updateChecksProvider (+4 more)

### Community 69 - "release_check.dart"
Cohesion: 0.17
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 70 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 71 - "asset_deletion.dart"
Cohesion: 0.17
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 72 - "storageProvider"
Cohesion: 0.17
Nodes (11): DeleteAssetsNotifier, getModsSharingAsset, updateUrlPrefixesAllMods, checkAllModAndSaveDomains, deleteMod, getUrlsByMod, _indexEntry, setAudioVisibility (+3 more)

### Community 73 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 74 - "restore_test.dart"
Cohesion: 0.17
Nodes (11): archive, container, image, importer, main, mods, newer, older (+3 more)

### Community 75 - "return"
Cohesion: 0.20
Nodes (4): dio, dioProvider, dio, main

### Community 76 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 77 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 79 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 80 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 81 - "existing_backup.dart"
Cohesion: 0.18
Nodes (10): copyWith, ExistingBackup, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath (+2 more)

### Community 82 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 83 - "import_backup.dart"
Cohesion: 0.18
Nodes (5): importBackupFromPath, importJson, _indexImport, ref, height

### Community 84 - "settings.dart"
Cohesion: 0.20
Nodes (4): initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 85 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 86 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.20
Nodes (6): header, main, main, read, root, main

### Community 87 - "WindowClassRegistrar"
Cohesion: 0.18
Nodes (4): Win32Window::Destroy(), WindowClassRegistrar, class_registered_, instance_

### Community 88 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 89 - "app_providers.dart"
Cohesion: 0.20
Nodes (9): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+1 more)

### Community 90 - "replace_url_dialog.dart"
Cohesion: 0.22
Nodes (8): Asset, AssetTypeEnum, asset, type, asset, assetType, mod, showReplaceUrlDialog

### Community 91 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 92 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 93 - "backup_catalog_test.dart"
Cohesion: 0.20
Nodes (8): add, addMod, backups, catalog, container, main, paths, root

### Community 95 - "ConsumerWidget"
Cohesion: 0.22
Nodes (6): BackupsPage, build, DownloadProgressBar, build, UrlCheckProgressBar, ModsColumn

### Community 96 - "backup_writer_test.dart"
Cohesion: 0.22
Nodes (6): main, root, send, source, target, write

### Community 97 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.22
Nodes (5): _maxHeight, _maxWidth, render, _render, _tail

### Community 98 - "main.dart"
Cohesion: 0.22
Nodes (6): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize

### Community 99 - "String?"
Cohesion: 0.22
Nodes (5): UpdateChecks, type, fileExists, filePath, url

### Community 100 - "asset_index_state.dart"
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

### Community 107 - "startup_update.dart"
Cohesion: 0.25
Nodes (6): _checkingManually, child, clear, manual, start, _startup

### Community 108 - "asset_lists.dart"
Cohesion: 0.25
Nodes (7): assetBundles, AssetLists, audio, copyWith, images, models, pdf

### Community 109 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 110 - "backups_view.dart"
Cohesion: 0.29
Nodes (5): filteredBackupsProvider, _BackupsTitle, build, BackupsView, build

### Community 111 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 112 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 113 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 114 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.33
Nodes (3): backups, BackupsGrid, build

### Community 115 - "Fake"
Cohesion: 0.40
Nodes (4): PdfThumbnailRenderer, BackupCache, _Cache, _RecordingRenderer

### Community 117 - "use_cleanup_snackbar.dart"
Cohesion: 0.40
Nodes (3): cleanUpNotifier, cleanUpState, useCleanupSnackbar

### Community 118 - "mods_list.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsList

### Community 119 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 120 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 121 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 122 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1243 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1238 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1413 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **15 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DirectoriesNotifier` connect `settingsProvider` to `directories_state.dart`, `storageProvider`, `modsProvider`, `settings_dialog.dart`, `directories.dart`?**
  _High betweenness centrality (0.039) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1243 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `Win32Window` connect `Win32Window` to `flutter_window.h`, `WindowClassRegistrar`, `FlutterWindow`, `.MessageHandler`, `Size`, `win32_window.cpp`?**
  _High betweenness centrality (0.032) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `settingsProvider`?**
  _High betweenness centrality (0.028) - this node is a cross-community bridge._
- **Should `zip_central_directory_reader.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0425531914893617 - nodes in this community are weakly interconnected._
