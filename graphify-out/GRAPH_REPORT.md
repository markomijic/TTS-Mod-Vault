# Graph Report - TTS-Mod-Vault  (2026-12-29)

## Corpus Check
- 256 files · ~145,401 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4601 nodes · 7169 edges · 149 communities (137 shown, 12 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- package:material_ui/material_ui.dart
- dart:io
- download_failures_test.dart
- backup_restore.dart
- package:tts_mod_vault/src/assets/asset_type.dart
- selected_mod_view.dart
- download_end_test.dart
- delete_assets.dart
- HookConsumerWidget
- selectedModTypeProvider
- library_loader.dart
- modsProvider
- cleanup.dart
- storage.dart
- backup_actions.dart
- backups_list_item.dart
- backups_section_test.dart
- download.dart
- mod.dart
- actionInProgressProvider
- Win32Window
- sidebar.dart
- library_providers.dart
- asset_file_map.dart
- bulk_actions.dart
- backup_target.dart
- library.dart
- package:tts_mod_vault/src/settings/settings_providers.dart
- log_panel.dart
- settings_dialog.dart
- log_test.dart
- selected_backup_view.dart
- backup_state.dart
- transfer.dart
- settings_state.dart
- backup_writer.dart
- json_file.dart
- bulk_failure_test.dart
- my_application.cc
- zip_central_directory_reader.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- log_entry.dart
- workshop_test.dart
- selected_mod_actions_menu.dart
- graphify.py
- asset_folder_worker.dart
- existing_backups.dart
- sort_and_filter_state.dart
- FlutterWindow
- select_directories_widget_test.dart
- asset_folder_worker_test.dart
- asset_urls.dart
- backup_providers.dart
- directories_state.dart
- unicode.dart
- workshop_install.dart
- asset_index.dart
- folder_listing.dart
- AppDelegate
- log_entry_row.dart
- log.dart
- dart:typed_data
- return
- data_folder_test.dart
- dart:convert
- created_time.dart
- selectedModProvider
- String?
- pdf_thumbnail.dart
- backup_filename.dart
- bulk_actions_state.dart
- log_file.dart
- delete_assets_test.dart
- url_cache.dart
- log_panel_state.dart
- backup_cache.dart
- transfer_test.dart
- backup_sort_and_filter_state.dart
- download_rules.dart
- url_check_results_dialog.dart
- utils.cpp
- import_backups_dialog.dart
- library_grid.dart
- asset_index_state.dart
- asset_deletion.dart
- backup_lookup.dart
- library_urls.dart
- confirmation.dart
- download_by_id_result.dart
- existing_backup.dart
- asset_lists.dart
- backup_sort_and_filter.dart
- desktop_picker_test.dart
- delete_assets_state.dart
- List
- bulk_url_check_results_dialog.dart
- download_dialogs_test.dart
- pdf_thumbnail_test.dart
- custom_tooltip.dart
- Fake
- int get
- pdf_thumbnail_renderer.dart
- grid_cover_test.dart
- asset_name.dart
- mod_update_result.dart
- desktop_picker.dart
- String get
- existing_backups_state.dart
- Map
- editable_list.dart
- package:tts_mod_vault/src/assets/asset_urls.dart
- help_dialog.dart
- asset_extension.dart
- bulk_results.dart
- bulk_update_results_dialog.dart
- url_replacement_preset.dart
- files.dart
- backup_thumbnail_test.dart
- .MessageHandler
- startup_update.dart
- shared_asset_helpers.dart
- download_dialogs.dart
- AppLocalizations
- WindowClassRegistrar
- grid_card_style.dart
- asset_file_map_test.dart
- mod_url_check_result.dart
- formatting.dart
- bundled_pdfium.dart
- message_progress_indicator.dart
- links.dart
- domain_reachability_result.dart
- section_header.dart
- asset_extension_test.dart
- theme.dart
- BulkBackupPlan
- clickable_popup_menu_item.dart
- snack_bar.dart
- AssetFileMap
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh
- _SlowFile
- SendPort

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 59 edges
2. `actionInProgressProvider` - 45 edges
3. `logProvider` - 42 edges
4. `settingsProvider` - 41 edges
5. `directoriesProvider` - 40 edges
6. `selectedModTypeProvider` - 36 edges
7. `Win32Window` - 26 edges
8. `ModsStateNotifier` - 24 edges
9. `libraryUrlsProvider` - 23 edges
10. `downloadProvider` - 21 edges

## Surprising Connections (you probably didn't know these)
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/library/sorted_search_test.dart → lib/src/library/library.dart
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/assets/asset_index.dart
- `_AssetIndex` --inherits--> `ExistingAssetsNotifier`  [EXTRACTED]
  test/library/library_identity_test.dart → lib/src/assets/asset_index.dart
- `_Downloads` --inherits--> `DownloadNotifier`  [EXTRACTED]
  test/downloads/download_dialogs_test.dart → lib/src/downloads/download.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart

## Import Cycles
- None detected.

## Communities (149 total, 12 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (757): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+749 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (750): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+742 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (130): add, allAssets, assetKeys, AssetRenamer, assets, _assetUrlRegex, _asShown, before (+122 more)

### Community 3 - "package:material_ui/material_ui.dart"
Cohesion: 0.06
Nodes (31): initialModsDirExists, initialSavesDirExists, build, BackupLocationChoice, confirmed, _confirmReplacing, mod, backup (+23 more)

### Community 4 - "dart:io"
Cohesion: 0.04
Nodes (51): createBackup, ref, _resolveSources, _runWriter, failureReason, main, open, putAll (+43 more)

### Community 5 - "download_failures_test.dart"
Cohesion: 0.04
Nodes (49): main, error, initializeStorage, main, opened, adapter, addMod, asked (+41 more)

### Community 6 - "backup_restore.dart"
Cohesion: 0.04
Nodes (55): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, backupName, checked, cover (+47 more)

### Community 7 - "package:tts_mod_vault/src/assets/asset_type.dart"
Cohesion: 0.07
Nodes (18): CHANGE, getChangelog, showChangelogDialog, latestVersion, result, showDownloadLatestVersionDialog, Asset, asset (+10 more)

### Community 8 - "selected_mod_view.dart"
Cohesion: 0.04
Nodes (36): type, fileExists, filePath, AssetTypeEnum, fileLabel, folderName, label, subtypes (+28 more)

### Community 9 - "download_end_test.dart"
Cohesion: 0.05
Nodes (33): build, mods, addBackup, backups, fixture, image, main, names (+25 more)

### Community 10 - "delete_assets.dart"
Cohesion: 0.04
Nodes (38): build, Vault, _addAll, _both, build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset (+30 more)

### Community 11 - "HookConsumerWidget"
Cohesion: 0.09
Nodes (44): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+36 more)

