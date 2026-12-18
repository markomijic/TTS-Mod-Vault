# Graph Report - TTS-Mod-Vault  (2026-12-18)

## Corpus Check
- 197 files · ~72,601 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2114 nodes · 3734 edges · 135 communities (115 shown, 20 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- storage.dart
- app_localizations.dart
- library_loader.dart
- bulk_url_check_results_dialog.dart
- settings_dialog.dart
- download.dart
- dart:ui
- mod.dart
- sidebar.dart
- package:hooks_riverpod/hooks_riverpod.dart
- settings_state.dart
- backup_state.dart
- actionInProgressProvider
- directoriesProvider
- package:material_ui/material_ui.dart
- my_application.cc
- bulk_actions.dart
- backup_writer.dart
- sort_and_filter.dart
- settingsProvider
- select_directories_widget_test.dart
- graphify.py
- package:flutter_hooks/flutter_hooks.dart
- library.dart
- selected_mod_view.dart
- delete_assets_test.dart
- library_providers.dart
- library_identity_test.dart
- directories_state.dart
- pdf_thumbnail_renderer.dart
- package:path/path.dart
- help_dialog.dart
- modsProvider
- zip_central_directory_reader.dart
- workshop_install.dart
- AppDelegate
- StatelessWidget
- selected_mod_actions_menu.dart
- workshop_test.dart
- package:tts_mod_vault/src/backups/backup_providers.dart
- existing_backups.dart
- app_providers.dart
- delete_assets_state.dart
- url_check_results_dialog.dart
- sort_and_filter_state.dart
- dart:io
- HookConsumerWidget
- backup_thumbnail_test.dart
- package:hooks_riverpod/legacy.dart
- download_validation_dialog.dart
- debug_console.dart
- delete_assets.dart
- backup_providers.dart
- directories.dart
- pdf_thumbnail.dart
- workshop_file.dart
- bulk_actions_state.dart
- utils.cpp
- replace_url_dialog.dart
- asset_index.dart
- backup_lookup.dart
- download_by_id_result.dart
- Win32Window
- win32_window.cpp
- backup_cache.dart
- package:tts_mod_vault/src/storage/storage_providers.dart
- mod_update_result.dart
- backup_sort_and_filter.dart
- log_entry.dart
- release_check.dart
- cleanup.dart
- backup_sort_and_filter_state.dart
- bulk_actions_menu.dart
- restore_test.dart
- ConsumerWidget
- return
- custom_tooltip.dart
- desktop_picker_test.dart
- .MessageHandler
- url_replacement_preset.dart
- StateNotifier
- asset_name.dart
- asset_deletion.dart
- images_viewer_grid_card.dart
- backups_page.dart
- existing_backups_state.dart
- desktop_picker.dart
- WindowClassRegistrar
- download_validation_result.dart
- FlutterWindow
- storageProvider
- log_notifier.dart
- editable_list.dart
- confirmation.dart
- backup_catalog_test.dart
- .MessageHandler
- List
- library_state.dart
- files.dart
- dart:typed_data
- startup_update.dart
- main.dart
- app.dart
- asset_index_state.dart
- asset_lists.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- cleanup_state.dart
- package:tts_mod_vault/src/downloads/download_providers.dart
- log_panel.dart
- rename_old_backups_dialog.dart
- log_providers.dart
- error_message.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- package:tts_mod_vault/src/assets/asset.dart
- mods_list.dart
- message_progress_indicator.dart
- Fake
- links.dart
- String?
- Size
- DeleteAssetsNotifier
- backup_status.dart
- url_help.dart
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh
- SendPort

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
- `_Storage` --implements--> `Storage`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/storage/storage.dart
- `_Storage` --inherits--> `Storage`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/storage/storage.dart
- `_Storage` --inherits--> `Storage`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/storage/storage.dart

## Import Cycles
- None detected.

## Communities (135 total, 20 thin omitted)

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

### Community 4 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 5 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.05
Nodes (30): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains, navigator, presentDownloads, presentUpdates (+22 more)

### Community 6 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 7 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 8 - "dart:ui"
Cohesion: 0.09
Nodes (18): BackupLocationChoice, mod, backup, BackupsGridCard, build, backup, _BackupCover, BackupsListItem (+10 more)

### Community 9 - "mod.dart"
Cohesion: 0.06
Nodes (31): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, cacheUpdate, createdAtTimestamp (+23 more)

### Community 10 - "sidebar.dart"
Cohesion: 0.08
Nodes (17): icon, isDisabled, isExpanded, label, onPressed, width, JsonConflictChoice, showBackupContextMenu (+9 more)

### Community 11 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.11
Nodes (4): asset, type, selectedMod, save

### Community 12 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 13 - "backup_state.dart"
Cohesion: 0.07
Nodes (28): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+20 more)

### Community 14 - "actionInProgressProvider"
Cohesion: 0.13
Nodes (28): actionInProgressProvider, backupSortAndFilterProvider, BackupFilterButton, build, BackupSortButton, build, build, _BulkActionsDropDownButton (+20 more)

