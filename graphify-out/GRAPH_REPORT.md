# Graph Report - TTS-Mod-Vault  (2026-12-27)

## Corpus Check
- 246 files · ~139,642 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4509 nodes · 6968 edges · 150 communities (140 shown, 10 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- existing_backups.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- backup_restore.dart
- package:hooks_riverpod/hooks_riverpod.dart
- json_file.dart
- dart:io
- library_loader.dart
- select_directories_widget_test.dart
- bulk_actions.dart
- backup_actions.dart
- download.dart
- settingsProvider
- package:tts_mod_vault/src/localization/app_text.dart
- library_providers.dart
- delete_assets.dart
- data_folder_test.dart
- restore_test.dart
- bulk_backup_test.dart
- selected_backup_view.dart
- storage.dart
- mod.dart
- modsProvider
- library_identity_test.dart
- actionInProgressProvider
- asset_file_map.dart
- settings_dialog.dart
- backup_state.dart
- transfer.dart
- library.dart
- package:flutter_test/flutter_test.dart
- settings_state.dart
- package:tts_mod_vault/src/library/mod.dart
- HookConsumerWidget
- backup_writer.dart
- backup_target.dart
- log_test.dart
- log_entry.dart
- my_application.cc
- zip_central_directory_reader.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- win32_window.cpp
- asset_index.dart
- workshop_test.dart
- startup_update.dart
- mods_grid_card.dart
- selected_mod_view.dart
- graphify.py
- asset_folder_worker.dart
- data_folder.dart
- backup_providers.dart
- backups_section_test.dart
- single_backup_dialog_test.dart
- sort_and_filter_state.dart
- backup_thumbnail_test.dart
- hidden_entries.dart
- directories_state.dart
- workshop_install.dart
- mods_page.dart
- log_panel.dart
- AppDelegate
- download_validation_dialog.dart
- log.dart
- log_panel_test.dart
- asset_urls.dart
- StatelessWidget
- package:flutter_hooks/flutter_hooks.dart
- bulk_actions_state.dart
- url_changes_test.dart
- pdf_thumbnail.dart
- log_file.dart
- backup_sort_and_filter_state.dart
- library_section.dart
- log_panel_state.dart
- backup_cache.dart
- asset_folder_worker_test.dart
- download_dialogs_test.dart
- download_rules.dart
- url_check_results_dialog.dart
- utils.cpp
- pdf_thumbnail_renderer.dart
- asset_lists.dart
- pdf_thumbnail_test.dart
- backup_lookup.dart
- library_urls.dart
- mods_grid.dart
- directories.dart
- confirmation.dart
- download_by_id_result.dart
- Win32Window
- import_backups_dialog.dart
- error_message.dart
- String?
- delete_assets_state.dart
- sidebar.dart
- release_check.dart
- asset_index_state.dart
- List
- String get
- bulk_url_check_results_dialog.dart
- library_fixture.dart
- download_validation_result.dart
- dart:typed_data
- custom_tooltip.dart
- int get
- .MessageHandler
- app_providers.dart
- asset_name.dart
- mod_update_result.dart
- bulk_results.dart
- desktop_picker.dart
- backup_sort_and_filter.dart
- FlutterWindow
- existing_backup.dart
- existing_backups_state.dart
- bulk_update_results_dialog.dart
- Map
- log_entry_row.dart
- editable_list.dart
- .MessageHandler
- asset_extension.dart
- backup_contents.dart
- download_state.dart
- url_replacement_preset.dart
- files.dart
- dart:isolate
- backup_filename.dart
- bulkActionsProvider
- AppLocalizations
- package:tts_mod_vault/src/assets/asset_urls.dart
- cleanup_state.dart
- zip_asset_counter.dart
- backups_grid.dart
- mod_url_check_result.dart
- backup_status.dart
- formatting.dart
- message_progress_indicator.dart
- links.dart
- asset_extension_test.dart
- Size
- BulkBackupPlan
- return
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh
- SendPort

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 60 edges
2. `actionInProgressProvider` - 45 edges
3. `settingsProvider` - 42 edges
4. `directoriesProvider` - 40 edges
5. `logProvider` - 39 edges
6. `selectedModTypeProvider` - 34 edges
7. `Win32Window` - 26 edges
8. `downloadProvider` - 21 edges
9. `ModsStateNotifier` - 21 edges
10. `libraryUrlsProvider` - 21 edges

## Surprising Connections (you probably didn't know these)
- `_Downloads` --inherits--> `DownloadNotifier`  [EXTRACTED]
  test/downloads/download_dialogs_test.dart → lib/src/downloads/download.dart
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/assets/asset_index.dart
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/assets/asset_index.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/library/library.dart

## Import Cycles
- None detected.

## Communities (150 total, 10 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (764): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+756 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (757): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+749 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (128): allAssets, assetKeys, AssetRenamer, assets, _assetUrlRegex, _asShown, before, buffer (+120 more)

### Community 3 - "existing_backups.dart"
Cohesion: 0.04
Nodes (42): build, Vault, cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure (+34 more)

### Community 4 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.04
Nodes (44): Asset, AssetTypeEnum, counts, deleted, deletePlannedAssets, details, exclusive, owners (+36 more)

### Community 5 - "backup_restore.dart"
Cohesion: 0.04
Nodes (54): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, backupName, checked, cover (+46 more)

### Community 6 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.08
Nodes (10): initialModsDirExists, initialSavesDirExists, darkTheme, selectedMod, showUpdateUrlsDialog, ClickablePopupMenuItem, showSnackBar, snackBar (+2 more)

### Community 7 - "json_file.dart"
Cohesion: 0.05
Nodes (40): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+32 more)

