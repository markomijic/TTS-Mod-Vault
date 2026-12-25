# Graph Report - TTS-Mod-Vault  (2026-12-25)

## Corpus Check
- 208 files · ~80,771 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2326 nodes · 4069 edges · 136 communities (121 shown, 15 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- library_isolates.dart
- package:hooks_riverpod/hooks_riverpod.dart
- backup_restore.dart
- sidebar.dart
- library_loader.dart
- settingsProvider
- storage.dart
- directories.dart
- package:material_ui/material_ui.dart
- asset_file_map.dart
- library_identity_test.dart
- download.dart
- package:tts_mod_vault/src/settings/settings_providers.dart
- bulk_actions.dart
- settings_dialog.dart
- folder_listing.dart
- HookConsumerWidget
- mod.dart
- package:path/path.dart
- library.dart
- selected_mod_view.dart
- existing_backups.dart
- backup_state.dart
- settings_state.dart
- ConsumerWidget
- actionInProgressProvider
- library_providers.dart
- my_application.cc
- backup_writer.dart
- help_dialog.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- select_directories_widget_test.dart
- asset_folder_worker.dart
- asset_index.dart
- graphify.py
- delete_assets.dart
- dart:io
- directories_state.dart
- workshop_install.dart
- startup_update.dart
- asset_folder_worker_test.dart
- modsProvider
- pdf_thumbnail.dart
- zip_central_directory_reader.dart
- AppDelegate
- asset_urls.dart
- download_validation_dialog.dart
- delete_assets_state.dart
- sort_and_filter_state.dart
- delete_assets_test.dart
- workshop_test.dart
- bulk_results.dart
- debug_console.dart
- StatelessWidget
- package:tts_mod_vault/src/assets/asset_type.dart
- dart:convert
- utils.cpp
- asset_lists.dart
- mods_page.dart
- backup_sort_and_filter_state.dart
- backup_lookup.dart
- bulkActionsProvider
- url_check_results_dialog.dart
- library_urls.dart
- download_by_id_result.dart
- Win32Window
- win32_window.cpp
- backup_cache.dart
- return
- bulk_actions_state.dart
- mod_update_result.dart
- selected_mod_actions_menu.dart
- app_localizations.dart
- backup_sort_and_filter.dart
- log_entry.dart
- release_check.dart
- String?
- pdf_thumbnail_test.dart
- sorted_search_test.dart
- custom_tooltip.dart
- Fake
- desktop_picker_test.dart
- .MessageHandler
- backup_thumbnail_test.dart
- url_replacement_preset.dart
- asset_name.dart
- cleanup.dart
- asset_deletion.dart
- existing_backup.dart
- existing_backups_state.dart
- desktop_picker.dart
- WindowClassRegistrar
- download_validation_result.dart
- FlutterWindow
- app_providers.dart
- bulk_update_results_dialog.dart
- library_state.dart
- log_notifier.dart
- editable_list.dart
- confirmation.dart
- .MessageHandler
- main.dart
- List
- files.dart
- dart:typed_data
- app.dart
- backup_filename.dart
- import_backup_state.dart
- app_localizations_en.dart
- mod_audio_test.dart
- cleanup_state.dart
- shared_asset_helpers.dart
- zip_asset_counter.dart
- log_panel.dart
- rename_old_backups_dialog.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- mod_url_check_result.dart
- log_providers.dart
- asset.dart
- AppLocalizations
- message_progress_indicator.dart
- links.dart
- section_header.dart
- Size
- theme.dart
- backup_status.dart
- url_help.dart
- _PresetEditorDialog
- SortAndFilterNotifier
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

## Communities (136 total, 15 thin omitted)

### Community 0 - "library_isolates.dart"
Cohesion: 0.02
Nodes (95): allAssets, assetKeys, assets, _assetUrlRegex, buffer, buildAssetListsFromUrls, bytes, chunkSize (+87 more)

### Community 1 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.08
Nodes (7): message, bulkActionLimited, selectedMod, mod, save, main, main

### Community 2 - "backup_restore.dart"
Cohesion: 0.04
Nodes (50): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, checked, directory, entries (+42 more)

### Community 3 - "sidebar.dart"
Cohesion: 0.06
Nodes (21): icon, isDisabled, isExpanded, label, onPressed, width, asset, cleanUpNotifier (+13 more)

### Community 4 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 5 - "settingsProvider"
Cohesion: 0.09
Nodes (37): build, SelectDirectoriesWidget, build, SplashPage, existingAssetListsProvider, BackupNotifier, createBackup, backupCacheProvider (+29 more)

### Community 6 - "storage.dart"
Cohesion: 0.05
Nodes (37): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteBackupsDir, deleteMod, deleteModsDir (+29 more)

### Community 7 - "directories.dart"
Cohesion: 0.06
Nodes (26): importBackupFromPath, importJson, _indexImport, ref, deleteMod, setAudioVisibility, _getDefaultTtsDirectory, getDirectoryByType (+18 more)

### Community 8 - "package:material_ui/material_ui.dart"
Cohesion: 0.07
Nodes (17): CHANGE, getChangelog, showChangelogDialog, result, showBackupConfirmDialog, PostBackupDeletionEnum, initialBehavior, title (+9 more)

### Community 9 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, AssetFileMap, _bytes, _candidate, containsKey, _current, empty (+24 more)

### Community 10 - "library_identity_test.dart"
Cohesion: 0.07
Nodes (26): _Directory, add, addMod, backups, catalog, container, main, paths (+18 more)

### Community 11 - "download.dart"
Cohesion: 0.06
Nodes (31): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, _checkUrl, dio, _domainCandidateResponds, downloadAllFiles (+23 more)

### Community 12 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.09
Nodes (18): BackupLocationChoice, mod, backup, BackupsGridCard, build, backup, _BackupCover, BackupsListItem (+10 more)

### Community 13 - "bulk_actions.dart"
Cohesion: 0.09
Nodes (32): backupProvider, useBackupSnackbar, backupAllMods, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+24 more)