### Community 12 - "selectedModTypeProvider"
Cohesion: 0.06
Nodes (39): existingBackupsProvider, selectedBackupPathsProvider, BackupsGridCard, build, BackupsListItem, build, backups, backupToRevealProvider (+31 more)

### Community 13 - "library_loader.dart"
Cohesion: 0.05
Nodes (43): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+35 more)

### Community 14 - "modsProvider"
Cohesion: 0.09
Nodes (42): UpdateChecks, existingAssetListsProvider, CleanupNotifier, startCleanup, CleanUpState, DeleteAssetsNotifier, getModsSharingAsset, _plan (+34 more)

### Community 15 - "cleanup.dart"
Cohesion: 0.05
Nodes (37): cancel, directoryPath, DirectoryProcessData, executeDelete, _fail, failure, _filesOf, filesToDelete (+29 more)

### Community 16 - "storage.dart"
Cohesion: 0.05
Nodes (38): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, _deleteEarlierUrlChecks, deleteMod, deleteModInvalidUrls (+30 more)

### Community 17 - "backup_actions.dart"
Cohesion: 0.05
Nodes (37): _askHowToImport, choiceFor, chosen, confirmed, container, context, _delete, deleteAllBackups (+29 more)

### Community 18 - "backups_list_item.dart"
Cohesion: 0.06
Nodes (20): ExistingBackup, showBackupContextMenu, backups, BackupsGrid, build, backups, BackupsList, build (+12 more)

