# Graph Report - TTS-Mod-Vault  (2026-12-13)

## Corpus Check
- 188 files · ~69,203 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2028 nodes · 3570 edges · 125 communities (108 shown, 17 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- zip_central_directory_reader.dart
- storage.dart
- app_localizations.dart
- settingsProvider
- library_loader.dart
- download.dart
- settings_dialog.dart
- library.dart
- package:hooks_riverpod/hooks_riverpod.dart
- bulk_actions.dart
- package:tts_mod_vault/src/library/mod.dart
- mod.dart
- mods_grid_card.dart
- actionInProgressProvider
- settings_state.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- backup_state.dart
- HookConsumerWidget
- my_application.cc
- backup_writer.dart
- sort_and_filter.dart
- library_identity_test.dart
- selected_mod_action_buttons.dart
- storageProvider
- delete_assets_test.dart
- graphify.py
- restore_test.dart
- selected_mod_view.dart
- FlutterWindow
- desktop_picker_test.dart
- help_dialog.dart
- library_providers.dart
- directories_state.dart
- pdf_thumbnail_renderer.dart
- package:material_ui/material_ui.dart
- AppDelegate
- backup.dart
- modsProvider
- delete_assets_state.dart
- sort_and_filter_state.dart
- existing_backups.dart
- debug_console.dart
- download_validation_dialog.dart
- directories.dart
- workshop_install.dart
- bulk_results.dart
- workshop_file.dart
- backup_providers.dart
- Win32Window
- backup_cache.dart
- pdf_thumbnail.dart
- win32_window.cpp
- utils.cpp
- StatelessWidget
- asset_index.dart
- delete_assets.dart
- backup_lookup.dart
- package:hooks_riverpod/legacy.dart
- url_check_results_dialog.dart
- download_by_id_result.dart
- bulk_actions_state.dart
- mod_update_result.dart
- selected_mod_actions_menu.dart
- workshop_test.dart
- main.dart
- sidebar.dart
- cleanup.dart
- asset_deletion.dart
- backups_page.dart
- backup_sort_and_filter.dart
- backup_sort_and_filter_state.dart
- dart:io
- custom_tooltip.dart
- url_replacement_preset.dart
- app_providers.dart
- BulkActionsNotifier
- asset_name.dart
- download_validation_result.dart
- ConsumerWidget
- List
- bulk_update_results_dialog.dart
- mod_context_menu.dart
- mods_page.dart
- editable_list.dart
- confirmation.dart
- backup_catalog_test.dart
- .MessageHandler
- return
- String?
- library_state.dart
- mod_audio_test.dart
- asset_index_state.dart
- asset_lists.dart
- backup_filename.dart
- import_backup_state.dart
- download_state.dart
- WindowClassRegistrar
- app.dart
- cleanup_state.dart
- error_message.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- changelog.dart
- package:flutter_test/flutter_test.dart
- mods_grid.dart
- mods_list.dart
- message_progress_indicator.dart
- links.dart
- asset_extension.dart
- section_header.dart
- Point
- Size
- theme.dart
- backup_status.dart
- url_help.dart
- clickable_popup_menu_item.dart
- _PresetEditorDialog
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh
- SendPort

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

## Communities (125 total, 17 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (97): allAssets, allProcessedMods, allStorageUpdates, assetKeys, assets, _assetUrlRegex, batches, buildAssetListsFromUrls (+89 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "zip_central_directory_reader.dart"
Cohesion: 0.04
Nodes (38): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+30 more)

### Community 3 - "storage.dart"
Cohesion: 0.05
Nodes (42): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+34 more)

### Community 4 - "app_localizations.dart"
Cohesion: 0.05
Nodes (28): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter, copyWith, filename, filepath, fileSize (+20 more)

### Community 5 - "settingsProvider"
Cohesion: 0.08
Nodes (41): build, SelectDirectoriesWidget, build, SplashPage, existingAssetListsProvider, BackupNotifier, createBackup, backupCacheProvider (+33 more)

### Community 6 - "library_loader.dart"
Cohesion: 0.05
Nodes (39): adaptiveBatches, allInvalidUrlResults, allMods, allPathsLength, allProcessedMods, allResults, allStorageUpdates, audioPreferences (+31 more)

### Community 7 - "download.dart"
Cohesion: 0.06
Nodes (29): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+21 more)

### Community 8 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 9 - "library.dart"
Cohesion: 0.06
Nodes (29): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+21 more)

### Community 10 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.12
Nodes (8): initialModsDirExists, initialSavesDirExists, fixed, fixFilename, index, original, RenameData, message

### Community 11 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (31): backupProvider, BackupProgressBar, build, useBackupSnackbar, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll (+23 more)

### Community 12 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.10
Nodes (16): buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog, summaryParts, BackupLocationChoice, mod, PostBackupDeletionEnum (+8 more)

### Community 13 - "mod.dart"
Cohesion: 0.06
Nodes (30): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, cacheUpdate, createdAtTimestamp (+22 more)

