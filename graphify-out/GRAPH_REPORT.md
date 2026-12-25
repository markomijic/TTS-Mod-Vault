# Graph Report - TTS-Mod-Vault  (2026-12-25)

## Corpus Check
- 208 files · ~80,586 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2316 nodes · 4058 edges · 134 communities (120 shown, 14 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- backup_restore.dart
- app_localizations.dart
- settingsProvider
- package:hooks_riverpod/hooks_riverpod.dart
- storage.dart
- actionInProgressProvider
- asset_file_map.dart
- settings_dialog.dart
- library_loader.dart
- download.dart
- dart:ui
- package:tts_mod_vault/src/library/mod.dart
- modsProvider
- startup_update.dart
- mod.dart
- library.dart
- sidebar.dart
- backup_state.dart
- settings_state.dart
- bulk_actions.dart
- selected_mod_action_buttons.dart
- library_providers.dart
- my_application.cc
- backup_writer.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- ConsumerWidget
- select_directories_widget_test.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- win32_window.cpp
- graphify.py
- package:material_ui/material_ui.dart
- HookConsumerWidget
- FlutterWindow
- restore_test.dart
- library_identity_test.dart
- asset_folder_worker.dart
- app_providers.dart
- package:flutter_test/flutter_test.dart
- selected_mod_view.dart
- directories_state.dart
- StatelessWidget
- folder_listing.dart
- zip_central_directory_reader.dart
- workshop_install.dart
- AppDelegate
- dart:io
- asset_index.dart
- asset_urls.dart
- pdf_thumbnail.dart
- selected_mod_actions_menu.dart
- workshop_test.dart
- download_validation_dialog.dart
- delete_assets_state.dart
- sort_and_filter_state.dart
- delete_assets_test.dart
- images_viewer_grid_card.dart
- existing_backups.dart
- Win32Window
- debug_console.dart
- List
- backup_providers.dart
- settings_test.dart
- dart:convert
- workshop_file.dart
- bulk_actions_state.dart
- utils.cpp
- asset_lists.dart
- delete_assets.dart
- backup_lookup.dart
- library_urls.dart
- directories.dart
- download_by_id_result.dart
- backup_cache.dart
- bulkActionsProvider
- mod_update_result.dart
- url_check_results_dialog.dart
- backup_sort_and_filter.dart
- log_entry.dart
- release_check.dart
- backup_sort_and_filter_state.dart
- bulk_url_check_results_dialog.dart
- sorted_search_test.dart
- pdf_thumbnail_test.dart
- custom_tooltip.dart
- desktop_picker_test.dart
- url_replacement_preset.dart
- mods_page.dart
- asset_name.dart
- cleanup.dart
- asset_deletion.dart
- existing_backups_state.dart
- desktop_picker.dart
- asset_folder_worker_test.dart
- download_validation_result.dart
- pdf_thumbnail_renderer.dart
- bulk_update_results_dialog.dart
- log_notifier.dart
- editable_list.dart
- confirmation.dart
- backup_catalog_test.dart
- .MessageHandler
- Fake
- main.dart
- asset_index_state.dart
- library_state.dart
- files.dart
- dart:typed_data
- app.dart
- asset_file_map_test.dart
- backup_filename.dart
- import_backup.dart
- import_backup_state.dart
- download_state.dart
- mod_audio_test.dart
- cleanup_state.dart
- log_panel.dart
- mod_url_check_result.dart
- bulk_actions_menu.dart
- log_providers.dart
- message_progress_indicator.dart
- links.dart
- String?
- ExistingAssetsNotifier
- Size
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
7. `downloadProvider` - 18 edges
8. `libraryUrlsProvider` - 18 edges
9. `ModsStateNotifier` - 17 edges
10. `Mod` - 15 edges

## Surprising Connections (you probably didn't know these)
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/assets/asset_index.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/library/sorted_search_test.dart → lib/src/library/library.dart
- `_CountingMod` --implements--> `Mod`  [EXTRACTED]
  test/library/sorted_search_test.dart → lib/src/library/mod.dart

## Import Cycles
- None detected.

## Communities (134 total, 14 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (95): allAssets, assetKeys, assets, _assetUrlRegex, buffer, buildAssetListsFromUrls, bytes, chunkSize (+87 more)

### Community 1 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 2 - "app_localizations.dart"
Cohesion: 0.05
Nodes (29): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter, copyWith, ExistingBackup, filename, filepath (+21 more)

### Community 3 - "settingsProvider"
Cohesion: 0.08
Nodes (41): build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt, updateChecksProvider, existingAssetListsProvider (+33 more)

### Community 4 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.09
Nodes (8): BackupsPage, fixed, fixFilename, index, original, RenameData, showUpdateUrlsDialog, main

### Community 5 - "storage.dart"
Cohesion: 0.05
Nodes (37): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+29 more)