### Community 8 - "dart:io"
Cohesion: 0.05
Nodes (28): failureReason, dio, main, main, adapter, addMod, asked, container (+20 more)

### Community 9 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 10 - "select_directories_widget_test.dart"
Cohesion: 0.05
Nodes (25): _BrokenPicker, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage (+17 more)

### Community 11 - "bulk_actions.dart"
Cohesion: 0.07
Nodes (40): backupProvider, backupAllMods, _backupFilename, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll, _cancelDownloadAll (+32 more)

### Community 12 - "backup_actions.dart"
Cohesion: 0.05
Nodes (37): _askHowToImport, choiceFor, chosen, confirmed, container, context, _delete, deleteAllBackups (+29 more)

### Community 13 - "download.dart"
Cohesion: 0.05
Nodes (37): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, checkUrl, _checkUrl, _coverFrom, _coverInWorker (+29 more)

### Community 14 - "settingsProvider"
Cohesion: 0.10
Nodes (37): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+29 more)

### Community 15 - "package:tts_mod_vault/src/localization/app_text.dart"
Cohesion: 0.11
Nodes (7): CHANGE, getChangelog, showChangelogDialog, asset, showBackupContextMenu, showDownloadResultsDialog, save

### Community 16 - "library_providers.dart"
Cohesion: 0.06
Nodes (35): build, _BulkActionsDropDownButton, BulkActionsMenu, compare, data, filteredModsProvider, list, map (+27 more)

### Community 17 - "delete_assets.dart"
Cohesion: 0.07
Nodes (34): _both, build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic, _hidden (+26 more)

### Community 18 - "data_folder_test.dart"
Cohesion: 0.06
Nodes (29): DataFolder, checkDocuments, documents, folder, _name, supportFolder, usualDataFolder, emptyError (+21 more)

### Community 19 - "restore_test.dart"
Cohesion: 0.06
Nodes (24): backup, main, write, main, root, send, source, target (+16 more)

### Community 20 - "bulk_backup_test.dart"
Cohesion: 0.06
Nodes (23): main, addBackup, addMod, addSavedObject, backups, container, load, main (+15 more)

### Community 21 - "selected_backup_view.dart"
Cohesion: 0.06
Nodes (25): ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backup, backups, BackupsList, build (+17 more)

### Community 22 - "storage.dart"
Cohesion: 0.05
Nodes (36): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteMod, deleteModInvalidUrls, _entryMigrationKey (+28 more)

### Community 23 - "mod.dart"
Cohesion: 0.06
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 24 - "modsProvider"
Cohesion: 0.10
Nodes (34): existingAssetListsProvider, CleanupNotifier, startCleanup, DeleteAssetsNotifier, getModsSharingAsset, _plan, BackupSortAndFilterNotifier, ImportBackupNotifier (+26 more)

### Community 25 - "library_identity_test.dart"
Cohesion: 0.06
Nodes (29): BackupCache, Storage, _Storage, _Cache, _Directory, _Storage, _FullDisk, byPath (+21 more)

