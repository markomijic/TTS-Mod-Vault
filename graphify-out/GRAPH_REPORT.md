# Graph Report - TTS-Mod-Vault  (2026-12-13)

## Corpus Check
- 188 files · ~68,671 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2019 nodes · 3559 edges · 132 communities (112 shown, 20 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- storage.dart
- workshop_install.dart
- library_loader.dart
- bulk_actions_state.dart
- library.dart
- settingsProvider
- download.dart
- bulk_actions.dart
- settings_dialog.dart
- modsProvider
- mod.dart
- backup_state.dart
- settings_state.dart
- HookConsumerWidget
- library_providers.dart
- my_application.cc
- package:tts_mod_vault/src/library/library_providers.dart
- package:hooks_riverpod/hooks_riverpod.dart
- dart:ui
- backup_writer.dart
- sort_and_filter.dart
- package:flutter_hooks/flutter_hooks.dart
- package:path/path.dart
- graphify.py
- restore_test.dart
- selected_mod_view.dart
- delete_assets_test.dart
- app_providers.dart
- directories_state.dart
- library_identity_test.dart
- help_dialog.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- zip_central_directory_reader.dart
- AppDelegate
- sidebar.dart
- package:material_ui/material_ui.dart
- delete_assets_state.dart
- sort_and_filter_state.dart
- existing_backups.dart
- debug_console.dart
- images_viewer_grid_card.dart
- directories.dart
- backup_providers.dart
- mod_context_menu.dart
- download_validation_dialog.dart
- Win32Window
- backup_cache.dart
- pdf_thumbnail.dart
- pdf_thumbnail_renderer.dart
- utils.cpp
- asset_index.dart
- delete_assets.dart
- backups_page.dart
- backup_lookup.dart
- url_check_results_dialog.dart
- download_by_id_result.dart
- mod_update_result.dart
- selected_mod_actions_menu.dart
- app_localizations.dart
- backup_sort_and_filter.dart
- settings_test.dart
- StatelessWidget
- cleanup.dart
- backup_sort_and_filter_state.dart
- bulkActionsProvider
- return
- workshop_test.dart
- dart:io
- custom_tooltip.dart
- .MessageHandler
- url_replacement_preset.dart
- main.dart
- asset_name.dart
- asset_deletion.dart
- existing_backups_state.dart
- settings.dart
- download_validation_result.dart
- ConsumerWidget
- FlutterWindow
- win32_window.cpp
- desktop_picker_test.dart
- StateNotifier
- existing_backup.dart
- log_notifier.dart
- editable_list.dart
- confirmation.dart
- backup_catalog_test.dart
- .MessageHandler
- AppLocalizations
- log_entry.dart
- Sidebar
- List
- library_state.dart
- mods_page.dart
- asset_index_state.dart
- asset_lists.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- WindowClassRegistrar
- app.dart
- cleanup_state.dart
- zip_asset_counter.dart
- import_backup.dart
- log_panel.dart
- mod_url_check_result.dart
- log_line_item.dart
- log_providers.dart
- error_message.dart
- pdf_thumbnail_test.dart
- package:flutter_test/flutter_test.dart
- backups_grid.dart
- mods_list.dart
- message_progress_indicator.dart
- links.dart
- section_header.dart
- FlutterWindow::OnCreate
- Point
- Size
- assets_tooltip.dart
- backup_status.dart
- url_help.dart
- _PresetEditorDialog
- context_menu_action.dart
- SettingsSection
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
- `useCleanupSnackbar` --references--> `cleanupProvider`  [EXTRACTED]
  lib/src/assets/ui/use_cleanup_snackbar.dart → lib/src/assets/asset_providers.dart

## Import Cycles
- None detected.

## Communities (132 total, 20 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, allProcessedMods, allStorageUpdates, assetKeys, assets, _assetUrlRegex, batches, buildAssetListsFromUrls (+89 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.05
Nodes (43): archive, asset, assets, backupAssetCount, backupDateTimeStamp, bytes, checked, directory (+35 more)

### Community 2 - "storage.dart"
Cohesion: 0.05
Nodes (42): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+34 more)

### Community 3 - "workshop_install.dart"
Cohesion: 0.05
Nodes (31): checkForUpdatesOnGitHub, _checkIfLatestVersionIsNewer, currentParts, false, getGitHubReleaseUrl, latestParts, create, _discard (+23 more)

### Community 4 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 5 - "bulk_actions_state.dart"
Cohesion: 0.05
Nodes (27): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+19 more)

### Community 6 - "library.dart"
Cohesion: 0.06
Nodes (33): DeleteAssetsNotifier, getModsSharingAsset, DeleteAssetsState, checkAllModAndSaveDomains, addSingleMod, build, deleteMod, _findAffectedModsStatic (+25 more)

### Community 7 - "settingsProvider"
Cohesion: 0.11
Nodes (34): build, SelectDirectoriesWidget, build, SplashPage, existingAssetListsProvider, BackupNotifier, createBackup, backupCacheProvider (+26 more)

### Community 8 - "download.dart"
Cohesion: 0.06
Nodes (29): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+21 more)