### Community 14 - "mods_grid_card.dart"
Cohesion: 0.09
Nodes (15): ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backup, build, backup, BackupsListItem (+7 more)

### Community 15 - "actionInProgressProvider"
Cohesion: 0.12
Nodes (28): actionInProgressProvider, backupSortAndFilterProvider, _publish, BackupFilterButton, build, BackupSortButton, build, build (+20 more)

### Community 16 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 17 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.12
Nodes (11): Asset, asset, type, asset, cleanUpNotifier, cleanUpState, showBackupContextMenu, asset (+3 more)

### Community 18 - "backup_state.dart"
Cohesion: 0.07
Nodes (28): archivedPaths, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum, cancelled (+20 more)

### Community 19 - "HookConsumerWidget"
Cohesion: 0.09
Nodes (25): selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage (+17 more)

### Community 20 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 21 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 22 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 23 - "library_identity_test.dart"
Cohesion: 0.10
Nodes (15): byPath, container, failWrites, fixture, main, restart, root, saveModCache (+7 more)

### Community 24 - "selected_mod_action_buttons.dart"
Cohesion: 0.13
Nodes (3): bulkActionLimited, selectedMod, main

### Community 25 - "storageProvider"
Cohesion: 0.09
Nodes (21): ExistingAssetsNotifier, ExistingAssetsListsState, CleanupNotifier, DeleteAssetsNotifier, _plan, DeleteAssetsState, BackupSortAndFilterNotifier, BackupSortAndFilterState (+13 more)

### Community 26 - "delete_assets_test.dart"
Cohesion: 0.09
Nodes (20): Storage, build, bundle, container, deleteUnshared, duplicate, getAllModUrls, getModUrlsBulk (+12 more)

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

### Community 31 - "desktop_picker_test.dart"
Cohesion: 0.10
Nodes (16): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+8 more)

### Community 32 - "help_dialog.dart"
Cohesion: 0.13
Nodes (11): build, _HelpListTile, icon, onTap, packageInfo, showHelpDialog, title, build (+3 more)

### Community 33 - "library_providers.dart"
Cohesion: 0.10
Nodes (17): allMods, data, filteredMods, list, map, modsByPath, modsState, modType (+9 more)

### Community 34 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 35 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.11
Nodes (11): _acquire, _active, completer, doc, _maxConcurrent, _release, _renderDpi, renderPdfFirstPage (+3 more)

### Community 36 - "package:material_ui/material_ui.dart"
Cohesion: 0.11
Nodes (5): result, showBackupConfirmDialog, openUrl, showSnackBar, snackBar

### Community 37 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 38 - "backup.dart"
Cohesion: 0.11
Nodes (9): ref, resetMessage, _resolveSources, _runWriter, importBackupFromPath, importJson, _indexImport, ref (+1 more)

### Community 39 - "modsProvider"
Cohesion: 0.18
Nodes (16): deleteAssetsProvider, modsProvider, multiModsProvider, resetSelectedMod, setSelectedMod, build, SelectedModActionButtons, build (+8 more)

### Community 40 - "delete_assets_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, currentFile, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo (+8 more)

### Community 41 - "sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+8 more)

### Community 42 - "existing_backups.dart"
Cohesion: 0.12
Nodes (13): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+5 more)

### Community 43 - "debug_console.dart"
Cohesion: 0.13
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 44 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DownloadValidationResultsDialog, _GroupedResult, icon (+7 more)

### Community 45 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 46 - "workshop_install.dart"
Cohesion: 0.12
Nodes (14): _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus, installWorkshopItem (+6 more)

### Community 47 - "bulk_results.dart"
Cohesion: 0.14
Nodes (8): BulkResult, navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results, main