### Community 19 - "backups_section_test.dart"
Cohesion: 0.06
Nodes (29): App, build, copyToClipboard, setData, showSnackBarAfterCopying, backupFile, card, container (+21 more)

### Community 20 - "download.dart"
Cohesion: 0.05
Nodes (36): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, checkUrl, _checkUrl, _coverFrom, _coverInWorker (+28 more)

### Community 21 - "mod.dart"
Cohesion: 0.05
Nodes (35): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+27 more)

### Community 22 - "actionInProgressProvider"
Cohesion: 0.09
Nodes (32): actionInProgressProvider, backupSortAndFilterProvider, backupsSearchQueryProvider, filteredBackupsProvider, matchedBackupsProvider, _publish, BackupBulkActionsMenu, build (+24 more)

### Community 23 - "Win32Window"
Cohesion: 0.09
Nodes (16): FlutterWindow::OnCreate(), Win32Window::Destroy(), Win32Window::GetClientArea(), Win32Window::GetHandle(), Win32Window::OnCreate(), Win32Window::Show(), EnableNonClientDpiScaling, Scale() (+8 more)

### Community 24 - "sidebar.dart"
Cohesion: 0.06
Nodes (10): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width (+2 more)

### Community 25 - "library_providers.dart"
Cohesion: 0.06
Nodes (30): ModsStateNotifier, changingEntriesProvider, compare, data, list, map, _ModOrder, _modOrderProvider (+22 more)

### Community 26 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (32): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+24 more)

### Community 27 - "bulk_actions.dart"
Cohesion: 0.08
Nodes (33): backupProvider, build, backupAllMods, _backupFilename, cancelBulkAction, _cancelCheckUrlsAll, _cancelDownloadAll, _cancelDownloadAndBackupAll (+25 more)

### Community 28 - "backup_target.dart"
Cohesion: 0.06
Nodes (33): add, any, _byJson, _entries, entryOf, file, _fileIdentity, files (+25 more)

### Community 29 - "library.dart"
Cohesion: 0.06
Nodes (31): addSingleMod, build, filesByUrl, getAllMods, _getAssetsByType, getCompleteMod, getModBackupStatus, _getModWithBackup (+23 more)

### Community 30 - "package:tts_mod_vault/src/settings/settings_providers.dart"
Cohesion: 0.07
Nodes (21): addBackup, addMod, addSavedObject, backups, container, load, main, names (+13 more)

### Community 31 - "log_panel.dart"
Cohesion: 0.08
Nodes (26): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+18 more)

### Community 32 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 33 - "log_test.dart"
Cohesion: 0.06
Nodes (26): filesToReplace, importBackupFromPath, importJson, _indexImport, _isSame, ref, backups, container (+18 more)

### Community 34 - "selected_backup_view.dart"
Cohesion: 0.07
Nodes (27): HelpTooltip, backup, backups, file, _FileFilters, _FileRow, files, _GroupHeader (+19 more)

### Community 35 - "backup_state.dart"
Cohesion: 0.06
Nodes (30): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupStatusEnum, cancelled (+22 more)

### Community 36 - "transfer.dart"
Cohesion: 0.06
Nodes (29): attempt, cancelToken, canContinue, _continues, downloadToFile, downloadToMemory, _first, furthest (+21 more)

### Community 37 - "settings_state.dart"
Cohesion: 0.07
Nodes (28): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+20 more)

### Community 38 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 39 - "json_file.dart"
Cohesion: 0.07
Nodes (25): _copyCreated, copyFile, _copyMode, create, created, _discard, false, full (+17 more)

### Community 40 - "bulk_failure_test.dart"
Cohesion: 0.07
Nodes (24): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, lines (+16 more)