### Community 9 - "bulk_actions.dart"
Cohesion: 0.09
Nodes (32): backupProvider, BackupProgressBar, useBackupSnackbar, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll (+24 more)

### Community 10 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+20 more)

### Community 11 - "modsProvider"
Cohesion: 0.13
Nodes (32): actionInProgressProvider, deleteAssetsProvider, backupSortAndFilterProvider, _publish, BackupFilterButton, build, BackupSortButton, build (+24 more)

### Community 12 - "mod.dart"
Cohesion: 0.06
Nodes (30): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, cacheUpdate, createdAtTimestamp (+22 more)

### Community 13 - "backup_state.dart"
Cohesion: 0.06
Nodes (29): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+21 more)

### Community 14 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 15 - "HookConsumerWidget"
Cohesion: 0.08
Nodes (27): selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage (+19 more)

### Community 16 - "library_providers.dart"
Cohesion: 0.08
Nodes (20): allMods, data, filteredMods, filteredModsProvider, list, map, modsByPath, modsState (+12 more)

### Community 17 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 18 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.16
Nodes (7): asset, type, Mod, mod, save, mod, mod

### Community 20 - "dart:ui"
Cohesion: 0.08
Nodes (16): CHANGE, getChangelog, showChangelogDialog, buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog, summaryParts (+8 more)

### Community 21 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 22 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 23 - "package:flutter_hooks/flutter_hooks.dart"
Cohesion: 0.14
Nodes (8): BackupLocationChoice, mod, PostBackupDeletionEnum, bulkActionLimited, initialBehavior, title, build, title

### Community 24 - "package:path/path.dart"
Cohesion: 0.11
Nodes (10): ref, resetMessage, _resolveSources, _runWriter, ExistingBackup, showBackupContextMenu, backup, build (+2 more)

### Community 25 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 26 - "restore_test.dart"
Cohesion: 0.10
Nodes (17): main, root, send, source, target, write, archive, container (+9 more)

### Community 27 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+7 more)

### Community 28 - "delete_assets_test.dart"
Cohesion: 0.10
Nodes (20): Storage, build, bundle, container, deleteUnshared, duplicate, getAllModUrls, getModUrlsBulk (+12 more)

### Community 29 - "app_providers.dart"
Cohesion: 0.10
Nodes (12): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+4 more)

### Community 30 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 31 - "library_identity_test.dart"
Cohesion: 0.12
Nodes (12): byPath, container, failWrites, fixture, main, restart, root, saveModCache (+4 more)

### Community 32 - "help_dialog.dart"
Cohesion: 0.13
Nodes (11): build, _HelpListTile, icon, onTap, packageInfo, showHelpDialog, title, build (+3 more)

### Community 33 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.12
Nodes (14): Asset, type, filePath, getExtensionByType, fileExists, filePath, AssetTypeEnum, url (+6 more)

### Community 34 - "zip_central_directory_reader.dart"
Cohesion: 0.11
Nodes (18): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+10 more)

### Community 35 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 36 - "sidebar.dart"
Cohesion: 0.12
Nodes (9): icon, isDisabled, isExpanded, label, onPressed, width, initialModsDirExists, initialSavesDirExists (+1 more)

### Community 37 - "package:material_ui/material_ui.dart"
Cohesion: 0.12
Nodes (8): darkTheme, copyToClipboard, setData, showSnackBarAfterCopying, openUrl, ClickablePopupMenuItem, showSnackBar, snackBar

### Community 38 - "delete_assets_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, currentFile, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo (+8 more)

### Community 39 - "sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+8 more)

### Community 40 - "existing_backups.dart"
Cohesion: 0.12
Nodes (13): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+5 more)

### Community 41 - "debug_console.dart"
Cohesion: 0.13
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 43 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 44 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 45 - "mod_context_menu.dart"
Cohesion: 0.13
Nodes (10): JsonConflictChoice, result, showJsonConflictDialog, estimatedParentMenuWidth, estimatedSubmenuWidth, horizontalOffset, screenSize, _showBackupSubmenu (+2 more)

### Community 46 - "download_validation_dialog.dart"
Cohesion: 0.13
Nodes (14): build, color, confirmBackupAfterCancellation, confirmed, description, _GroupedResult, icon, issueResults (+6 more)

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

### Community 52 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 53 - "delete_assets.dart"
Cohesion: 0.14
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _ownershipWarning (+3 more)

### Community 54 - "backups_page.dart"
Cohesion: 0.16
Nodes (5): filteredBackupsProvider, _BackupsTitle, build, BackupsView, build

### Community 55 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 56 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 57 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 58 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 59 - "selected_mod_actions_menu.dart"
Cohesion: 0.15
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 60 - "app_localizations.dart"
Cohesion: 0.17
Nodes (9): appTitle, delegate, isSupported, load, localeName, localizationsDelegates, lookupAppLocalizations, shouldReload (+1 more)

### Community 61 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 62 - "settings_test.dart"
Cohesion: 0.18
Nodes (7): container, entry, file, main, container, main, root

### Community 63 - "StatelessWidget"
Cohesion: 0.17
Nodes (11): _GradientDivider, _SidebarItem, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _MissingFilesButton, _OpenImagesViewerButton, SettingsFeaturesColumn, SettingsFoldersColumn (+3 more)