### Community 6 - "actionInProgressProvider"
Cohesion: 0.10
Nodes (34): actionInProgressProvider, backupSortAndFilterProvider, BackupFilterButton, build, BackupSortButton, build, build, BulkActionsMenu (+26 more)

### Community 7 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, AssetFileMap, _bytes, _candidate, containsKey, _current, empty (+24 more)

### Community 8 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (30): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+22 more)

### Community 9 - "library_loader.dart"
Cohesion: 0.06
Nodes (35): allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize, entryUrls (+27 more)

### Community 10 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 11 - "dart:ui"
Cohesion: 0.08
Nodes (20): JsonConflictChoice, result, showBackupConfirmDialog, result, showJsonConflictDialog, backup, build, backup (+12 more)

### Community 12 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.09
Nodes (14): initialModsDirExists, initialSavesDirExists, ref, resetMessage, _resolveSources, _runWriter, BackupLocationChoice, mod (+6 more)

### Community 13 - "modsProvider"
Cohesion: 0.10
Nodes (31): CleanupNotifier, startCleanup, DeleteAssetsNotifier, getModsSharingAsset, _plan, DeleteAssetsState, BackupSortAndFilterNotifier, BackupSortAndFilterState (+23 more)

### Community 14 - "startup_update.dart"
Cohesion: 0.07
Nodes (21): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, HelpMenu (+13 more)

### Community 15 - "mod.dart"
Cohesion: 0.06
Nodes (30): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, createdAtTimestamp, dateTimeStamp (+22 more)

### Community 16 - "library.dart"
Cohesion: 0.06
Nodes (29): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetsByType, getCompleteMod, getModBackupStatus, _getModWithBackup (+21 more)

### Community 17 - "sidebar.dart"
Cohesion: 0.09
Nodes (15): icon, isDisabled, isExpanded, label, onPressed, width, showBackupContextMenu, message (+7 more)

### Community 18 - "backup_state.dart"
Cohesion: 0.07
Nodes (29): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupStatusEnum, cancelled (+21 more)

### Community 19 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 20 - "bulk_actions.dart"
Cohesion: 0.09
Nodes (25): backupProvider, build, useBackupSnackbar, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+17 more)

### Community 21 - "selected_mod_action_buttons.dart"
Cohesion: 0.09
Nodes (9): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results, selectedMod, main (+1 more)

### Community 22 - "library_providers.dart"
Cohesion: 0.08
Nodes (23): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+15 more)

### Community 23 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 24 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 25 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 26 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 27 - "ConsumerWidget"
Cohesion: 0.09
Nodes (16): filteredBackupsProvider, _BackupsTitle, build, BackupsView, build, filteredModsProvider, _AudioAssetsButton, build (+8 more)

### Community 28 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (17): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+9 more)

### Community 29 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.10
Nodes (16): Asset, type, filePath, getExtensionByType, fileExists, filePath, AssetTypeEnum, url (+8 more)

### Community 30 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 31 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 32 - "package:material_ui/material_ui.dart"
Cohesion: 0.09
Nodes (13): CHANGE, getChangelog, showChangelogDialog, darkTheme, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown (+5 more)

