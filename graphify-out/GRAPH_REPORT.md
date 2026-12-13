# Graph Report - TTS-Mod-Vault  (2026-12-13)

## Corpus Check
- 187 files · ~68,526 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2028 nodes · 3556 edges · 125 communities (106 shown, 19 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- storage.dart
- zip_central_directory_reader.dart
- backup_state.dart
- workshop_install.dart
- library_loader.dart
- bulk_actions_state.dart
- backup_writer.dart
- settingsProvider
- settings_dialog.dart
- download.dart
- mod.dart
- HookConsumerWidget
- package:tts_mod_vault/src/library/library_providers.dart
- package:tts_mod_vault/src/library/mod.dart
- settings_state.dart
- actionInProgressProvider
- package:hooks_riverpod/hooks_riverpod.dart
- bulk_actions.dart
- package:material_ui/material_ui.dart
- dart:ui
- help_dialog.dart
- selected_mod_view.dart
- mods_grid_card.dart
- my_application.cc
- mods_page.dart
- sort_and_filter.dart
- library_providers.dart
- library.dart
- graphify.py
- delete_assets_test.dart
- storageProvider
- package:tts_mod_vault/src/settings/settings_providers.dart
- directories_state.dart
- AppDelegate
- delete_assets_state.dart
- existing_backups.dart
- app_providers.dart
- modsProvider
- sort_and_filter_state.dart
- debug_console.dart
- package:hooks_riverpod/legacy.dart
- download_validation_dialog.dart
- directories.dart
- ConsumerWidget
- backup_providers.dart
- Win32Window
- backup_cache.dart
- pdf_thumbnail.dart
- pdf_thumbnail_renderer.dart
- utils.cpp
- StatelessWidget
- asset_index.dart
- delete_assets.dart
- backup_lookup.dart
- download_by_id_result.dart
- app_localizations.dart
- library_identity_test.dart
- mod_update_result.dart
- selected_mod_actions_menu.dart
- main.dart
- cleanup.dart
- asset_deletion.dart
- backup_sort_and_filter.dart
- backup_sort_and_filter_state.dart
- return
- workshop_test.dart
- restore_test.dart
- dart:io
- settings_test.dart
- custom_tooltip.dart
- .MessageHandler
- url_replacement_preset.dart
- sidebar.dart
- asset_name.dart
- existing_backups_state.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- backup_catalog_test.dart
- FlutterWindow
- win32_window.cpp
- desktop_picker_test.dart
- existing_backup.dart
- editable_list.dart
- confirmation.dart
- .MessageHandler
- backup.dart
- asset_index_state.dart
- List
- library_state.dart
- package:tts_mod_vault/src/storage/storage_providers.dart
- asset_lists.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- WindowClassRegistrar
- app_localizations_en.dart
- app.dart
- cleanup_state.dart
- zip_asset_counter.dart
- log_entry.dart
- mod_url_check_result.dart
- log_line_item.dart
- pdf_thumbnail_test.dart
- package:flutter_test/flutter_test.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- mods_grid.dart
- AppLocalizations
- message_progress_indicator.dart
- links.dart
- section_header.dart
- FlutterWindow::OnCreate
- Point
- Size
- theme.dart
- backup_status.dart
- url_help.dart
- clickable_popup_menu_item.dart
- snack_bar.dart
- _StoredStream
- _BufferedOutput
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 57 edges
2. `settingsProvider` - 42 edges
3. `actionInProgressProvider` - 37 edges
4. `directoriesProvider` - 36 edges
5. `selectedModTypeProvider` - 30 edges
6. `Win32Window` - 27 edges
7. `storageProvider` - 24 edges
8. `downloadProvider` - 18 edges
9. `Mod` - 15 edges
10. `ModsStateNotifier` - 14 edges

## Surprising Connections (you probably didn't know these)
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/library/library.dart
- `_buildHeader` --references--> `actionInProgressProvider`  [EXTRACTED]
  lib/src/library/ui/details/selected_mod_view.dart → lib/src/app/app_providers.dart
- `loadExistingAssetsLists` --references--> `directoriesProvider`  [EXTRACTED]
  lib/src/assets/asset_index.dart → lib/src/settings/settings_providers.dart
- `setExistingAssetsListByType` --references--> `directoriesProvider`  [EXTRACTED]
  lib/src/assets/asset_index.dart → lib/src/settings/settings_providers.dart
- `CleanupNotifier` --references--> `CleanUpState`  [EXTRACTED]
  lib/src/assets/cleanup/cleanup.dart → lib/src/assets/cleanup/cleanup_state.dart

## Import Cycles
- None detected.

## Communities (125 total, 19 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, allProcessedMods, allStorageUpdates, assetKeys, assets, _assetUrlRegex, batches, buildAssetListsFromUrls (+89 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.05
Nodes (43): archive, asset, assets, backupAssetCount, backupDateTimeStamp, bytes, checked, directory (+35 more)

### Community 2 - "storage.dart"
Cohesion: 0.05
Nodes (42): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+34 more)

