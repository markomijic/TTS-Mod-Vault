# Graph Report - TTS-Mod-Vault  (2026-12-25)

## Corpus Check
- 207 files · ~79,414 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2304 nodes · 4038 edges · 133 communities (120 shown, 13 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- package:tts_mod_vault/src/library/mod.dart
- storage.dart
- asset_urls.dart
- backup_state.dart
- settingsProvider
- library_loader.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- asset_file_map.dart
- package:hooks_riverpod/hooks_riverpod.dart
- download.dart
- settings_dialog.dart
- HookConsumerWidget
- mod.dart
- package:path/path.dart
- select_directories_widget_test.dart
- startup_update.dart
- bulk_actions.dart
- settings_state.dart
- library_providers.dart
- release_check.dart
- my_application.cc
- package:material_ui/material_ui.dart
- library.dart
- backup_writer.dart
- package:tts_mod_vault/src/library/library_providers.dart
- sort_and_filter.dart
- app_providers.dart
- win32_window.cpp
- graphify.py
- desktop_picker_test.dart
- delete_assets_test.dart
- FlutterWindow
- package:tts_mod_vault/src/storage/storage_providers.dart
- asset_folder_worker.dart
- asset_url_scanner.dart
- dart:io
- selected_mod_view.dart
- directories_state.dart
- sorted_search_test.dart
- folder_listing.dart
- pdf_thumbnail.dart
- zip_central_directory_reader.dart
- workshop_install.dart
- AppDelegate
- asset_index.dart
- asset_folder_worker_test.dart
- delete_assets_state.dart
- sort_and_filter_state.dart
- workshop_test.dart
- app_localizations.dart
- download_validation_dialog.dart
- bulkActionsProvider
- sidebar.dart
- modsProvider
- directories.dart
- Win32Window
- bulk_results.dart
- StatelessWidget
- replace_url_dialog.dart
- delete_assets.dart
- backup_providers.dart
- existing_backups.dart
- workshop_file.dart
- utils.cpp
- asset_lists.dart
- List
- backup_lookup.dart
- backup_cache.dart
- bulk_actions_state.dart
- backup_sort_and_filter_state.dart
- mod_update_result.dart
- url_check_results_dialog.dart
- selected_mod_actions_menu.dart
- backup_sort_and_filter.dart
- ConsumerWidget
- backup_catalog_test.dart
- backups_list_item.dart
- String?
- cleanup.dart
- storageProvider
- bulk_url_check_results_dialog.dart
- library_identity_test.dart
- pdf_thumbnail_test.dart
- custom_tooltip.dart
- pdf_thumbnail_renderer.dart
- backup_thumbnail_test.dart
- asset_index_state.dart
- asset_name.dart
- selectedModProvider
- asset_deletion.dart
- existing_backup.dart
- existing_backups_state.dart
- settings.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- bulk_update_results_dialog.dart
- library_state.dart
- log_notifier.dart
- editable_list.dart
- confirmation.dart
- .MessageHandler
- package:hooks_riverpod/legacy.dart
- files.dart
- asset_file_map_test.dart
- release_check_test.dart
- package:dio/dio.dart
- backup_filename.dart
- import_backup_state.dart
- app_localizations_en.dart
- cleanup_state.dart
- zip_asset_counter.dart
- import_backup.dart
- dart:typed_data
- log_entry.dart
- mod_url_check_result.dart
- log_line_item.dart
- log_panel.dart
- changelog.dart
- message_progress_indicator.dart
- package:tts_mod_vault/src/assets/asset_urls.dart
- links.dart
- asset_extension.dart
- section_header.dart
- return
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
10. `Mod` - 15 edges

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

## Communities (133 total, 13 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (95): allAssets, assetKeys, assets, _assetUrlRegex, buffer, buildAssetListsFromUrls, bytes, chunkSize (+87 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.09
Nodes (21): fixed, fixFilename, index, original, RenameData, BackupLocationChoice, mod, backup (+13 more)

### Community 3 - "storage.dart"
Cohesion: 0.04
Nodes (47): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, _convertPreviousUrls, deleteBackupsDir, deleteMod (+39 more)

### Community 4 - "asset_urls.dart"
Cohesion: 0.05
Nodes (40): assetTypeOfKey, CachedUrls, isFor, isNext, name, of, packAssetUrls, packed (+32 more)

### Community 5 - "backup_state.dart"
Cohesion: 0.05
Nodes (39): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+31 more)