### Community 41 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 42 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 43 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 44 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 45 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 46 - "workshop_test.dart"
Cohesion: 0.09
Nodes (18): FixtureAdapter, adapter, container, dio, endless, fields, fileBytes, fileStatus (+10 more)

### Community 47 - "selected_mod_actions_menu.dart"
Cohesion: 0.09
Nodes (19): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, isChangingEntry, modsAsyncValue (+11 more)

### Community 48 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 49 - "asset_folder_worker.dart"
Cohesion: 0.09
Nodes (20): add, AssetFolderResult, cancel, _cancelled, _countAssets, existing, _fail, failure (+12 more)

### Community 50 - "existing_backups.dart"
Cohesion: 0.09
Nodes (21): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+13 more)

### Community 51 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (19): SortAndFilterNotifier, copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders (+11 more)

### Community 52 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 53 - "select_directories_widget_test.dart"
Cohesion: 0.10
Nodes (17): exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage, launch (+9 more)

### Community 54 - "asset_folder_worker_test.dart"
Cohesion: 0.10
Nodes (11): AssetFolderWorker, Extension on AssetFolderWorker, find, folder, main, port, _resolve, root (+3 more)

### Community 55 - "asset_urls.dart"
Cohesion: 0.10
Nodes (20): addRole, EntryUrls, isAssetOfType, isNext, keys, name, of, only (+12 more)

### Community 56 - "backup_providers.dart"
Cohesion: 0.10
Nodes (16): backupContentsProvider, backupSortAndFilter, BackupVersion, byPath, catalog, entries, existingBackups, filtered (+8 more)

### Community 57 - "directories_state.dart"
Cohesion: 0.10
Nodes (20): DirectoriesNotifier, assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs (+12 more)

### Community 58 - "unicode.dart"
Cohesion: 0.10
Nodes (14): _append, composed, _create, formC, _length, _library, location, _normalize (+6 more)

### Community 59 - "workshop_install.dart"
Cohesion: 0.10
Nodes (17): _convertInWorker, convertWorkshopData, decodedData, _detailsUrl, _download, entries, error, InstallResult (+9 more)

### Community 60 - "asset_index.dart"
Cohesion: 0.11
Nodes (18): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+10 more)

### Community 61 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 62 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 63 - "log_entry_row.dart"
Cohesion: 0.11
Nodes (12): LogEntry, LogLevel, build, entry, isOpen, LogEntryRow, onCopy, onGoToMod (+4 more)

### Community 64 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 65 - "dart:typed_data"
Cohesion: 0.12
Nodes (10): compare, main, main, read, root, header, left, main (+2 more)

### Community 66 - "return"
Cohesion: 0.12
Nodes (7): dio, dio, main, close, closed, fetch, requests

### Community 67 - "data_folder_test.dart"
Cohesion: 0.11
Nodes (11): checkDocuments, documents, folder, home, join, usualDataFolder, documents, getApplicationDocumentsPath (+3 more)

### Community 68 - "dart:convert"
Cohesion: 0.12
Nodes (12): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, release, _releaseVersion, response (+4 more)

### Community 69 - "created_time.dart"
Cohesion: 0.12
Nodes (11): _ask, _createdAt, createdSeconds, currentFolder, name, null, path, result (+3 more)

### Community 70 - "selectedModProvider"
Cohesion: 0.15
Nodes (16): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, build (+8 more)

### Community 71 - "String?"
Cohesion: 0.12
Nodes (12): CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status, cancelledDownloads, copyWith, isCheckingUrls (+4 more)

### Community 72 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (13): asset, build, cancel, _cancelled, fileName, PdfThumbnail, _PlaceholderTile, renderer (+5 more)

### Community 73 - "backup_filename.dart"
Cohesion: 0.12
Nodes (16): also, _code, _escapable, forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, getEarlierBackupFilenames, _html (+8 more)

### Community 74 - "bulk_actions_state.dart"
Cohesion: 0.12
Nodes (13): BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber, deleteAllAssets (+5 more)