### Community 3 - "zip_central_directory_reader.dart"
Cohesion: 0.05
Nodes (33): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+25 more)

### Community 4 - "backup_state.dart"
Cohesion: 0.05
Nodes (36): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+28 more)

### Community 5 - "workshop_install.dart"
Cohesion: 0.05
Nodes (31): checkForUpdatesOnGitHub, _checkIfLatestVersionIsNewer, currentParts, false, getGitHubReleaseUrl, latestParts, create, _discard (+23 more)

### Community 6 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 7 - "bulk_actions_state.dart"
Cohesion: 0.05
Nodes (27): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+19 more)

### Community 8 - "backup_writer.dart"
Cohesion: 0.05
Nodes (36): _batchBytes, _batchFiles, buffer, bytes, checkSource, checksums, clamp, cpuLimit (+28 more)

### Community 9 - "settingsProvider"
Cohesion: 0.10
Nodes (36): build, SelectDirectoriesWidget, build, SplashPage, existingAssetListsProvider, BackupNotifier, createBackup, backupCacheProvider (+28 more)

### Community 10 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (31): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+23 more)

### Community 11 - "download.dart"
Cohesion: 0.06
Nodes (29): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+21 more)

### Community 12 - "mod.dart"
Cohesion: 0.06
Nodes (30): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, cacheUpdate, createdAtTimestamp (+22 more)

### Community 13 - "HookConsumerWidget"
Cohesion: 0.08
Nodes (29): selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage (+21 more)

### Community 14 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.12
Nodes (10): asset, showBackupContextMenu, save, estimatedParentMenuWidth, estimatedSubmenuWidth, horizontalOffset, screenSize, _showBackupSubmenu (+2 more)

### Community 15 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.07
Nodes (26): buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog, summaryParts, build, cached, index (+18 more)

### Community 16 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 17 - "actionInProgressProvider"
Cohesion: 0.14
Nodes (26): actionInProgressProvider, backupSortAndFilterProvider, BackupFilterButton, build, BackupSortButton, build, bulkActionsProvider, build (+18 more)

### Community 18 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.11
Nodes (10): asset, type, cleanUpNotifier, cleanUpState, fixed, fixFilename, index, original (+2 more)

### Community 19 - "bulk_actions.dart"
Cohesion: 0.10
Nodes (28): backupProvider, BackupProgressBar, useBackupSnackbar, backupAllMods, BulkActionsNotifier, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll (+20 more)

### Community 20 - "package:material_ui/material_ui.dart"
Cohesion: 0.11
Nodes (4): bulkActionLimited, selectedMod, openUrl, main

### Community 21 - "dart:ui"
Cohesion: 0.09
Nodes (14): CHANGE, getChangelog, showChangelogDialog, result, showBackupConfirmDialog, BackupLocationChoice, mod, PostBackupDeletionEnum (+6 more)

### Community 22 - "help_dialog.dart"
Cohesion: 0.09
Nodes (15): build, _HelpListTile, icon, onTap, packageInfo, showHelpDialog, title, build (+7 more)

### Community 23 - "selected_mod_view.dart"
Cohesion: 0.08
Nodes (20): Asset, type, fileExists, filePath, AssetTypeEnum, url, asset, _AssetItem (+12 more)