### Community 6 - "settingsProvider"
Cohesion: 0.10
Nodes (37): build, SelectDirectoriesWidget, build, SplashPage, ExistingAssetsNotifier, existingAssetListsProvider, CleanupNotifier, BackupNotifier (+29 more)

### Community 7 - "library_loader.dart"
Cohesion: 0.05
Nodes (35): allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, cachedUrls, changed (+27 more)

### Community 8 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.09
Nodes (13): asset, cleanUpNotifier, cleanUpState, useCleanupSnackbar, showBackupContextMenu, showDownloadResultsDialog, estimatedParentMenuWidth, estimatedSubmenuWidth (+5 more)

### Community 9 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, AssetFileMap, _bytes, _candidate, containsKey, _current, empty (+24 more)

### Community 10 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.08
Nodes (3): message, selectedMod, main

### Community 11 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 12 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 13 - "HookConsumerWidget"
Cohesion: 0.12
Nodes (33): actionInProgressProvider, backupSortAndFilterProvider, _publish, BackupFilterButton, build, BackupSortButton, build, build (+25 more)

### Community 14 - "mod.dart"
Cohesion: 0.06
Nodes (32): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, cacheUpdate, createdAtTimestamp (+24 more)

### Community 15 - "package:path/path.dart"
Cohesion: 0.07
Nodes (22): ref, resetMessage, _resolveSources, _runWriter, main, root, send, source (+14 more)

### Community 16 - "select_directories_widget_test.dart"
Cohesion: 0.06
Nodes (20): App, build, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize (+12 more)

### Community 17 - "startup_update.dart"
Cohesion: 0.07
Nodes (21): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, HelpMenu (+13 more)

### Community 18 - "bulk_actions.dart"
Cohesion: 0.09
Nodes (29): backupProvider, BackupProgressBar, useBackupSnackbar, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll (+21 more)

### Community 19 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 20 - "library_providers.dart"
Cohesion: 0.07
Nodes (24): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+16 more)

### Community 21 - "release_check.dart"
Cohesion: 0.08
Nodes (18): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag (+10 more)

### Community 22 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 23 - "package:material_ui/material_ui.dart"
Cohesion: 0.08
Nodes (14): darkTheme, buildSharedAssetSummary, buildSharedAssetText, detailParts, showSharedAssetDialog, summaryParts, result, showBackupConfirmDialog (+6 more)

### Community 24 - "library.dart"
Cohesion: 0.08
Nodes (24): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetListsFromUrls, _getAssetMapByType, _getAssetsByType, getCompleteMod (+16 more)

### Community 25 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 26 - "package:tts_mod_vault/src/library/library_providers.dart"
Cohesion: 0.10
Nodes (4): initialModsDirExists, initialSavesDirExists, BackupsPage, main

### Community 27 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 28 - "app_providers.dart"
Cohesion: 0.12
Nodes (10): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+2 more)

### Community 29 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 30 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 31 - "desktop_picker_test.dart"
Cohesion: 0.09
Nodes (17): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+9 more)

### Community 32 - "delete_assets_test.dart"
Cohesion: 0.10
Nodes (21): Storage, build, bundle, container, deleteUnshared, duplicate, getAllCachedUrls, getCachedUrlsBulk (+13 more)

### Community 33 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 34 - "package:tts_mod_vault/src/storage/storage_providers.dart"
Cohesion: 0.10
Nodes (13): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize, container, entry (+5 more)

### Community 35 - "asset_folder_worker.dart"
Cohesion: 0.10
Nodes (19): AssetFolderResult, AssetFolderWorker, cancel, _cancelled, countAssets, entries, existing, _fail (+11 more)

### Community 36 - "asset_url_scanner.dart"
Cohesion: 0.10
Nodes (20): at, _backslash, end, first, i, inWords, _isSpace, _keysByFirstByte (+12 more)

