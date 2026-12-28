# Graph Report - TTS-Mod-Vault  (2026-12-28)

## Corpus Check
- 250 files · ~145,186 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4613 nodes · 7125 edges · 151 communities (143 shown, 8 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- library.dart
- package:hooks_riverpod/hooks_riverpod.dart
- package:flutter_test/flutter_test.dart
- selected_mod_view.dart
- backup_restore.dart
- package:tts_mod_vault/src/library/mod.dart
- package:path/path.dart
- backups_section_test.dart
- dart:ui
- actionInProgressProvider
- transfer.dart
- library_identity_test.dart
- library_loader.dart
- download_failures_test.dart
- HookConsumerWidget
- backup_actions.dart
- download.dart
- log_test.dart
- bulk_actions.dart
- storage.dart
- dart:convert
- mod.dart
- backup_target.dart
- library_providers.dart
- settings_dialog.dart
- asset_file_map.dart
- backup_state.dart
- startup_update.dart
- settings_state.dart
- data_folder_error_test.dart
- modsProvider
- backup_writer.dart
- log_panel.dart
- json_file.dart
- my_application.cc
- zip_central_directory_reader.dart
- package:tts_mod_vault/src/settings/settings_providers.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- url_changes_test.dart
- log_entry.dart
- asset_folder_worker.dart
- asset_index.dart
- select_directories_widget_test.dart
- data_folder.dart
- graphify.py
- dart:io
- existing_backups.dart
- asset_folder_worker_test.dart
- asset_urls.dart
- backup_providers.dart
- workshop_test.dart
- unicode.dart
- delete_assets.dart
- mods_page.dart
- hidden_entries.dart
- directories_state.dart
- workshop_install.dart
- sort_and_filter_state.dart
- folder_listing.dart
- AppDelegate
- download_validation_dialog.dart
- bulk_actions_state.dart
- delete_assets_test.dart
- created_time.dart
- pdf_thumbnail.dart
- backup_filename.dart
- download_dialogs_test.dart
- bulk_backup_test.dart
- bulk_failure_test.dart
- backup_cache.dart
- log.dart
- backup_sort_and_filter_state.dart
- StatelessWidget
- download_rules.dart
- settings_test.dart
- utils.cpp
- asset_lists.dart
- release_check.dart
- asset_deletion.dart
- backup_lookup.dart
- library_urls.dart
- log_panel_state.dart
- directories.dart
- confirmation.dart
- download_by_id_result.dart
- Win32Window
- data_folder_test.dart
- win32_window.cpp
- Fake
- import_backups_dialog.dart
- delete_assets_state.dart
- List
- backup_sort_and_filter.dart
- String?
- desktop_picker_test.dart
- asset_index_state.dart
- existing_backup.dart
- bulk_url_check_results_dialog.dart
- library_fixture.dart
- pdf_thumbnail_test.dart
- download_validation_result.dart
- int get
- .MessageHandler
- app_providers.dart
- asset_name.dart
- existing_backups_state.dart
- mod_update_result.dart
- bulk_results.dart
- desktop_picker.dart
- single_backup_dialog_test.dart
- WindowClassRegistrar
- FlutterWindow
- selectedModProvider
- String get
- bulk_update_results_dialog.dart
- Map
- log_entry_row.dart
- editable_list.dart
- sorted_search_test.dart
- .MessageHandler
- dart:isolate
- asset_extension.dart
- backup_contents.dart
- download_state.dart
- url_replacement_preset.dart
- files.dart
- package:tts_mod_vault/src/logging/log_entry.dart
- shared_asset_helpers.dart
- bulkActionsProvider
- AppLocalizations
- log_providers.dart
- cleanup_state.dart
- mod_url_check_result.dart
- zip_asset_counter.dart
- formatting.dart
- snack_bar.dart
- bundled_pdfium.dart
- message_progress_indicator.dart
- links.dart
- section_header.dart
- asset_extension_test.dart
- Size
- theme.dart
- BulkBackupPlan
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 60 edges
2. `actionInProgressProvider` - 45 edges
3. `logProvider` - 42 edges
4. `settingsProvider` - 42 edges
5. `directoriesProvider` - 40 edges
6. `selectedModTypeProvider` - 36 edges
7. `Win32Window` - 26 edges
8. `libraryUrlsProvider` - 23 edges
9. `ModsStateNotifier` - 22 edges
10. `downloadProvider` - 21 edges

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

## Communities (151 total, 8 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (771): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+763 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (764): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+756 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (130): add, allAssets, assetKeys, AssetRenamer, assets, _assetUrlRegex, _asShown, before (+122 more)

### Community 3 - "library.dart"
Cohesion: 0.04
Nodes (68): startCleanup, DeleteAssetsNotifier, getModsSharingAsset, _listAgain, _plan, deleteBackups, _forEach, _refreshShared (+60 more)

### Community 4 - "package:hooks_riverpod/hooks_riverpod.dart"
Cohesion: 0.07
Nodes (19): createBackup, ref, _resolveSources, _runWriter, BackupLocationChoice, confirmed, _confirmReplacing, mod (+11 more)

### Community 5 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.04
Nodes (43): main, open, putAll, root, backup, main, write, main (+35 more)

### Community 6 - "selected_mod_view.dart"
Cohesion: 0.05
Nodes (35): Asset, type, fileExists, filePath, AssetTypeEnum, fileLabel, folderName, label (+27 more)

### Community 7 - "backup_restore.dart"
Cohesion: 0.04
Nodes (55): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, backupName, checked, cover (+47 more)

### Community 8 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.06
Nodes (19): JsonConflictChoice, result, showJsonConflictDialog, backups, isHidden, path, selection, true (+11 more)

### Community 9 - "package:path/path.dart"
Cohesion: 0.05
Nodes (30): ExistingBackup, showBackupContextMenu, backups, BackupsGrid, build, backup, crossAxisCount, _Grid (+22 more)

### Community 10 - "backups_section_test.dart"
Cohesion: 0.05
Nodes (34): App, build, build, crossAxisCount, _Grid, mods, ModsGrid, build (+26 more)

### Community 11 - "dart:ui"
Cohesion: 0.05
Nodes (33): CHANGE, getChangelog, showChangelogDialog, showDownloadResultsDialog, build, cached, index, _InvalidUrlRow (+25 more)

### Community 12 - "actionInProgressProvider"
Cohesion: 0.07
Nodes (43): actionInProgressProvider, backupSortAndFilterProvider, backupsSearchQueryProvider, filteredBackupsProvider, matchedBackupsProvider, selectedBackupPathsProvider, _publish, BackupBulkActionsMenu (+35 more)

### Community 13 - "transfer.dart"
Cohesion: 0.05
Nodes (37): attempt, cancelToken, canContinue, _continues, downloadToFile, downloadToMemory, _first, furthest (+29 more)

### Community 14 - "library_identity_test.dart"
Cohesion: 0.05
Nodes (30): main, add, addMod, backups, catalog, container, _linkFolder, main (+22 more)

### Community 15 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 16 - "download_failures_test.dart"
Cohesion: 0.05
Nodes (27): dio, dio, main, adapter, addMod, asked, container, download (+19 more)

### Community 17 - "HookConsumerWidget"
Cohesion: 0.10
Nodes (39): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+31 more)