### Community 64 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 65 - "backup_sort_and_filter_state.dart"
Cohesion: 0.17
Nodes (10): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel, initial (+2 more)

### Community 66 - "bulkActionsProvider"
Cohesion: 0.20
Nodes (10): bulkActionsProvider, _BulkActionsDropDownButton, build, BulkActionsProgressBar, selectedModsListProvider, build, MultiSelectView, build (+2 more)

### Community 67 - "return"
Cohesion: 0.17
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 68 - "workshop_test.dart"
Cohesion: 0.17
Nodes (8): container, main, mod, original, requests, root, steam, workshop

### Community 69 - "dart:io"
Cohesion: 0.18
Nodes (7): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, build, path

### Community 71 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 73 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 74 - "main.dart"
Cohesion: 0.18
Nodes (9): _configurePdfiumModulePath, _configureWindow, initFlutter, macOsDir, main, pdfium, pdfrxInitialize, true (+1 more)

### Community 75 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 76 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 77 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 78 - "settings.dart"
Cohesion: 0.20
Nodes (4): initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 79 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 80 - "ConsumerWidget"
Cohesion: 0.20
Nodes (7): BackupsPage, DownloadProgressBar, _AudioAssetsButton, build, mods, ModsGrid, ModsColumn

### Community 81 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 82 - "win32_window.cpp"
Cohesion: 0.27
Nodes (3): EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 83 - "desktop_picker_test.dart"
Cohesion: 0.20
Nodes (6): _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 84 - "StateNotifier"
Cohesion: 0.20
Nodes (9): ExistingAssetsNotifier, ExistingAssetsListsState, CleanupNotifier, BackupSortAndFilterNotifier, BackupSortAndFilterState, BulkActionsNotifier, SortAndFilterNotifier, SortAndFilterState (+1 more)

### Community 85 - "existing_backup.dart"
Cohesion: 0.20
Nodes (9): copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath, parentFolderName (+1 more)

### Community 86 - "log_notifier.dart"
Cohesion: 0.20
Nodes (8): _addEntry, addError, addInfo, addSuccess, addWarning, clear, LogNotifier, maxEntries

### Community 87 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 88 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 89 - "backup_catalog_test.dart"
Cohesion: 0.20
Nodes (8): add, addMod, backups, catalog, container, main, paths, root

### Community 91 - "AppLocalizations"
Cohesion: 0.22
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, appTitle, of

### Community 92 - "log_entry.dart"
Cohesion: 0.22
Nodes (5): level, LogLevel, message, timestamp, formatTimestamp

### Community 93 - "Sidebar"
Cohesion: 0.33
Nodes (9): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, Vault, cleanupProvider (+1 more)

### Community 94 - "List"
Cohesion: 0.22
Nodes (5): label, subtypes, backups, BackupsList, build

### Community 95 - "library_state.dart"
Cohesion: 0.22
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 97 - "asset_index_state.dart"
Cohesion: 0.25
Nodes (6): assetBundles, audio, copyWith, images, models, pdf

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

### Community 102 - "WindowClassRegistrar"
Cohesion: 0.25
Nodes (3): WindowClassRegistrar, class_registered_, instance_

### Community 104 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 105 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 106 - "import_backup.dart"
Cohesion: 0.29
Nodes (4): importBackupFromPath, importJson, _indexImport, ref

### Community 107 - "log_panel.dart"
Cohesion: 0.33
Nodes (4): filteredLogProvider, build, height, LogPanel

### Community 110 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 111 - "log_line_item.dart"
Cohesion: 0.33
Nodes (5): LogEntry, build, _copyToClipboard, entry, LogLineItem

### Community 112 - "log_providers.dart"
Cohesion: 0.33
Nodes (3): logs, lowerQuery, where

### Community 113 - "error_message.dart"
Cohesion: 0.33
Nodes (4): build, e, ErrorMessage, onRetry

### Community 116 - "backups_grid.dart"
Cohesion: 0.40
Nodes (3): backups, BackupsGrid, build

### Community 117 - "mods_list.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsList

### Community 118 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 119 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 120 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 122 - "Point"
Cohesion: 0.50
Nodes (3): Point, x, y

### Community 123 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1173 isolated node(s):** `window`, `true`, `macOsDir`, `pdfium`, `main` (+1168 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1346 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **20 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `String?`, `Point`, `FlutterWindow`, `win32_window.cpp`, `FlutterWindow::OnCreate`, `.MessageHandler`, `Size`?**
  _High betweenness centrality (0.031) - this node is a cross-community bridge._
- **What connects `window`, `true`, `macOsDir` to the rest of the system?**
  _1173 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `StateNotifier` to `library.dart`, `settings_dialog.dart`, `modsProvider`, `directories.dart`, `directories_state.dart`?**
  _High betweenness centrality (0.020) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.045454545454545456 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `StateNotifier`?**
  _High betweenness centrality (0.018) - this node is a cross-community bridge._
- **Should `storage.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.046511627906976744 - nodes in this community are weakly interconnected._