### Community 75 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 76 - "delete_assets_test.dart"
Cohesion: 0.12
Nodes (15): build, bundle, container, deleteUnshared, duplicate, image, incomplete, _key (+7 more)

### Community 77 - "url_cache.dart"
Cohesion: 0.12
Nodes (14): boxName, _change, clear, _failure, keepOnly, _keyOf, _mustClear, open (+6 more)

### Community 78 - "log_panel_state.dart"
Cohesion: 0.13
Nodes (14): copyWith, height, isOpen, levels, LogPanelNotifier, LogPanelState, maxHeight, minHeight (+6 more)

### Community 79 - "backup_cache.dart"
Cohesion: 0.13
Nodes (12): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, _maxKeyBytes (+4 more)

### Community 80 - "transfer_test.dart"
Cohesion: 0.13
Nodes (11): content, dio, download, file, main, ranges, rest, root (+3 more)

### Community 81 - "backup_sort_and_filter_state.dart"
Cohesion: 0.13
Nodes (12): backupFolders, BackupMatchStatusEnum, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName, initial (+4 more)

### Community 82 - "download_rules.dart"
Cohesion: 0.13
Nodes (14): hasByteOrderMark, host, _hostOf, _htmlTag, isExcludedDomain, isRetryableDownloadError, isWebPage, map (+6 more)

### Community 83 - "url_check_results_dialog.dart"
Cohesion: 0.13
Nodes (14): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+6 more)

### Community 84 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 85 - "import_backups_dialog.dart"
Cohesion: 0.14
Nodes (11): ask, build, hasOthers, ImportBackupsDialog, importedCount, ImportOptions, label, NewerFiles (+3 more)

### Community 86 - "library_grid.dart"
Cohesion: 0.14
Nodes (10): build, DataFolderError, _describe, error, onRetry, build, items, LibraryGrid (+2 more)

### Community 87 - "asset_index_state.dart"
Cohesion: 0.14
Nodes (13): ExistingAssetsNotifier, assetBundles, audio, empty, ExistingAssetsListsState, images, models, ofType (+5 more)

### Community 88 - "asset_deletion.dart"
Cohesion: 0.14
Nodes (12): counts, deleted, deletePlannedAssets, details, exclusive, files, hashes, _isSameContent (+4 more)

### Community 89 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 90 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 91 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 92 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 93 - "existing_backup.dart"
Cohesion: 0.15
Nodes (11): copyWith, filename, filepath, fileSize, fileSizeMB, fitsSeveral, isImported, lastModifiedTimestamp (+3 more)

### Community 94 - "asset_lists.dart"
Cohesion: 0.15
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 95 - "backup_sort_and_filter.dart"
Cohesion: 0.17
Nodes (10): addFilteredFolder, addFilteredMatchStatus, BackupSortAndFilterNotifier, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders (+2 more)

### Community 96 - "desktop_picker_test.dart"
Cohesion: 0.17
Nodes (8): _BrokenPicker, _Picker, _FolderPicker, initialFolder, main, pickDirectory, picker, selection

### Community 97 - "delete_assets_state.dart"
Cohesion: 0.17
Nodes (11): copyWith, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete, sharedWithMods (+3 more)

### Community 98 - "List"
Cohesion: 0.17
Nodes (8): cancelled, copyWith, failedPaths, unindexedPath, build, child, LibraryColumn, toolbar

### Community 99 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 100 - "download_dialogs_test.dart"
Cohesion: 0.17
Nodes (8): dioProvider, cancelAllDownloads, cancels, check, checkAllModAndSaveDomains, main, show, url

### Community 101 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 102 - "custom_tooltip.dart"
Cohesion: 0.18
Nodes (7): build, child, CustomTooltip, message, messageTextStyle, richMessage, waitDuration

### Community 103 - "Fake"
Cohesion: 0.20
Nodes (10): BackupCache, Storage, _Storage, _Cache, _Directory, _Storage, _FullDisk, _Storage (+2 more)