### Community 18 - "backup_actions.dart"
Cohesion: 0.05
Nodes (37): _askHowToImport, choiceFor, chosen, confirmed, container, context, _delete, deleteAllBackups (+29 more)

### Community 19 - "download.dart"
Cohesion: 0.05
Nodes (37): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, checkUrl, _checkUrl, _coverFrom, _coverInWorker (+29 more)

### Community 20 - "log_test.dart"
Cohesion: 0.06
Nodes (28): build, Vault, cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure (+20 more)

### Community 21 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (37): backupProvider, build, backupAllMods, _backupFilename, _cancelAllBackups, cancelBulkAction, _cancelCheckUrlsAll, _cancelDeleteAssetsAll (+29 more)

### Community 22 - "storage.dart"
Cohesion: 0.05
Nodes (36): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, deleteMod, deleteModInvalidUrls, _entryMigrationKey (+28 more)

### Community 23 - "dart:convert"
Cohesion: 0.06
Nodes (27): FolderNames, _maxHeight, _maxWidth, _ready, render, _render, _tail, _append (+19 more)

### Community 24 - "mod.dart"
Cohesion: 0.06
Nodes (34): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+26 more)

### Community 25 - "backup_target.dart"
Cohesion: 0.06
Nodes (33): add, any, _byJson, _entries, entryOf, file, _fileIdentity, files (+25 more)

### Community 26 - "library_providers.dart"
Cohesion: 0.06
Nodes (29): ModsStateNotifier, changingEntriesProvider, compare, data, list, map, _ModOrder, _modOrderProvider (+21 more)

### Community 27 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 28 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 29 - "backup_state.dart"
Cohesion: 0.06
Nodes (31): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+23 more)