### Community 14 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 15 - "folder_listing.dart"
Cohesion: 0.06
Nodes (28): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+20 more)

### Community 16 - "HookConsumerWidget"
Cohesion: 0.08
Nodes (31): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+23 more)

### Community 17 - "mod.dart"
Cohesion: 0.06
Nodes (30): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, createdAtTimestamp, dateTimeStamp (+22 more)

### Community 18 - "package:path/path.dart"
Cohesion: 0.08
Nodes (22): ref, resetMessage, _resolveSources, _runWriter, main, root, send, source (+14 more)

### Community 19 - "library.dart"
Cohesion: 0.06
Nodes (29): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetsByType, getCompleteMod, getModBackupStatus, _getModWithBackup (+21 more)

### Community 20 - "selected_mod_view.dart"
Cohesion: 0.08
Nodes (22): Asset, AssetTypeEnum, asset, type, asset, _AssetItem, assets, assetType (+14 more)

### Community 21 - "existing_backups.dart"
Cohesion: 0.07
Nodes (23): backupSortAndFilter, backupsSearchQueryProvider, catalog, entries, existingBackups, filtered, forceJsonName, _matchedBackupsProvider (+15 more)

### Community 22 - "backup_state.dart"
Cohesion: 0.07
Nodes (29): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupStatusEnum, cancelled (+21 more)

### Community 23 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 24 - "ConsumerWidget"
Cohesion: 0.08
Nodes (16): filteredBackupsProvider, BackupsPage, _BackupsTitle, build, BackupsView, build, DownloadProgressBar, UrlCheckProgressBar (+8 more)

### Community 25 - "actionInProgressProvider"
Cohesion: 0.12
Nodes (27): actionInProgressProvider, backupSortAndFilterProvider, _publish, BackupFilterButton, build, BackupSortButton, build, BulkActionsMenu (+19 more)

### Community 26 - "library_providers.dart"
Cohesion: 0.08
Nodes (23): compare, data, list, map, _ModOrder, _modOrderProvider, modsByPath, modsState (+15 more)

### Community 27 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 28 - "backup_writer.dart"
Cohesion: 0.08
Nodes (21): base, checkSource, close, closeSync, _DeferredContent, getStream, input, _Job (+13 more)

### Community 29 - "help_dialog.dart"
Cohesion: 0.09
Nodes (15): build, _HelpListTile, icon, onTap, showHelpDialog, title, build, HelpMenu (+7 more)

### Community 30 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 31 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 32 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (17): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+9 more)

### Community 33 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (21): add, AssetFolderResult, AssetFolderWorker, cancel, _cancelled, _countAssets, existing, _fail (+13 more)

### Community 34 - "asset_index.dart"
Cohesion: 0.09
Nodes (22): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+14 more)

### Community 35 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 36 - "delete_assets.dart"
Cohesion: 0.10
Nodes (15): FolderNames, build, _delete, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic (+7 more)

### Community 37 - "dart:io"
Cohesion: 0.12
Nodes (11): build, path, main, read, root, header, left, main (+3 more)

### Community 38 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 39 - "workshop_install.dart"
Cohesion: 0.10
Nodes (15): bytes, _convert, decodedData, _detailsUrl, entries, error, InstallResult, InstallStatus (+7 more)

### Community 40 - "startup_update.dart"
Cohesion: 0.15
Nodes (18): selectedPageProvider, build, Sidebar, build, ToolsMenu, build, _checkingManually, child (+10 more)