### Community 33 - "HookConsumerWidget"
Cohesion: 0.13
Nodes (21): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+13 more)

### Community 34 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 35 - "restore_test.dart"
Cohesion: 0.10
Nodes (17): main, root, send, source, target, write, archive, container (+9 more)

### Community 36 - "library_identity_test.dart"
Cohesion: 0.10
Nodes (15): _Directory, byPath, container, failReads, fixture, getAllModInvalidUrlResults, loadExistingAssetsLists, main (+7 more)

### Community 37 - "asset_folder_worker.dart"
Cohesion: 0.10
Nodes (19): AssetFolderResult, AssetFolderWorker, cancel, _cancelled, countAssets, entries, existing, _fail (+11 more)

### Community 38 - "app_providers.dart"
Cohesion: 0.10
Nodes (12): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+4 more)

### Community 39 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.12
Nodes (11): compare, main, main, read, root, header, left, main (+3 more)

### Community 40 - "selected_mod_view.dart"
Cohesion: 0.11
Nodes (14): asset, _AssetItem, assets, assetType, _buildListItems, ExistingAssetsFilter, hasMissingFiles, _HeaderItem (+6 more)

### Community 41 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 42 - "StatelessWidget"
Cohesion: 0.11
Nodes (16): _GradientDivider, _SidebarItem, build, HelpTooltip, _PlaceholderTile, _DownloadValidationResultsDialog, _MissingFilesButton, _OpenImagesViewerButton (+8 more)

### Community 43 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 44 - "zip_central_directory_reader.dart"
Cohesion: 0.11
Nodes (18): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+10 more)

### Community 45 - "workshop_install.dart"
Cohesion: 0.11
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 46 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 47 - "dart:io"
Cohesion: 0.12
Nodes (11): build, path, bytes, decodedSize, image, main, picture, recorder (+3 more)

### Community 48 - "asset_index.dart"
Cohesion: 0.11
Nodes (17): addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist, files (+9 more)

### Community 49 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 50 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 51 - "selected_mod_actions_menu.dart"
Cohesion: 0.11
Nodes (14): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+6 more)

### Community 52 - "workshop_test.dart"
Cohesion: 0.11
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 53 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _GroupedResult, icon (+7 more)

### Community 54 - "delete_assets_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, currentFile, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo (+8 more)

### Community 55 - "sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+8 more)

### Community 56 - "delete_assets_test.dart"
Cohesion: 0.12
Nodes (15): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+7 more)

### Community 58 - "existing_backups.dart"
Cohesion: 0.12
Nodes (14): addBackup, _countAssetsForFiles, counts, deleteBackup, _FileMeta, filename, filepath, fileSize (+6 more)

### Community 59 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 60 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 61 - "List"
Cohesion: 0.14
Nodes (8): label, subtypes, backups, BackupsGrid, build, backups, BackupsList, build

### Community 62 - "backup_providers.dart"
Cohesion: 0.13
Nodes (10): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+2 more)

### Community 63 - "settings_test.dart"
Cohesion: 0.16
Nodes (6): ref, resetToDefaultSettings, saveSettings, container, main, root

### Community 64 - "dart:convert"
Cohesion: 0.15
Nodes (4): dio, dioProvider, dio, main

### Community 65 - "workshop_file.dart"
Cohesion: 0.14
Nodes (11): create, _discard, previous, recoverWorkshopJson, rename, replace, _replaceWindows, replaceWorkshopJson (+3 more)

### Community 66 - "bulk_actions_state.dart"
Cohesion: 0.14
Nodes (12): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+4 more)

### Community 67 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 68 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 69 - "delete_assets.dart"
Cohesion: 0.14
Nodes (11): build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _ownershipWarning (+3 more)

### Community 70 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 71 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 72 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 73 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 74 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 75 - "bulkActionsProvider"
Cohesion: 0.22
Nodes (13): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, Vault, cleanupProvider (+5 more)

### Community 76 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 77 - "url_check_results_dialog.dart"
Cohesion: 0.15
Nodes (12): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, showUrlCheckResults (+4 more)