### Community 37 - "dart:io"
Cohesion: 0.12
Nodes (11): build, path, main, read, root, header, left, main (+3 more)

### Community 38 - "selected_mod_view.dart"
Cohesion: 0.11
Nodes (14): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, ExistingAssetsFilter, hasMissingFiles (+6 more)

### Community 39 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 40 - "sorted_search_test.dart"
Cohesion: 0.11
Nodes (14): BackupCache, _Cache, _Storage, build, container, _CountingMod, _Library, main (+6 more)

### Community 41 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 42 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 43 - "zip_central_directory_reader.dart"
Cohesion: 0.11
Nodes (18): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+10 more)

### Community 44 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 45 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 46 - "asset_index.dart"
Cohesion: 0.11
Nodes (17): addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist, files (+9 more)

### Community 47 - "asset_folder_worker_test.dart"
Cohesion: 0.12
Nodes (8): folder, main, port, _resolve, root, show, summarize, _urls

### Community 48 - "delete_assets_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, currentFile, DeleteAssetsState, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails (+9 more)

### Community 49 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 50 - "workshop_test.dart"
Cohesion: 0.11
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 51 - "app_localizations.dart"
Cohesion: 0.13
Nodes (13): AppLocalizations, _AppLocalizationsDelegate, appTitle, delegate, AppLocalizationsEn, isSupported, load, localeName (+5 more)

### Community 52 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, icon (+7 more)

### Community 53 - "bulkActionsProvider"
Cohesion: 0.16
Nodes (17): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, StartupUpdatePrompt, updateChecksProvider (+9 more)

### Community 54 - "sidebar.dart"
Cohesion: 0.12
Nodes (9): icon, isDisabled, isExpanded, label, onPressed, width, JsonConflictChoice, result (+1 more)

### Community 55 - "modsProvider"
Cohesion: 0.20
Nodes (16): deleteAssetsProvider, modsProvider, multiModsProvider, build, SelectedModActionButtons, build, SelectedModActionsMenu, build (+8 more)

### Community 56 - "directories.dart"
Cohesion: 0.12
Nodes (15): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, initializeDirectories, isModsDirectoryValid, isSavesDirectoryValid, ref (+7 more)

### Community 57 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 58 - "bulk_results.dart"
Cohesion: 0.14
Nodes (8): BulkResult, navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results, main

### Community 59 - "StatelessWidget"
Cohesion: 0.13
Nodes (13): _GradientDivider, _SidebarItem, build, HelpTooltip, _PlaceholderTile, _GroupedResult, _MissingFilesButton, _OpenImagesViewerButton (+5 more)

### Community 60 - "replace_url_dialog.dart"
Cohesion: 0.15
Nodes (12): Asset, type, fileExists, filePath, AssetTypeEnum, url, asset, type (+4 more)

### Community 61 - "delete_assets.dart"
Cohesion: 0.13
Nodes (12): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _ownershipWarning (+4 more)

### Community 62 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 63 - "existing_backups.dart"
Cohesion: 0.13
Nodes (13): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+5 more)

### Community 64 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 65 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 66 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 67 - "List"
Cohesion: 0.14
Nodes (8): label, subtypes, build, mods, ModsGrid, build, mods, ModsList

### Community 68 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 69 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 70 - "bulk_actions_state.dart"
Cohesion: 0.15
Nodes (11): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, label (+3 more)

### Community 71 - "backup_sort_and_filter_state.dart"
Cohesion: 0.15
Nodes (11): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel (+3 more)

### Community 72 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 73 - "url_check_results_dialog.dart"
Cohesion: 0.15
Nodes (12): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, showUrlCheckResults (+4 more)

### Community 74 - "selected_mod_actions_menu.dart"
Cohesion: 0.15
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 75 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 76 - "ConsumerWidget"
Cohesion: 0.17
Nodes (11): filteredBackupsProvider, _BackupsTitle, build, BackupsView, build, BackupsList, DownloadProgressBar, UrlCheckProgressBar (+3 more)

### Community 77 - "backup_catalog_test.dart"
Cohesion: 0.17
Nodes (9): _Directory, add, addMod, backups, catalog, container, main, paths (+1 more)