### Community 15 - "directoriesProvider"
Cohesion: 0.10
Nodes (26): existingAssetListsProvider, BackupNotifier, createBackup, existingBackupsProvider, ImportBackupNotifier, build, ImportJsonDialog, build (+18 more)

### Community 16 - "package:material_ui/material_ui.dart"
Cohesion: 0.08
Nodes (15): CHANGE, getChangelog, showChangelogDialog, darkTheme, buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog (+7 more)

### Community 17 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 18 - "bulk_actions.dart"
Cohesion: 0.11
Nodes (25): backupProvider, useBackupSnackbar, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+17 more)

### Community 19 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 20 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 21 - "settingsProvider"
Cohesion: 0.13
Nodes (24): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, StartupUpdatePrompt, updateChecksProvider (+16 more)

### Community 22 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (17): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+9 more)

### Community 23 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 24 - "package:flutter_hooks/flutter_hooks.dart"
Cohesion: 0.13
Nodes (10): initialModsDirExists, initialSavesDirExists, cleanUpNotifier, cleanUpState, message, PostBackupDeletionEnum, initialBehavior, title (+2 more)

### Community 25 - "library.dart"
Cohesion: 0.09
Nodes (20): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetsByType, getCompleteMod, getModBackupStatus, _getModWithBackup (+12 more)

### Community 26 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+7 more)

### Community 27 - "delete_assets_test.dart"
Cohesion: 0.10
Nodes (20): Storage, build, bundle, container, deleteUnshared, duplicate, getAllModUrls, getModUrlsBulk (+12 more)

### Community 28 - "library_providers.dart"
Cohesion: 0.10
Nodes (17): allMods, data, filteredMods, list, map, modsByPath, modsState, modType (+9 more)

### Community 29 - "library_identity_test.dart"
Cohesion: 0.11
Nodes (13): _Directory, byPath, container, failWrites, fixture, main, restart, root (+5 more)

### Community 30 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 31 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.11
Nodes (11): _acquire, _active, completer, doc, _maxConcurrent, _release, _renderDpi, renderPdfFirstPage (+3 more)

### Community 32 - "package:path/path.dart"
Cohesion: 0.12
Nodes (11): ref, resetMessage, _resolveSources, _runWriter, main, root, send, source (+3 more)

### Community 33 - "help_dialog.dart"
Cohesion: 0.13
Nodes (10): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, latestVersion (+2 more)

### Community 34 - "modsProvider"
Cohesion: 0.18
Nodes (18): build, SelectDirectoriesWidget, build, SplashPage, deleteAssetsProvider, backupCacheProvider, ExistingBackupsStateNotifier, loadExistingBackups (+10 more)

### Community 35 - "zip_central_directory_reader.dart"
Cohesion: 0.11
Nodes (18): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+10 more)

### Community 36 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 37 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 38 - "StatelessWidget"
Cohesion: 0.11
Nodes (15): _GradientDivider, _SidebarItem, build, HelpTooltip, _ResultHeading, _MissingFilesButton, _OpenImagesViewerButton, build (+7 more)

### Community 39 - "selected_mod_actions_menu.dart"
Cohesion: 0.11
Nodes (14): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+6 more)

### Community 40 - "workshop_test.dart"
Cohesion: 0.11
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 42 - "existing_backups.dart"
Cohesion: 0.12
Nodes (14): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+6 more)

### Community 43 - "app_providers.dart"
Cohesion: 0.12
Nodes (9): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+1 more)

### Community 44 - "delete_assets_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, currentFile, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo (+8 more)

### Community 45 - "url_check_results_dialog.dart"
Cohesion: 0.12
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, showUrlCheckResults (+5 more)

### Community 46 - "sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+8 more)

### Community 47 - "dart:io"
Cohesion: 0.15
Nodes (8): build, path, header, main, main, read, root, main

### Community 48 - "HookConsumerWidget"
Cohesion: 0.16
Nodes (15): selectedUrlProvider, AssetsUrl, build, build, ImagesViewerGridCard, BackupProgressBar, build, BulkDeleteDialog (+7 more)

### Community 49 - "backup_thumbnail_test.dart"
Cohesion: 0.13
Nodes (10): backups, build, bytes, decodedSize, image, main, picture, recorder (+2 more)

### Community 50 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.13
Nodes (8): importBackupFromPath, importJson, _indexImport, ref, initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 51 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+7 more)

### Community 52 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 53 - "delete_assets.dart"
Cohesion: 0.13
Nodes (12): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAsset, getModsSharingAssetStatic (+4 more)

### Community 54 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 55 - "directories.dart"
Cohesion: 0.13
Nodes (14): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+6 more)

### Community 56 - "pdf_thumbnail.dart"
Cohesion: 0.14
Nodes (10): asset, build, fileName, icon, iconColor, label, PdfThumbnail, _PlaceholderTile (+2 more)