### Community 41 - "asset_folder_worker_test.dart"
Cohesion: 0.11
Nodes (9): find, folder, main, port, _resolve, root, show, summarize (+1 more)

### Community 42 - "modsProvider"
Cohesion: 0.19
Nodes (17): CleanupNotifier, startCleanup, DeleteAssetsNotifier, getModsSharingAsset, _plan, DeleteAssetsState, ExistingBackupsStateNotifier, ImportBackupNotifier (+9 more)

### Community 43 - "pdf_thumbnail.dart"
Cohesion: 0.11
Nodes (15): asset, build, cancel, _cancelled, fileName, icon, iconColor, label (+7 more)

### Community 44 - "zip_central_directory_reader.dart"
Cohesion: 0.11
Nodes (18): centralDirOffset, _centralDirSignature, centralDirSize, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize, eocdPosition, _eocdSignature (+10 more)

### Community 45 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 46 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 47 - "download_validation_dialog.dart"
Cohesion: 0.12
Nodes (15): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+7 more)

### Community 48 - "delete_assets_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, currentFile, DeleteAssetsStatusEnum, errorMessage, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo (+8 more)

### Community 49 - "sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (16): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+8 more)

### Community 50 - "delete_assets_test.dart"
Cohesion: 0.12
Nodes (15): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+7 more)

### Community 51 - "workshop_test.dart"
Cohesion: 0.12
Nodes (15): adapter, container, dio, fields, fileStatus, main, metadataStatus, mod (+7 more)

### Community 52 - "bulk_results.dart"
Cohesion: 0.14
Nodes (8): BulkResult, navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results, main

### Community 53 - "debug_console.dart"
Cohesion: 0.14
Nodes (10): build, createState, DebugConsole, _DebugConsoleState, dispose, height, initState, _logs (+2 more)

### Community 54 - "StatelessWidget"
Cohesion: 0.13
Nodes (13): _GradientDivider, _SidebarItem, build, HelpTooltip, _PlaceholderTile, _ResultHeading, _MissingFilesButton, _OpenImagesViewerButton (+5 more)

### Community 55 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.13
Nodes (10): filePath, getExtensionByType, assetBundles, audio, empty, images, models, ofType (+2 more)

### Community 56 - "dart:convert"
Cohesion: 0.14
Nodes (7): _maxHeight, _maxWidth, render, _render, _tail, compare, main

### Community 57 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 58 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 59 - "mods_page.dart"
Cohesion: 0.15
Nodes (3): initialModsDirExists, initialSavesDirExists, ModsPage

### Community 60 - "backup_sort_and_filter_state.dart"
Cohesion: 0.14
Nodes (12): BackupSortAndFilterNotifier, backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses (+4 more)

### Community 61 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 62 - "bulkActionsProvider"
Cohesion: 0.18
Nodes (11): bulkActionsProvider, build, _BulkActionsDropDownButton, build, BulkActionsProgressBar, filteredModsProvider, selectedModsListProvider, build (+3 more)

### Community 63 - "url_check_results_dialog.dart"
Cohesion: 0.14
Nodes (13): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+5 more)

### Community 64 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 65 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 66 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 67 - "win32_window.cpp"
Cohesion: 0.19
Nodes (4): Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 68 - "backup_cache.dart"
Cohesion: 0.15
Nodes (10): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, pruneStaleEntries (+2 more)

### Community 69 - "return"
Cohesion: 0.17
Nodes (4): dio, dioProvider, dio, main

### Community 70 - "bulk_actions_state.dart"
Cohesion: 0.15
Nodes (11): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, label (+3 more)

### Community 71 - "mod_update_result.dart"
Cohesion: 0.15
Nodes (12): DownloadModUpdatesResult, errorMessage, failCount, modId, modName, ModUpdateResult, ModUpdateStatus, results (+4 more)

### Community 72 - "selected_mod_actions_menu.dart"
Cohesion: 0.15
Nodes (11): allMods, hasSharedAssets, includeShared, modEntries, modNameMap, modToAssets, result, selectedMod (+3 more)

### Community 73 - "app_localizations.dart"
Cohesion: 0.17
Nodes (9): appTitle, delegate, isSupported, load, localeName, localizationsDelegates, lookupAppLocalizations, shouldReload (+1 more)

### Community 74 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, ref, removeFilteredFolder, removeFilteredMatchStatus, resetState (+2 more)

### Community 75 - "log_entry.dart"
Cohesion: 0.17
Nodes (9): level, LogEntry, LogLevel, message, timestamp, build, _copyToClipboard, entry (+1 more)

### Community 76 - "release_check.dart"
Cohesion: 0.17
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 77 - "String?"
Cohesion: 0.17
Nodes (8): UpdateChecks, cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, progress, statusMessage