### Community 48 - "workshop_file.dart"
Cohesion: 0.13
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 49 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 50 - "Win32Window"
Cohesion: 0.17
Nodes (7): FlutterWindow::OnCreate(), Win32Window::Destroy(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 51 - "backup_cache.dart"
Cohesion: 0.14
Nodes (11): BackupCache, _box, _boxName, cacheKey, clear, getAll, initialize, _initialized (+3 more)

### Community 52 - "pdf_thumbnail.dart"
Cohesion: 0.14
Nodes (10): asset, build, fileName, icon, iconColor, label, PdfThumbnail, _PlaceholderTile (+2 more)

### Community 53 - "win32_window.cpp"
Cohesion: 0.18
Nodes (5): Win32Window::GetClientArea(), Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 54 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 55 - "StatelessWidget"
Cohesion: 0.14
Nodes (12): _GradientDivider, _SidebarItem, build, HelpTooltip, _DomainReachabilityResultsDialog, _MissingFilesButton, _OpenImagesViewerButton, SettingsFeaturesColumn (+4 more)

### Community 56 - "asset_index.dart"
Cohesion: 0.14
Nodes (13): addExistingAsset, addExistingAssets, assetMap, directory, doesAssetFileExist, files, getAssetFilePath, _getAssetMapByType (+5 more)

### Community 57 - "delete_assets.dart"
Cohesion: 0.14
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAsset, getModsSharingAssetStatic (+3 more)

### Community 58 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 59 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.16
Nodes (4): initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 60 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 61 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 62 - "bulk_actions_state.dart"
Cohesion: 0.15
Nodes (11): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, label (+3 more)

### Community 63 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 64 - "selected_mod_actions_menu.dart"
Cohesion: 0.15
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 65 - "workshop_test.dart"
Cohesion: 0.15
Nodes (8): container, main, mod, original, requests, root, steam, workshop

### Community 66 - "main.dart"
Cohesion: 0.17
Nodes (9): _configurePdfiumModulePath, _configureWindow, initFlutter, macOsDir, main, pdfium, pdfrxInitialize, true (+1 more)

### Community 67 - "sidebar.dart"
Cohesion: 0.17
Nodes (6): icon, isDisabled, isExpanded, label, onPressed, width

### Community 68 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 69 - "asset_deletion.dart"
Cohesion: 0.17
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 70 - "backups_page.dart"
Cohesion: 0.18
Nodes (6): filteredBackupsProvider, BackupsPage, _BackupsTitle, build, BackupsView, build

### Community 71 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 72 - "backup_sort_and_filter_state.dart"
Cohesion: 0.17
Nodes (10): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel, initial (+2 more)

### Community 73 - "dart:io"
Cohesion: 0.18
Nodes (7): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, build, path

### Community 74 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 75 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 76 - "app_providers.dart"
Cohesion: 0.18
Nodes (9): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+1 more)

### Community 77 - "BulkActionsNotifier"
Cohesion: 0.25
Nodes (11): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, Vault, cleanupProvider (+3 more)

### Community 78 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 79 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 80 - "ConsumerWidget"
Cohesion: 0.20
Nodes (7): backups, BackupsList, build, DownloadProgressBar, UrlCheckProgressBar, _AudioAssetsButton, ModsColumn

### Community 81 - "List"
Cohesion: 0.20
Nodes (7): label, subtypes, cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 82 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 83 - "mod_context_menu.dart"
Cohesion: 0.20
Nodes (7): estimatedParentMenuWidth, estimatedSubmenuWidth, horizontalOffset, screenSize, _showBackupSubmenu, submenuPosition, submenuX

### Community 85 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 86 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 87 - "backup_catalog_test.dart"
Cohesion: 0.20
Nodes (8): add, addMod, backups, catalog, container, main, paths, root

### Community 89 - "return"
Cohesion: 0.22
Nodes (6): checkForUpdatesOnGitHub, _checkIfLatestVersionIsNewer, currentParts, false, getGitHubReleaseUrl, latestParts

### Community 90 - "String?"
Cohesion: 0.22
Nodes (5): type, fileExists, filePath, AssetTypeEnum, url

### Community 91 - "library_state.dart"
Cohesion: 0.22
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 93 - "mod_audio_test.dart"
Cohesion: 0.25
Nodes (4): container, entry, file, main

### Community 94 - "asset_index_state.dart"
Cohesion: 0.25
Nodes (6): assetBundles, audio, copyWith, images, models, pdf

### Community 95 - "asset_lists.dart"
Cohesion: 0.25
Nodes (7): assetBundles, AssetLists, audio, copyWith, images, models, pdf

### Community 96 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 97 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 98 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 99 - "WindowClassRegistrar"
Cohesion: 0.25
Nodes (3): WindowClassRegistrar, class_registered_, instance_

### Community 102 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 103 - "error_message.dart"
Cohesion: 0.29
Nodes (4): build, e, ErrorMessage, onRetry

### Community 104 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.33
Nodes (3): backups, BackupsGrid, build

### Community 105 - "changelog.dart"
Cohesion: 0.40
Nodes (3): CHANGE, getChangelog, showChangelogDialog

### Community 107 - "mods_grid.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsGrid

### Community 108 - "mods_list.dart"
Cohesion: 0.40
Nodes (3): build, mods, ModsList

### Community 109 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 110 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 112 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 113 - "Point"
Cohesion: 0.50
Nodes (3): Point, x, y

### Community 114 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1180 isolated node(s):** `window`, `true`, `macOsDir`, `pdfium`, `main` (+1175 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1354 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **17 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `Point`, `Size`, `win32_window.cpp`, `.MessageHandler`, `flutter_window.h`, `FlutterWindow`?**
  _High betweenness centrality (0.021) - this node is a cross-community bridge._
- **What connects `window`, `true`, `macOsDir` to the rest of the system?**
  _1180 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02040816326530612 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `storageProvider` to `settings_dialog.dart`, `directories_state.dart`, `directories.dart`, `modsProvider`?**
  _High betweenness centrality (0.020) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesState` connect `directories_state.dart` to `storageProvider`?**
  _High betweenness centrality (0.019) - this node is a cross-community bridge._
- **Should `zip_central_directory_reader.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0425531914893617 - nodes in this community are weakly interconnected._