### Community 24 - "mods_grid_card.dart"
Cohesion: 0.10
Nodes (13): ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backup, build, backup, build (+5 more)

### Community 25 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 26 - "mods_page.dart"
Cohesion: 0.09
Nodes (8): filteredBackupsProvider, BackupsPage, _BackupsTitle, build, BackupsView, build, build, ModsPage

### Community 27 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 28 - "library_providers.dart"
Cohesion: 0.08
Nodes (20): allMods, data, filteredMods, filteredModsProvider, list, map, modsByPath, modsState (+12 more)

### Community 29 - "library.dart"
Cohesion: 0.08
Nodes (20): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetsByType, getCompleteMod, getModBackupStatus, _getModWithBackup (+12 more)

### Community 30 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 31 - "delete_assets_test.dart"
Cohesion: 0.10
Nodes (20): Storage, build, bundle, container, deleteUnshared, duplicate, getAllModUrls, getModUrlsBulk (+12 more)

### Community 32 - "storageProvider"
Cohesion: 0.10
Nodes (19): ExistingAssetsNotifier, CleanupNotifier, DeleteAssetsNotifier, getModsSharingAsset, BackupSortAndFilterNotifier, BackupSortAndFilterState, updateUrlPrefixesAllMods, checkAllModAndSaveDomains (+11 more)

### Community 33 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.12
Nodes (6): initialModsDirExists, initialSavesDirExists, importBackupFromPath, importJson, _indexImport, ref

### Community 34 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 35 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 36 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 37 - "existing_backups.dart"
Cohesion: 0.12
Nodes (14): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+6 more)

### Community 38 - "app_providers.dart"
Cohesion: 0.12
Nodes (9): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+1 more)

### Community 39 - "modsProvider"
Cohesion: 0.18
Nodes (16): deleteAssetsProvider, modsProvider, multiModsProvider, resetSelectedMod, setSelectedMod, build, SelectedModActionButtons, build (+8 more)

### Community 40 - "sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+8 more)

### Community 41 - "debug_console.dart"
Cohesion: 0.13
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 42 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.14
Nodes (4): initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 43 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DownloadValidationResultsDialog, _GroupedResult, icon (+7 more)

### Community 44 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 45 - "ConsumerWidget"
Cohesion: 0.17
Nodes (14): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, Vault, cleanupProvider (+6 more)