### Community 26 - "actionInProgressProvider"
Cohesion: 0.10
Nodes (31): actionInProgressProvider, backupSortAndFilterProvider, filteredBackupsProvider, matchedBackupsProvider, _publish, BackupBulkActionsMenu, build, BackupFilterButton (+23 more)

### Community 27 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 28 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+20 more)

### Community 29 - "backup_state.dart"
Cohesion: 0.06
Nodes (31): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+23 more)

### Community 30 - "transfer.dart"
Cohesion: 0.06
Nodes (29): attempt, cancelToken, canContinue, _continues, downloadToFile, downloadToMemory, _first, furthest (+21 more)

### Community 31 - "library.dart"
Cohesion: 0.06
Nodes (28): addSingleMod, build, _findAffectedModsStatic, getAllMods, _getAssetsByType, getCompleteMod, getModBackupStatus, _getModWithBackup (+20 more)

### Community 32 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.08
Nodes (20): main, open, putAll, root, add, addMod, backups, catalog (+12 more)

### Community 33 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 34 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.10
Nodes (17): bulkActionLimited, backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images (+9 more)

### Community 35 - "HookConsumerWidget"
Cohesion: 0.10
Nodes (21): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+13 more)

### Community 36 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 37 - "backup_target.dart"
Cohesion: 0.07
Nodes (26): add, _entries, entryOf, file, _fileIdentity, FileVersion, _folded, folder (+18 more)

### Community 38 - "log_test.dart"
Cohesion: 0.08
Nodes (17): entries, folder, levels, query, text, color, icon, backups (+9 more)

### Community 39 - "log_entry.dart"
Cohesion: 0.08
Nodes (22): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+14 more)

### Community 40 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 41 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 42 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 43 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 44 - "win32_window.cpp"
Cohesion: 0.11
Nodes (8): Win32Window::Destroy(), Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 45 - "asset_index.dart"
Cohesion: 0.09
Nodes (23): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+15 more)

### Community 46 - "workshop_test.dart"
Cohesion: 0.09
Nodes (18): FixtureAdapter, adapter, container, dio, endless, fields, fileBytes, fileStatus (+10 more)

### Community 47 - "startup_update.dart"
Cohesion: 0.09
Nodes (15): build, _HelpListTile, icon, onTap, showHelpDialog, title, _checkingManually, child (+7 more)

### Community 48 - "mods_grid_card.dart"
Cohesion: 0.11
Nodes (11): build, backups, isHidden, path, selection, true, mod, mod (+3 more)

### Community 49 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+7 more)

### Community 50 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 51 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (20): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, failure (+12 more)

### Community 52 - "data_folder.dart"
Cohesion: 0.10
Nodes (19): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataInUse, _expectSame (+11 more)

### Community 53 - "backup_providers.dart"
Cohesion: 0.10
Nodes (17): backupContentsProvider, backupSortAndFilter, BackupVersion, byPath, catalog, entries, existingBackups, filtered (+9 more)

### Community 54 - "backups_section_test.dart"
Cohesion: 0.10
Nodes (18): isHidden, mod, modToRevealProvider, true, backupFile, card, container, finishAction (+10 more)

### Community 55 - "single_backup_dialog_test.dart"
Cohesion: 0.10
Nodes (15): addArchive, backUp, main, mod, question, root, target, build (+7 more)

### Community 56 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (18): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+10 more)

### Community 57 - "backup_thumbnail_test.dart"
Cohesion: 0.11
Nodes (12): build, GridCover, path, bytes, decodedSize, image, main, picture (+4 more)

### Community 58 - "hidden_entries.dart"
Cohesion: 0.10
Nodes (19): bytes, _Folder, forget, HiddenScan, _kept, kinds, names, read (+11 more)

### Community 59 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 60 - "workshop_install.dart"
Cohesion: 0.10
Nodes (17): _convertInWorker, convertWorkshopData, decodedData, _detailsUrl, _download, entries, error, InstallResult (+9 more)

### Community 62 - "log_panel.dart"
Cohesion: 0.11
Nodes (15): child, count, icon, isOn, isOpen, level, onDone, onDrag (+7 more)

### Community 63 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 64 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 65 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 66 - "log_panel_test.dart"
Cohesion: 0.12
Nodes (12): App, build, container, log, main, mods, named, open (+4 more)