### Community 78 - "backups_list_item.dart"
Cohesion: 0.17
Nodes (9): backup, _BackupCover, BackupsListItem, build, hashCode, loadImage, operator, side (+1 more)

### Community 79 - "String?"
Cohesion: 0.17
Nodes (8): UpdateChecks, cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 80 - "cleanup.dart"
Cohesion: 0.17
Nodes (11): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+3 more)

### Community 81 - "storageProvider"
Cohesion: 0.17
Nodes (11): DeleteAssetsNotifier, getModsSharingAsset, updateUrlPrefixesAllMods, checkAllModAndSaveDomains, deleteMod, getUrlsByMod, _indexEntry, setAudioVisibility (+3 more)

### Community 82 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 83 - "library_identity_test.dart"
Cohesion: 0.17
Nodes (9): byPath, container, failWrites, fixture, main, restart, root, saveModCache (+1 more)

### Community 84 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 85 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 86 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.18
Nodes (7): _maxHeight, _maxWidth, PdfThumbnailRenderer, render, _render, _tail, _RecordingRenderer

### Community 87 - "backup_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover

### Community 88 - "asset_index_state.dart"
Cohesion: 0.18
Nodes (10): assetBundles, audio, empty, ExistingAssetsListsState, images, models, ofType, pdf (+2 more)

### Community 89 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 90 - "selectedModProvider"
Cohesion: 0.20
Nodes (11): selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage (+3 more)

### Community 91 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 92 - "existing_backup.dart"
Cohesion: 0.18
Nodes (10): copyWith, ExistingBackup, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath (+2 more)

### Community 93 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 94 - "settings.dart"
Cohesion: 0.20
Nodes (4): initializeSettings, ref, resetToDefaultSettings, saveSettings

### Community 95 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.20
Nodes (5): backups, BackupsGrid, build, backups, build

### Community 96 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 97 - "library_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 98 - "log_notifier.dart"
Cohesion: 0.20
Nodes (8): _addEntry, addError, addInfo, addSuccess, addWarning, clear, LogNotifier, maxEntries

### Community 99 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 100 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 102 - "package:hooks_riverpod/legacy.dart"
Cohesion: 0.22
Nodes (3): logs, lowerQuery, where

### Community 103 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 104 - "asset_file_map_test.dart"
Cohesion: 0.25
Nodes (4): FolderNames, find, main, mapOf

### Community 107 - "package:dio/dio.dart"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 108 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 109 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 111 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 112 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 113 - "import_backup.dart"
Cohesion: 0.29
Nodes (4): importBackupFromPath, importJson, _indexImport, ref

### Community 115 - "log_entry.dart"
Cohesion: 0.33
Nodes (4): level, LogLevel, message, timestamp

### Community 116 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 117 - "log_line_item.dart"
Cohesion: 0.33
Nodes (5): LogEntry, build, _copyToClipboard, entry, LogLineItem

### Community 118 - "log_panel.dart"
Cohesion: 0.33
Nodes (3): filteredLogProvider, build, height

### Community 119 - "changelog.dart"
Cohesion: 0.40
Nodes (3): CHANGE, getChangelog, showChangelogDialog

### Community 120 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 121 - "package:tts_mod_vault/src/assets/asset_urls.dart"
Cohesion: 0.40
Nodes (3): main, openStorage, root

### Community 122 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 124 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 126 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1393 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1388 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1568 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **13 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `FlutterWindow`, `.MessageHandler`, `flutter_window.h`, `win32_window.cpp`, `Size`?**
  _High betweenness centrality (0.031) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1393 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.020833333333333332 - nodes in this community are weakly interconnected._
- **Why does `PostBackupDeletionEnum` connect `package:tts_mod_vault/src/library/mod.dart` to `bulk_actions_state.dart`?**
  _High betweenness centrality (0.021) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `settingsProvider` to `directories_state.dart`, `settings_dialog.dart`, `storageProvider`, `modsProvider`, `directories.dart`?**
  _High betweenness centrality (0.019) - this node is a cross-community bridge._
- **Should `package:tts_mod_vault/src/library/mod.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.08953900709219859 - nodes in this community are weakly interconnected._