### Community 78 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 79 - "sorted_search_test.dart"
Cohesion: 0.17
Nodes (8): build, container, main, _mod, mods, name, read, reads

### Community 80 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 81 - "Fake"
Cohesion: 0.18
Nodes (9): PdfThumbnailRenderer, BackupCache, Storage, _Cache, _Storage, _RecordingRenderer, _Storage, _CountingMod (+1 more)

### Community 82 - "desktop_picker_test.dart"
Cohesion: 0.18
Nodes (7): _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 84 - "backup_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover

### Community 85 - "url_replacement_preset.dart"
Cohesion: 0.18
Nodes (9): copyWith, fromJson, hashCode, label, newUrl, oldUrl, operator, toJson (+1 more)

### Community 86 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 87 - "cleanup.dart"
Cohesion: 0.18
Nodes (10): assetType, _deleteFiles, directoryPath, DirectoryProcessData, executeDelete, filesToDelete, processDirectoryInIsolate, ref (+2 more)

### Community 88 - "asset_deletion.dart"
Cohesion: 0.18
Nodes (10): counts, deleted, deletePlannedAssets, details, exclusive, owners, planAssetDeletion, seen (+2 more)

### Community 89 - "existing_backup.dart"
Cohesion: 0.18
Nodes (10): copyWith, ExistingBackup, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath (+2 more)

### Community 90 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 91 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 92 - "WindowClassRegistrar"
Cohesion: 0.18
Nodes (4): Win32Window::Destroy(), WindowClassRegistrar, class_registered_, instance_

### Community 93 - "download_validation_result.dart"
Cohesion: 0.20
Nodes (8): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, unreachableDomains

### Community 94 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 95 - "app_providers.dart"
Cohesion: 0.20
Nodes (9): AppPage, backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, modsAsyncValue (+1 more)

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

### Community 102 - "main.dart"
Cohesion: 0.22
Nodes (6): _configurePdfiumModulePath, initFlutter, macOsDir, main, pdfium, pdfrxInitialize

### Community 103 - "List"
Cohesion: 0.22
Nodes (5): label, subtypes, backups, BackupsList, build

### Community 104 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 106 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 108 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 109 - "import_backup_state.dart"
Cohesion: 0.25
Nodes (7): cancelled, copyWith, currentCount, failedPaths, ImportBackupState, totalCount, unindexedPath

### Community 111 - "mod_audio_test.dart"
Cohesion: 0.29
Nodes (4): container, entry, file, main

### Community 112 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 113 - "shared_asset_helpers.dart"
Cohesion: 0.29
Nodes (6): buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 114 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 115 - "log_panel.dart"
Cohesion: 0.33
Nodes (4): filteredLogProvider, build, height, LogPanel

### Community 116 - "rename_old_backups_dialog.dart"
Cohesion: 0.33
Nodes (5): fixed, fixFilename, index, original, RenameData

### Community 117 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.33
Nodes (3): backups, BackupsGrid, build

### Community 118 - "mod_url_check_result.dart"
Cohesion: 0.33
Nodes (5): cancelled, invalidUrls, modName, ModUrlCheckResult, unreachableDomains

### Community 119 - "log_providers.dart"
Cohesion: 0.33
Nodes (3): logs, lowerQuery, where

### Community 120 - "asset.dart"
Cohesion: 0.40
Nodes (4): type, fileExists, filePath, url

### Community 121 - "AppLocalizations"
Cohesion: 0.40
Nodes (4): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of

### Community 123 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 124 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 125 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 126 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **1408 isolated node(s):** `macOsDir`, `pdfium`, `main`, `initFlutter`, `pdfrxInitialize` (+1403 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1582 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **15 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `win32_window.cpp`, `.MessageHandler`, `flutter_window.h`, `Size`, `WindowClassRegistrar`, `FlutterWindow`?**
  _High betweenness centrality (0.050) - this node is a cross-community bridge._
- **What connects `macOsDir`, `pdfium`, `main` to the rest of the system?**
  _1408 weakly-connected nodes found - possible missing edges._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.020833333333333332 - nodes in this community are weakly interconnected._
- **Why does `PostBackupDeletionEnum` connect `package:material_ui/material_ui.dart` to `package:tts_mod_vault/src/settings/settings_providers.dart`, `bulk_actions_state.dart`?**
  _High betweenness centrality (0.021) - this node is a cross-community bridge._
- **Should `package:hooks_riverpod/hooks_riverpod.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.08176100628930817 - nodes in this community are weakly interconnected._
- **Why does `FlutterWindow` connect `FlutterWindow` to `flutter_window.h`, `Win32Window`, `.MessageHandler`?**
  _High betweenness centrality (0.018) - this node is a cross-community bridge._
- **Should `backup_restore.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.03773584905660377 - nodes in this community are weakly interconnected._