### Community 67 - "asset_urls.dart"
Cohesion: 0.11
Nodes (17): assetTypeOfKey, EntryUrls, isNext, name, of, packAssetUrls, packed, quote (+9 more)

### Community 68 - "StatelessWidget"
Cohesion: 0.11
Nodes (16): HelpTooltip, _FileFilters, _FileRow, _GroupHeader, _Message, _Title, _MissingFilesButton, _OpenImagesViewerButton (+8 more)

### Community 69 - "package:flutter_hooks/flutter_hooks.dart"
Cohesion: 0.14
Nodes (11): BackupLocationChoice, confirmed, _confirmReplacing, mod, PostBackupDeletionEnum, initialBehavior, title, build (+3 more)

### Community 70 - "bulk_actions_state.dart"
Cohesion: 0.11
Nodes (14): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+6 more)

### Community 71 - "url_changes_test.dart"
Cohesion: 0.12
Nodes (13): cleanup, fixture, hidden, main, shown, unused, fixture, from (+5 more)

### Community 72 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (13): asset, build, cancel, _cancelled, fileName, PdfThumbnail, _PlaceholderTile, renderer (+5 more)

### Community 73 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 74 - "backup_sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (13): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName (+5 more)

### Community 75 - "library_section.dart"
Cohesion: 0.16
Nodes (15): backupsSearchQueryProvider, selectedBackupPathsProvider, BackupsGridCard, build, BackupsListItem, build, backupToRevealProvider, onBackupPointerDown (+7 more)

### Community 76 - "log_panel_state.dart"
Cohesion: 0.13
Nodes (14): copyWith, height, isOpen, levels, LogPanelNotifier, LogPanelState, maxHeight, minHeight (+6 more)

### Community 77 - "backup_cache.dart"
Cohesion: 0.13
Nodes (11): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, _maxKeyBytes (+3 more)

### Community 78 - "asset_folder_worker_test.dart"
Cohesion: 0.13
Nodes (11): AssetFolderWorker, find, folder, main, port, Extension on AssetFolderWorker, _resolve, root (+3 more)

### Community 79 - "download_dialogs_test.dart"
Cohesion: 0.14
Nodes (9): dioProvider, cancelAllDownloads, cancels, check, checkAllModAndSaveDomains, _Downloads, main, show (+1 more)

### Community 80 - "download_rules.dart"
Cohesion: 0.13
Nodes (14): hasByteOrderMark, host, _hostOf, _htmlTag, isExcludedDomain, isRetryableDownloadError, isWebPage, map (+6 more)

### Community 81 - "url_check_results_dialog.dart"
Cohesion: 0.13
Nodes (14): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+6 more)

### Community 82 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 83 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.14
Nodes (9): bundledPdfiumPath, contents, setUpPdfium, _maxHeight, _maxWidth, _ready, render, _render (+1 more)

### Community 84 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 85 - "pdf_thumbnail_test.dart"
Cohesion: 0.15
Nodes (10): PdfThumbnailRenderer, dispose, disposed, _Document, heights, main, _page, readPages (+2 more)

### Community 86 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 87 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 88 - "mods_grid.dart"
Cohesion: 0.15
Nodes (8): build, crossAxisCount, _Grid, mods, ModsGrid, build, mods, ModsList

### Community 89 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 90 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 91 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 92 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 93 - "import_backups_dialog.dart"
Cohesion: 0.15
Nodes (10): ask, build, hasOthers, ImportBackupsDialog, importedCount, ImportOptions, label, NewerFiles (+2 more)

### Community 94 - "error_message.dart"
Cohesion: 0.15
Nodes (10): build, DataFolderError, _describe, error, onRetry, onStartWithout, build, e (+2 more)

### Community 95 - "String?"
Cohesion: 0.15
Nodes (10): UpdateChecks, type, fileExists, filePath, url, cancelled, copyWith, failedPaths (+2 more)

### Community 96 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 97 - "sidebar.dart"
Cohesion: 0.17
Nodes (8): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width

### Community 98 - "release_check.dart"
Cohesion: 0.17
Nodes (8): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, _releaseVersion, version, versionFromTag

### Community 99 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (9): AssetFileMap, assetBundles, audio, empty, images, models, ofType, pdf (+1 more)

### Community 100 - "List"
Cohesion: 0.17
Nodes (8): fileLabel, folderName, label, subtypes, build, child, LibraryColumn, toolbar