### Community 30 - "startup_update.dart"
Cohesion: 0.08
Nodes (19): build, _HelpListTile, icon, onTap, showHelpDialog, title, _checkingManually, child (+11 more)

### Community 31 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 32 - "data_folder_error_test.dart"
Cohesion: 0.07
Nodes (21): build, DataFolderError, _describe, error, onRetry, onStartWithout, checkDocuments, documents (+13 more)

### Community 33 - "modsProvider"
Cohesion: 0.11
Nodes (27): deleteAssetsProvider, existingAssetListsProvider, CleanupNotifier, showAssetContextMenu, ImportBackupNotifier, BulkActionsNotifier, DownloadNotifier, SortAndFilterNotifier (+19 more)

### Community 34 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 35 - "log_panel.dart"
Cohesion: 0.09
Nodes (22): _add, logFileProvider, logPanelProvider, shownLogProvider, build, child, count, _Entries (+14 more)

### Community 36 - "json_file.dart"
Cohesion: 0.07
Nodes (25): _copyCreated, copyFile, _copyMode, create, created, _discard, false, full (+17 more)

### Community 37 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 38 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 39 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.09
Nodes (10): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width (+2 more)

### Community 40 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 41 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 42 - "url_changes_test.dart"
Cohesion: 0.09
Nodes (20): addBackup, backups, fixture, image, main, names, cleanup, fixture (+12 more)

### Community 43 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 44 - "asset_folder_worker.dart"
Cohesion: 0.08
Nodes (21): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, failure (+13 more)

### Community 45 - "asset_index.dart"
Cohesion: 0.09
Nodes (23): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+15 more)

### Community 46 - "select_directories_widget_test.dart"
Cohesion: 0.09
Nodes (17): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+9 more)

### Community 47 - "data_folder.dart"
Cohesion: 0.09
Nodes (21): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataFolder, DataInUse (+13 more)

### Community 48 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 49 - "dart:io"
Cohesion: 0.10
Nodes (13): failureReason, build, GridCover, path, bytes, decodedSize, image, main (+5 more)

### Community 50 - "existing_backups.dart"
Cohesion: 0.09
Nodes (21): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+13 more)

### Community 51 - "asset_folder_worker_test.dart"
Cohesion: 0.10
Nodes (11): AssetFolderWorker, Extension on AssetFolderWorker, find, folder, main, port, _resolve, root (+3 more)

### Community 52 - "asset_urls.dart"
Cohesion: 0.10
Nodes (20): addRole, EntryUrls, isAssetOfType, isNext, keys, name, of, only (+12 more)

### Community 53 - "backup_providers.dart"
Cohesion: 0.10
Nodes (17): backupContentsProvider, backupSortAndFilter, BackupVersion, byPath, catalog, entries, existingBackups, filtered (+9 more)

### Community 54 - "workshop_test.dart"
Cohesion: 0.10
Nodes (17): adapter, container, dio, endless, fields, fileBytes, fileStatus, main (+9 more)

### Community 55 - "unicode.dart"
Cohesion: 0.10
Nodes (14): _append, composed, _create, formC, _length, _library, location, _normalize (+6 more)

### Community 56 - "delete_assets.dart"
Cohesion: 0.10
Nodes (17): _addAll, _both, build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset, executeDelete, getModsSharingAssetStatic (+9 more)

### Community 57 - "mods_page.dart"
Cohesion: 0.12
Nodes (3): build, BackupsColumn, build

### Community 58 - "hidden_entries.dart"
Cohesion: 0.10
Nodes (19): bytes, _Folder, forget, HiddenScan, _kept, kinds, names, read (+11 more)

### Community 59 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 60 - "workshop_install.dart"
Cohesion: 0.10
Nodes (17): _convertInWorker, convertWorkshopData, decodedData, _detailsUrl, _download, entries, error, InstallResult (+9 more)

### Community 61 - "sort_and_filter_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+9 more)

### Community 62 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 63 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 64 - "download_validation_dialog.dart"
Cohesion: 0.11
Nodes (16): build, color, confirmBackupAfterCancellation, confirmed, description, _DomainReachabilityResultsDialog, _DownloadValidationResultsDialog, _GroupedResult (+8 more)

### Community 65 - "bulk_actions_state.dart"
Cohesion: 0.11
Nodes (14): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+6 more)

### Community 66 - "delete_assets_test.dart"
Cohesion: 0.11
Nodes (15): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+7 more)