### Community 78 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 79 - "log_entry.dart"
Cohesion: 0.17
Nodes (9): level, LogEntry, LogLevel, message, timestamp, build, _copyToClipboard, entry (+1 more)

### Community 80 - "release_check.dart"
Cohesion: 0.17
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 81 - "backup_sort_and_filter_state.dart"
Cohesion: 0.17
Nodes (10): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromLabel, initial (+2 more)

### Community 82 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 83 - "sorted_search_test.dart"
Cohesion: 0.17
Nodes (8): build, container, main, _mod, mods, name, read, reads

### Community 84 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 85 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 86 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 87 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 89 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 90 - "cleanup.dart"
Cohesion: 0.18
Nodes (10): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+2 more)

### Community 91 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 92 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 93 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 94 - "asset_folder_worker_test.dart"
Cohesion: 0.18
Nodes (8): folder, main, port, _resolve, root, show, summarize, _urls

### Community 95 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 96 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.20
Nodes (7): _maxHeight, _maxWidth, PdfThumbnailRenderer, render, _render, _tail, _RecordingRenderer

### Community 97 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 98 - "log_notifier.dart"
Cohesion: 0.20
Nodes (8): _addEntry, addError, addInfo, addSuccess, addWarning, clear, LogNotifier, maxEntries

### Community 99 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 100 - "confirmation.dart"
Cohesion: 0.20
Nodes (7): checkboxValue, message, result, showConfirmDialog, showConfirmDialogWithCheckbox, showWarning, warningText

### Community 101 - "backup_catalog_test.dart"
Cohesion: 0.20
Nodes (8): add, addMod, backups, catalog, container, main, paths, root

### Community 103 - "Fake"
Cohesion: 0.22
Nodes (7): BackupCache, Storage, _Cache, _Storage, _Storage, _CountingMod, _SlowFile

### Community 104 - "main.dart"
Cohesion: 0.22
Nodes (6): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize

### Community 105 - "asset_index_state.dart"
Cohesion: 0.22
Nodes (8): assetBundles, audio, empty, images, models, ofType, pdf, withType

### Community 106 - "library_state.dart"
Cohesion: 0.22
Nodes (7): copyWith, loadWarnings, mods, savedObjects, saves, scanIncomplete, skippedPaths

### Community 107 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 109 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 111 - "asset_file_map_test.dart"
Cohesion: 0.25
Nodes (4): FolderNames, find, main, mapOf

### Community 112 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 113 - "import_backup.dart"
Cohesion: 0.25
Nodes (4): importBackupFromPath, importJson, _indexImport, ref

### Community 114 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 115 - "download_state.dart"
Cohesion: 0.25
Nodes (7): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 116 - "mod_audio_test.dart"
Cohesion: 0.29
Nodes (4): container, entry, file, main

### Community 117 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 118 - "log_panel.dart"
Cohesion: 0.33
Nodes (4): filteredLogProvider, build, height, LogPanel

### Community 119 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 121 - "log_providers.dart"
Cohesion: 0.33
Nodes (3): logs, lowerQuery, where

### Community 122 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 123 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 125 - "ExistingAssetsNotifier"
Cohesion: 0.50
Nodes (4): ExistingAssetsNotifier, ExistingAssetsListsState, _CannotBeSent, _AssetIndex

### Community 126 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1400 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1395 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1574 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **14 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `FlutterWindow`, `.MessageHandler`, `flutter_window.h`, `win32_window.cpp`, `Size`?**
  _High betweenness centrality (0.022) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1400 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.020833333333333332 - nodes in this community are weakly interconnected._
- **Why does `PostBackupDeletionEnum` connect `package:tts_mod_vault/src/library/mod.dart` to `bulk_actions_state.dart`?**
  _High betweenness centrality (0.021) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `modsProvider` to `directories.dart`, `directories_state.dart`, `settings_dialog.dart`?**
  _High betweenness centrality (0.018) - this node is a cross-community bridge._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.05226480836236934 - nodes in this community are weakly interconnected._