### Community 101 - "String get"
Cohesion: 0.17
Nodes (9): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts, updateUrlsHelp (+1 more)

### Community 102 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 103 - "library_fixture.dart"
Cohesion: 0.17
Nodes (10): addImage, container, create, entry, file, image, library, load (+2 more)

### Community 104 - "download_validation_result.dart"
Cohesion: 0.18
Nodes (9): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, uncheckedUrls (+1 more)

### Community 105 - "dart:typed_data"
Cohesion: 0.18
Nodes (6): compare, main, close, closed, fetch, requests

### Community 106 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 107 - "int get"
Cohesion: 0.18
Nodes (7): _BackupCover, _change, _changes, coverChanged, CoverImage, hashCode, operator

### Community 109 - "app_providers.dart"
Cohesion: 0.18
Nodes (9): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, isChangingEntry, modsAsyncValue (+1 more)

### Community 110 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 111 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 112 - "bulk_results.dart"
Cohesion: 0.18
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 113 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 114 - "backup_sort_and_filter.dart"
Cohesion: 0.20
Nodes (8): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption

### Community 115 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 117 - "existing_backup.dart"
Cohesion: 0.20
Nodes (9): copyWith, filename, filepath, fileSize, fileSizeMB, lastModifiedTimestamp, matchingModFilepath, parentFolderName (+1 more)

### Community 118 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 119 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 120 - "Map"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 121 - "log_entry_row.dart"
Cohesion: 0.20
Nodes (8): LogEntry, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod, onToggle

### Community 122 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 124 - "asset_extension.dart"
Cohesion: 0.22
Nodes (7): any, brand, filePath, getExtensionByType, _mediaExtension, start, videos

### Community 125 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): BackupFile, entries, name, parts, readBackupContents, size, type, _typeOf

### Community 126 - "download_state.dart"
Cohesion: 0.22
Nodes (8): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, isDownloadingMods, progress, statusMessage

### Community 127 - "url_replacement_preset.dart"
Cohesion: 0.22
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 128 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 129 - "dart:isolate"
Cohesion: 0.25
Nodes (6): AssetUsers, find, _find, update, usedByOthers, _users

### Community 130 - "backup_filename.dart"
Cohesion: 0.25
Nodes (7): forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, nameAsNumber, sanitized, sanitizeFileName, trim

### Community 131 - "bulkActionsProvider"
Cohesion: 0.29
Nodes (8): deleteBackup, bulkActionsProvider, build, BulkActionsProgressBar, HiddenEntries, selectedModsListProvider, build, MultiSelectView

### Community 132 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 133 - "package:tts_mod_vault/src/assets/asset_urls.dart"
Cohesion: 0.29
Nodes (4): FolderNames, find, main, mapOf

### Community 134 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 135 - "zip_asset_counter.dart"
Cohesion: 0.29
Nodes (4): _assetFolderPrefixes, countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 136 - "backups_grid.dart"
Cohesion: 0.29
Nodes (5): backups, BackupsGrid, build, crossAxisCount, _Grid

### Community 137 - "mod_url_check_result.dart"
Cohesion: 0.29
Nodes (6): cancelled, invalidUrls, modName, ModUrlCheckResult, uncheckedUrls, unreachableDomains

### Community 138 - "backup_status.dart"
Cohesion: 0.33
Nodes (4): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup

### Community 139 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 140 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 141 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 143 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

### Community 144 - "BulkBackupPlan"
Cohesion: 0.67
Nodes (3): BulkBackupPlan, KeepBackup, WriteBackup

## Knowledge Gaps
- **3418 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3413 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3598 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **10 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `win32_window.cpp`, `Size`, `FlutterWindow`, `flutter_window.h`, `.MessageHandler`?**
  _High betweenness centrality (0.025) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3418 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002607561929595828 - nodes in this community are weakly interconnected._
- **Why does `Size` connect `Size` to `Win32Window`, `win32_window.cpp`?**
  _High betweenness centrality (0.011) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002635046113306983 - nodes in this community are weakly interconnected._
- **Why does `FlutterWindow` connect `FlutterWindow` to `.MessageHandler`, `flutter_window.h`, `Win32Window`?**
  _High betweenness centrality (0.006) - this node is a cross-community bridge._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.015503875968992248 - nodes in this community are weakly interconnected._