### Community 67 - "created_time.dart"
Cohesion: 0.12
Nodes (11): _ask, _createdAt, createdSeconds, currentFolder, name, null, path, result (+3 more)

### Community 68 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (13): asset, build, cancel, _cancelled, fileName, PdfThumbnail, _PlaceholderTile, renderer (+5 more)

### Community 69 - "backup_filename.dart"
Cohesion: 0.12
Nodes (16): also, _code, _escapable, forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, getEarlierBackupFilenames, _html (+8 more)

### Community 70 - "download_dialogs_test.dart"
Cohesion: 0.13
Nodes (9): dioProvider, cancelAllDownloads, cancels, check, checkAllModAndSaveDomains, _Downloads, main, show (+1 more)

### Community 71 - "bulk_backup_test.dart"
Cohesion: 0.12
Nodes (15): addBackup, addMod, addSavedObject, backups, container, load, main, names (+7 more)

### Community 72 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (15): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, lines (+7 more)

### Community 73 - "backup_cache.dart"
Cohesion: 0.13
Nodes (12): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, _maxKeyBytes (+4 more)

### Community 74 - "log.dart"
Cohesion: 0.13
Nodes (13): build, clear, counts, _dropped, entries, error, info, markSeen (+5 more)

### Community 75 - "backup_sort_and_filter_state.dart"
Cohesion: 0.13
Nodes (12): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName, initial (+4 more)

### Community 76 - "StatelessWidget"
Cohesion: 0.13
Nodes (14): HelpTooltip, _FileRow, _GroupHeader, _Message, _Title, _MissingFilesButton, _OpenImagesViewerButton, _LevelButton (+6 more)

### Community 77 - "download_rules.dart"
Cohesion: 0.13
Nodes (14): hasByteOrderMark, host, _hostOf, _htmlTag, isExcludedDomain, isRetryableDownloadError, isWebPage, map (+6 more)

### Community 78 - "settings_test.dart"
Cohesion: 0.15
Nodes (6): ref, resetToDefaultSettings, saveSettings, container, main, root

### Community 79 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 80 - "asset_lists.dart"
Cohesion: 0.14
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 81 - "release_check.dart"
Cohesion: 0.14
Nodes (11): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, release, _releaseVersion, response (+3 more)

### Community 82 - "asset_deletion.dart"
Cohesion: 0.14
Nodes (12): counts, deleted, deletePlannedAssets, details, exclusive, files, hashes, _isSameContent (+4 more)

### Community 83 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 84 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 85 - "log_panel_state.dart"
Cohesion: 0.14
Nodes (12): copyWith, height, isOpen, levels, maxHeight, minHeight, query, _save (+4 more)

### Community 86 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 87 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 88 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 89 - "Win32Window"
Cohesion: 0.18
Nodes (7): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 90 - "data_folder_test.dart"
Cohesion: 0.14
Nodes (12): contents, current, expectEverything, folder, lock, main, makeEarlier, old (+4 more)

### Community 91 - "win32_window.cpp"
Cohesion: 0.19
Nodes (4): Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 92 - "Fake"
Cohesion: 0.17
Nodes (12): PdfThumbnailRenderer, BackupCache, Storage, _Storage, _Cache, _Directory, _Storage, _RecordingRenderer (+4 more)

### Community 93 - "import_backups_dialog.dart"
Cohesion: 0.15
Nodes (10): ask, build, hasOthers, ImportBackupsDialog, importedCount, ImportOptions, label, NewerFiles (+2 more)

### Community 94 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 95 - "List"
Cohesion: 0.15
Nodes (9): cancelled, copyWith, failedPaths, ImportBackupState, unindexedPath, build, child, LibraryColumn (+1 more)

### Community 96 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, BackupSortAndFilterNotifier, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders (+2 more)

### Community 98 - "desktop_picker_test.dart"
Cohesion: 0.17
Nodes (8): _BrokenPicker, _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 99 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (9): AssetFileMap, assetBundles, audio, empty, images, models, ofType, pdf (+1 more)

### Community 100 - "existing_backup.dart"
Cohesion: 0.17
Nodes (11): copyWith, filename, filepath, fileSize, fileSizeMB, fitsSeveral, isImported, lastModifiedTimestamp (+3 more)

### Community 101 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 102 - "library_fixture.dart"
Cohesion: 0.17
Nodes (10): addImage, container, create, entry, file, image, library, load (+2 more)