### Community 57 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 58 - "bulk_actions_state.dart"
Cohesion: 0.14
Nodes (12): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+4 more)

### Community 59 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 60 - "replace_url_dialog.dart"
Cohesion: 0.15
Nodes (12): Asset, type, fileExists, filePath, AssetTypeEnum, url, asset, assetType (+4 more)

### Community 61 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 62 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 63 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 64 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 65 - "win32_window.cpp"
Cohesion: 0.19
Nodes (4): Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 66 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 67 - "package:tts_mod_vault/src/storage/storage_providers.dart"
Cohesion: 0.17
Nodes (7): container, entry, file, main, container, main, root

### Community 68 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 69 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 70 - "log_entry.dart"
Cohesion: 0.17
Nodes (9): level, LogEntry, LogLevel, message, timestamp, build, _copyToClipboard, entry (+1 more)

### Community 71 - "release_check.dart"
Cohesion: 0.17
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 72 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 73 - "backup_sort_and_filter_state.dart"
Cohesion: 0.17
Nodes (10): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel, initial (+2 more)

### Community 75 - "restore_test.dart"
Cohesion: 0.17
Nodes (11): archive, container, image, importer, main, mods, newer, older (+3 more)

### Community 76 - "ConsumerWidget"
Cohesion: 0.18
Nodes (8): HelpMenu, BackupsPage, BackupsList, _AudioAssetsButton, build, mods, ModsGrid, ModsColumn

### Community 77 - "return"
Cohesion: 0.20
Nodes (4): dio, dioProvider, dio, main

### Community 78 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 79 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 81 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 82 - "StateNotifier"
Cohesion: 0.18
Nodes (10): ExistingAssetsNotifier, ExistingAssetsListsState, CleanupNotifier, BackupSortAndFilterNotifier, BackupSortAndFilterState, BulkActionsNotifier, SortAndFilterNotifier, SortAndFilterState (+2 more)

### Community 83 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 84 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 86 - "backups_page.dart"
Cohesion: 0.20
Nodes (5): filteredBackupsProvider, _BackupsTitle, build, BackupsView, build

### Community 87 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 88 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 89 - "WindowClassRegistrar"
Cohesion: 0.18
Nodes (4): Win32Window::Destroy(), WindowClassRegistrar, class_registered_, instance_

### Community 90 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 91 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 92 - "storageProvider"
Cohesion: 0.20
Nodes (10): updateUrlPrefixesAllMods, checkAllModAndSaveDomains, deleteMod, getUrlsByMod, _indexEntry, setAudioVisibility, updateSelectedMod, updateUrlPrefixes (+2 more)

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

### Community 98 - "List"
Cohesion: 0.22
Nodes (5): label, subtypes, backups, BackupsGrid, build

### Community 99 - "library_state.dart"
Cohesion: 0.22
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 100 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 102 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 103 - "startup_update.dart"
Cohesion: 0.25
Nodes (6): _checkingManually, child, clear, manual, start, _startup

### Community 104 - "main.dart"
Cohesion: 0.25
Nodes (6): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize

### Community 106 - "asset_index_state.dart"
Cohesion: 0.25
Nodes (6): assetBundles, audio, copyWith, images, models, pdf

### Community 107 - "asset_lists.dart"
Cohesion: 0.25
Nodes (7): assetBundles, AssetLists, audio, copyWith, images, models, pdf

### Community 108 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 109 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 110 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 112 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 113 - "package:tts_mod_vault/src/downloads/download_providers.dart"
Cohesion: 0.29
Nodes (4): build, DownloadProgressBar, build, UrlCheckProgressBar

### Community 114 - "log_panel.dart"
Cohesion: 0.33
Nodes (4): filteredLogProvider, build, height, LogPanel

### Community 115 - "rename_old_backups_dialog.dart"
Cohesion: 0.33
Nodes (5): fixed, fixFilename, index, original, RenameData

### Community 116 - "log_providers.dart"
Cohesion: 0.33
Nodes (3): logs, lowerQuery, where

### Community 117 - "error_message.dart"
Cohesion: 0.33
Nodes (4): build, e, ErrorMessage, onRetry

### Community 120 - "mods_list.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsList

### Community 122 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 123 - "Fake"
Cohesion: 0.50
Nodes (3): BackupCache, _Cache, _Storage

### Community 124 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 127 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1236 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1231 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1410 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **20 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DirectoriesNotifier` connect `StateNotifier` to `modsProvider`, `settings_dialog.dart`, `directories.dart`, `storageProvider`, `directories_state.dart`?**
  _High betweenness centrality (0.039) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1236 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `Win32Window` connect `Win32Window` to `win32_window.cpp`, `.MessageHandler`, `flutter_window.h`, `WindowClassRegistrar`, `FlutterWindow`, `Size`?**
  _High betweenness centrality (0.038) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `StateNotifier`?**
  _High betweenness centrality (0.038) - this node is a cross-community bridge._
- **Should `storage.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.046511627906976744 - nodes in this community are weakly interconnected._