### Community 46 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 47 - "Win32Window"
Cohesion: 0.14
Nodes (7): Win32Window::Destroy(), Win32Window::GetClientArea(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 48 - "backup_cache.dart"
Cohesion: 0.14
Nodes (11): BackupCache, _box, _boxName, cacheKey, clear, getAll, initialize, _initialized (+3 more)

### Community 49 - "pdf_thumbnail.dart"
Cohesion: 0.14
Nodes (10): asset, build, fileName, icon, iconColor, label, PdfThumbnail, _PlaceholderTile (+2 more)

### Community 50 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.14
Nodes (9): _acquire, _active, completer, doc, _maxConcurrent, _release, _renderDpi, renderPdfFirstPage (+1 more)

### Community 51 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 52 - "StatelessWidget"
Cohesion: 0.14
Nodes (12): _GradientDivider, _SidebarItem, build, HelpTooltip, _DomainReachabilityResultsDialog, _MissingFilesButton, _OpenImagesViewerButton, SettingsFeaturesColumn (+4 more)

### Community 53 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 54 - "delete_assets.dart"
Cohesion: 0.14
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _ownershipWarning (+3 more)

### Community 55 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 56 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 57 - "app_localizations.dart"
Cohesion: 0.15
Nodes (9): appTitle, delegate, isSupported, load, localeName, localizationsDelegates, lookupAppLocalizations, shouldReload (+1 more)

### Community 58 - "library_identity_test.dart"
Cohesion: 0.15
Nodes (9): byPath, container, failWrites, fixture, main, restart, root, saveModCache (+1 more)

### Community 59 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 60 - "selected_mod_actions_menu.dart"
Cohesion: 0.15
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 61 - "main.dart"
Cohesion: 0.17
Nodes (9): _configurePdfiumModulePath, _configureWindow, initFlutter, macOsDir, main, pdfium, pdfrxInitialize, true (+1 more)

### Community 62 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 63 - "asset_deletion.dart"
Cohesion: 0.17
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 64 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 65 - "backup_sort_and_filter_state.dart"
Cohesion: 0.17
Nodes (10): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel, initial (+2 more)

### Community 66 - "return"
Cohesion: 0.17
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 67 - "workshop_test.dart"
Cohesion: 0.17
Nodes (8): container, main, mod, original, requests, root, steam, workshop

### Community 68 - "restore_test.dart"
Cohesion: 0.17
Nodes (11): archive, container, image, importer, main, mods, newer, older (+3 more)

### Community 69 - "dart:io"
Cohesion: 0.18
Nodes (7): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, build, path

### Community 71 - "settings_test.dart"
Cohesion: 0.20
Nodes (6): container, main, root, main, openStorage, root

### Community 72 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 74 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 75 - "sidebar.dart"
Cohesion: 0.18
Nodes (6): icon, isDisabled, isExpanded, label, onPressed, width

### Community 76 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 77 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 78 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.18
Nodes (6): backups, BackupsGrid, build, backups, BackupsList, build

### Community 79 - "backup_catalog_test.dart"
Cohesion: 0.18
Nodes (8): add, addMod, backups, catalog, container, main, paths, root

### Community 80 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 81 - "win32_window.cpp"
Cohesion: 0.27
Nodes (3): EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 82 - "desktop_picker_test.dart"
Cohesion: 0.20
Nodes (6): _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 83 - "existing_backup.dart"
Cohesion: 0.20
Nodes (9): copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath, parentFolderName (+1 more)

### Community 84 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 85 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 87 - "backup.dart"
Cohesion: 0.22
Nodes (4): ref, resetMessage, _resolveSources, _runWriter

### Community 88 - "asset_index_state.dart"
Cohesion: 0.22
Nodes (7): assetBundles, audio, copyWith, ExistingAssetsListsState, images, models, pdf

### Community 89 - "List"
Cohesion: 0.22
Nodes (5): label, subtypes, build, mods, ModsList

### Community 90 - "library_state.dart"
Cohesion: 0.22
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 91 - "package:tts_mod_vault/src/storage/storage_providers.dart"
Cohesion: 0.25
Nodes (4): container, entry, file, main

### Community 92 - "asset_lists.dart"
Cohesion: 0.25
Nodes (7): assetBundles, AssetLists, audio, copyWith, images, models, pdf

### Community 93 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 94 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 95 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 96 - "WindowClassRegistrar"
Cohesion: 0.25
Nodes (3): WindowClassRegistrar, class_registered_, instance_

### Community 99 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 100 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 101 - "log_entry.dart"
Cohesion: 0.33
Nodes (4): level, LogLevel, message, timestamp

### Community 102 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 103 - "log_line_item.dart"
Cohesion: 0.33
Nodes (5): LogEntry, build, _copyToClipboard, entry, LogLineItem

### Community 107 - "mods_grid.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsGrid

### Community 108 - "AppLocalizations"
Cohesion: 0.40
Nodes (4): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of

### Community 109 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 110 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 111 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 113 - "Point"
Cohesion: 0.50
Nodes (3): Point, x, y

### Community 114 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1183 isolated node(s):** `window`, `true`, `macOsDir`, `pdfium`, `main` (+1178 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1357 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **19 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `String?`, `FlutterWindow`, `FlutterWindow::OnCreate`, `win32_window.cpp`, `Point`, `Size`, `.MessageHandler`?**
  _High betweenness centrality (0.022) - this node is a cross-community bridge._
- **What connects `window`, `true`, `macOsDir` to the rest of the system?**
  _1183 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `storageProvider` to `directories_state.dart`, `settings_dialog.dart`, `directories.dart`, `modsProvider`?**
  _High betweenness centrality (0.021) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.045454545454545456 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `storageProvider`?**
  _High betweenness centrality (0.019) - this node is a cross-community bridge._
- **Should `storage.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.046511627906976744 - nodes in this community are weakly interconnected._