### Community 103 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 104 - "download_validation_result.dart"
Cohesion: 0.18
Nodes (9): domain, DomainReachabilityResult, DownloadValidationResult, hasIssues, invalidUrls, isReachable, modName, uncheckedUrls (+1 more)

### Community 105 - "int get"
Cohesion: 0.18
Nodes (7): _BackupCover, _change, _changes, coverChanged, CoverImage, hashCode, operator

### Community 107 - "app_providers.dart"
Cohesion: 0.18
Nodes (9): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, isChangingEntry, modsAsyncValue (+1 more)

### Community 108 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 109 - "existing_backups_state.dart"
Cohesion: 0.18
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 110 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 111 - "bulk_results.dart"
Cohesion: 0.18
Nodes (6): navigator, presentDownloads, presentUpdates, presentUrlChecks, result, results

### Community 112 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 113 - "single_backup_dialog_test.dart"
Cohesion: 0.18
Nodes (7): addArchive, backUp, main, mod, question, root, target

### Community 114 - "WindowClassRegistrar"
Cohesion: 0.18
Nodes (4): Win32Window::Destroy(), WindowClassRegistrar, class_registered_, instance_

### Community 115 - "FlutterWindow"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 116 - "selectedModProvider"
Cohesion: 0.22
Nodes (10): selectedUrlProvider, AssetsUrl, build, build, ImagesViewerGridCard, build, ImagesViewerPage, BackupProgressBar (+2 more)

### Community 117 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 118 - "bulk_update_results_dialog.dart"
Cohesion: 0.20
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 119 - "Map"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 120 - "log_entry_row.dart"
Cohesion: 0.20
Nodes (8): LogEntry, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod, onToggle

### Community 121 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 122 - "sorted_search_test.dart"
Cohesion: 0.20
Nodes (8): build, container, main, _mod, mods, name, read, reads

### Community 124 - "dart:isolate"
Cohesion: 0.22
Nodes (6): AssetUsers, find, _find, update, usedByOthers, _users

### Community 125 - "asset_extension.dart"
Cohesion: 0.22
Nodes (7): any, brand, filePath, getExtensionByType, _mediaExtension, start, videos

### Community 126 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): assetTypeInBackup, BackupFile, entries, name, parts, readBackupContents, size, type

### Community 127 - "download_state.dart"
Cohesion: 0.22
Nodes (8): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, isDownloadingMods, progress, statusMessage

### Community 128 - "url_replacement_preset.dart"
Cohesion: 0.22
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 129 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 130 - "package:tts_mod_vault/src/logging/log_entry.dart"
Cohesion: 0.25
Nodes (4): LogLevel, color, icon, LogLevelStyle

### Community 131 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 132 - "bulkActionsProvider"
Cohesion: 0.29
Nodes (8): deleteBackup, bulkActionsProvider, build, BulkActionsProgressBar, HiddenEntries, selectedModsListProvider, build, MultiSelectView

### Community 133 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 134 - "log_providers.dart"
Cohesion: 0.25
Nodes (5): entries, folder, levels, query, text

### Community 135 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 136 - "mod_url_check_result.dart"
Cohesion: 0.29
Nodes (6): cancelled, invalidUrls, modName, ModUrlCheckResult, uncheckedUrls, unreachableDomains

### Community 137 - "zip_asset_counter.dart"
Cohesion: 0.33
Nodes (3): countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 138 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 139 - "snack_bar.dart"
Cohesion: 0.27
Nodes (3): ClickablePopupMenuItem, showSnackBar, snackBar

### Community 140 - "bundled_pdfium.dart"
Cohesion: 0.40
Nodes (3): bundledPdfiumPath, contents, setUpPdfium

### Community 141 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 142 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 143 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 145 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

### Community 147 - "BulkBackupPlan"
Cohesion: 0.67
Nodes (3): BulkBackupPlan, KeepBackup, WriteBackup

## Knowledge Gaps
- **3499 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3494 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3685 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **8 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `String?`, `win32_window.cpp`, `Size`, `WindowClassRegistrar`, `FlutterWindow`, `.MessageHandler`?**
  _High betweenness centrality (0.016) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3499 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002583979328165375 - nodes in this community are weakly interconnected._
- **Why does `FlutterWindow` connect `FlutterWindow` to `Win32Window`, `.MessageHandler`, `String?`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0026109660574412533 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `modsProvider` to `library.dart`, `settings_dialog.dart`, `directories_state.dart`, `directories.dart`?**
  _High betweenness centrality (0.004) - this node is a cross-community bridge._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.015267175572519083 - nodes in this community are weakly interconnected._