### Community 104 - "int get"
Cohesion: 0.18
Nodes (7): _BackupCover, _change, _changes, coverChanged, CoverImage, hashCode, operator

### Community 105 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.18
Nodes (8): _maxHeight, _maxWidth, PdfThumbnailRenderer, _ready, render, _render, _tail, _RecordingRenderer

### Community 106 - "grid_cover_test.dart"
Cohesion: 0.20
Nodes (4): build, GridCover, path, main

### Community 107 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 108 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 109 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 110 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 111 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (8): backups, copyWith, deletingBackup, empty, _index, matchFor, _newestByName, withMatches

### Community 112 - "Map"
Cohesion: 0.20
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 113 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 114 - "package:tts_mod_vault/src/assets/asset_urls.dart"
Cohesion: 0.22
Nodes (6): AssetUsers, find, _find, update, usedByOthers, _users

### Community 115 - "help_dialog.dart"
Cohesion: 0.22
Nodes (6): build, _HelpListTile, icon, onTap, showHelpDialog, title

### Community 116 - "asset_extension.dart"
Cohesion: 0.22
Nodes (7): any, brand, filePath, getExtensionByType, _mediaExtension, start, videos

### Community 117 - "bulk_results.dart"
Cohesion: 0.22
Nodes (4): navigator, presentUpdates, presentUrlChecks, result

### Community 118 - "bulk_update_results_dialog.dart"
Cohesion: 0.22
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 119 - "url_replacement_preset.dart"
Cohesion: 0.22
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 120 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 121 - "backup_thumbnail_test.dart"
Cohesion: 0.22
Nodes (8): bytes, decodedSize, image, main, picture, recorder, writeAsBytes, writeCover

### Community 124 - "startup_update.dart"
Cohesion: 0.25
Nodes (6): _checkingManually, child, clear, manual, start, _startup

### Community 125 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 126 - "download_dialogs.dart"
Cohesion: 0.25
Nodes (6): build, confirmBackupAfterCancellation, confirmed, _DomainReachabilityResultsDialog, results, showDomainReachabilityResultsDialog

### Community 127 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 128 - "WindowClassRegistrar"
Cohesion: 0.25
Nodes (3): WindowClassRegistrar, class_registered_, instance_

### Community 129 - "grid_card_style.dart"
Cohesion: 0.29
Nodes (5): build, gridCardDecoration, GridCardTitle, maxLines, title

### Community 130 - "asset_file_map_test.dart"
Cohesion: 0.29
Nodes (4): FolderNames, find, main, mapOf

### Community 131 - "mod_url_check_result.dart"
Cohesion: 0.29
Nodes (6): cancelled, invalidUrls, modName, ModUrlCheckResult, uncheckedUrls, unreachableDomains

### Community 132 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 133 - "bundled_pdfium.dart"
Cohesion: 0.40
Nodes (3): bundledPdfiumPath, contents, setUpPdfium

### Community 134 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 135 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 136 - "domain_reachability_result.dart"
Cohesion: 0.50
Nodes (3): domain, DomainReachabilityResult, isReachable

### Community 137 - "section_header.dart"
Cohesion: 0.50
Nodes (3): build, SectionHeader, title

### Community 140 - "BulkBackupPlan"
Cohesion: 0.67
Nodes (3): BulkBackupPlan, KeepBackup, WriteBackup

## Knowledge Gaps
- **3481 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3476 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3664 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **12 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `.MessageHandler`, `flutter_window.h`, `FlutterWindow`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3481 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002631578947368421 - nodes in this community are weakly interconnected._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0026595744680851063 - nodes in this community are weakly interconnected._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.015267175572519083 - nodes in this community are weakly interconnected._
- **Should `package:material_ui/material_ui.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.055445544554455446 - nodes in this community are weakly interconnected._
- **Should `dart:io` be split into smaller, more focused modules?**
  _Cohesion score 0.03696303696303696 - nodes in this community are weakly interconnected._
