# Graph Report - TTS-Mod-Vault  (2026-12-29)

## Corpus Check
- 254 files · ~145,291 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 4606 nodes · 7144 edges · 156 communities (148 shown, 8 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_en.dart
- library_isolates.dart
- library.dart
- package:tts_mod_vault/src/localization/app_text.dart
- package:tts_mod_vault/src/library/mod.dart
- backup_restore.dart
- modsProvider
- delete_assets.dart
- package:material_ui/material_ui.dart
- transfer.dart
- bulk_actions.dart
- selected_backup_view.dart
- library_loader.dart
- actionInProgressProvider
- select_directories_widget_test.dart
- storage.dart
- backup_actions.dart
- download.dart
- data_folder_test.dart
- mod.dart
- restore_test.dart
- backup_target.dart
- settings_dialog.dart
- asset_file_map.dart
- backups_section_test.dart
- download_failures_test.dart
- backup_state.dart
- single_backup_dialog_test.dart
- settings_state.dart
- library_providers.dart
- backup_writer.dart
- json_file.dart
- my_application.cc
- zip_central_directory_reader.dart
- selected_mod_actions_menu.dart
- log_panel.dart
- sort_and_filter.dart
- asset_url_scanner.dart
- sidebar.dart
- log_entry.dart
- asset_folder_worker.dart
- asset_index.dart
- backup.dart
- package:flutter_test/flutter_test.dart
- win32_window.cpp
- graphify.py
- cleanup.dart
- mods_page.dart
- selected_mod_view.dart
- FlutterWindow
- dart:io
- data_folder.dart
- asset_urls.dart
- backup_providers.dart
- hidden_entries.dart
- workshop_test.dart
- sort_and_filter_state.dart
- unicode.dart
- backup_thumbnail_test.dart
- directories_state.dart
- workshop_install.dart
- asset_folder_worker_test.dart
- folder_listing.dart
- selectedModTypeProvider
- StatelessWidget
- AppDelegate
- log_entry_row.dart
- bulk_actions_state.dart
- url_check_results_dialog.dart
- earlier_names_test.dart
- log.dart
- created_time.dart
- backup_filename.dart
- log_file.dart
- bulk_failure_test.dart
- backup_sort_and_filter_state.dart
- backup_catalog_test.dart
- pdf_thumbnail.dart
- log_providers.dart
- Win32Window
- bulk_backup_test.dart
- backup_cache.dart
- transfer_test.dart
- bulkActionsProvider
- download_rules.dart
- utils.cpp
- grid_badge_test.dart
- import_backups_dialog.dart
- release_check.dart
- asset_deletion.dart
- backup_lookup.dart
- library_urls.dart
- log_panel_state.dart
- directories.dart
- confirmation.dart
- download_by_id_result.dart
- library_identity_test.dart
- existing_backup.dart
- package:dio/dio.dart
- Fake
- asset_lists.dart
- delete_assets_state.dart
- library_grid.dart
- download_dialogs_test.dart
- asset_index_state.dart
- package:tts_mod_vault/src/backups/catalog/existing_backup.dart
- bulk_url_check_results_dialog.dart
- library_fixture.dart
- pdf_thumbnail_test.dart
- int get
- pdf_thumbnail_renderer.dart
- asset_name.dart
- mod_update_result.dart
- desktop_picker.dart
- backup_sort_and_filter.dart
- String get
- existing_backups_state.dart
- editable_list.dart
- .MessageHandler
- dart:convert
- String?
- asset_extension.dart
- backup_contents.dart
- bulk_results.dart
- bulk_update_results_dialog.dart
- download_state.dart
- library_state.dart
- url_replacement_preset.dart
- files.dart
- dart:typed_data
- startup_update.dart
- shared_asset_helpers.dart
- download_dialogs.dart
- Map
- AppLocalizations
- package:tts_mod_vault/src/assets/asset_urls.dart
- cleanup_state.dart
- mod_url_check_result.dart
- List
- zip_asset_counter.dart
- import_backup_state.dart
- library_column.dart
- formatting.dart
- message_progress_indicator.dart
- links.dart
- domain_reachability_result.dart
- asset_extension_test.dart
- Size
- BulkBackupPlan
- return
- context_menu_action.dart
- build_appimage.sh
- build_dmg.sh
- SendPort

## God Nodes (most connected - your core abstractions)
1. `modsProvider` - 59 edges
2. `actionInProgressProvider` - 45 edges
3. `logProvider` - 42 edges
4. `settingsProvider` - 41 edges
5. `directoriesProvider` - 40 edges
6. `selectedModTypeProvider` - 36 edges
7. `Win32Window` - 26 edges
8. `libraryUrlsProvider` - 23 edges
9. `ModsStateNotifier` - 22 edges
10. `downloadProvider` - 21 edges

## Surprising Connections (you probably didn't know these)
- `_Downloads` --inherits--> `DownloadNotifier`  [EXTRACTED]
  test/downloads/download_dialogs_test.dart → lib/src/downloads/download.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/app/select_directories_widget_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/assets/delete_assets_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/bulk_actions/bulk_failure_test.dart → lib/src/library/library.dart
- `_Library` --inherits--> `ModsStateNotifier`  [EXTRACTED]
  test/library/sorted_search_test.dart → lib/src/library/library.dart

## Import Cycles
- None detected.

## Communities (156 total, 8 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.00
Nodes (764): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+756 more)

### Community 1 - "app_localizations_en.dart"
Cohesion: 0.00
Nodes (757): accessDenied, actionCancelled, actionFailedFor, actionFinished, actionStarted, add, addDomainName, addPreset (+749 more)

### Community 2 - "library_isolates.dart"
Cohesion: 0.02
Nodes (130): add, allAssets, assetKeys, AssetRenamer, assets, _assetUrlRegex, _asShown, before (+122 more)

### Community 3 - "library.dart"
Cohesion: 0.04
Nodes (67): CleanupNotifier, startCleanup, DeleteAssetsNotifier, getModsSharingAsset, _listAgain, _logUnknownOwners, _plan, scanModAssets (+59 more)

### Community 4 - "package:tts_mod_vault/src/localization/app_text.dart"
Cohesion: 0.07
Nodes (22): CHANGE, getChangelog, showChangelogDialog, build, _HelpListTile, icon, onTap, showHelpDialog (+14 more)

### Community 5 - "package:tts_mod_vault/src/library/mod.dart"
Cohesion: 0.04
Nodes (43): addBackup, _countAssetsForFiles, counts, _FileMeta, filename, filepath, files, fileSize (+35 more)

### Community 6 - "backup_restore.dart"
Cohesion: 0.04
Nodes (55): _ask, asset, assets, backupAssetCount, backupDateTimeStamp, backupName, checked, cover (+47 more)

### Community 7 - "modsProvider"
Cohesion: 0.09
Nodes (52): build, Sidebar, build, SelectDirectoriesWidget, build, SplashPage, build, StartupUpdatePrompt (+44 more)

### Community 8 - "delete_assets.dart"
Cohesion: 0.05
Nodes (40): Asset, AssetTypeEnum, _addAll, _both, build, deleteModAssets, deleteModAssetsAfterBackup, deleteSingleAsset (+32 more)

### Community 9 - "package:material_ui/material_ui.dart"
Cohesion: 0.09
Nodes (10): initialModsDirExists, initialSavesDirExists, darkTheme, selectedMod, showUpdateUrlsDialog, ClickablePopupMenuItem, showSnackBar, snackBar (+2 more)

### Community 10 - "transfer.dart"
Cohesion: 0.04
Nodes (41): attempt, cancelToken, canContinue, _continues, downloadToFile, downloadToMemory, _first, furthest (+33 more)

### Community 11 - "bulk_actions.dart"
Cohesion: 0.06
Nodes (47): deleteAssetsProvider, selectedUrlProvider, showAssetContextMenu, AssetsUrl, build, build, ImagesViewerGridCard, ImagesViewerPage (+39 more)

### Community 12 - "selected_backup_view.dart"
Cohesion: 0.06
Nodes (28): build, HelpTooltip, ExistingBackup, JsonConflictChoice, result, showJsonConflictDialog, backup, backup (+20 more)

### Community 13 - "library_loader.dart"
Cohesion: 0.05
Nodes (41): added, allInvalidUrlResults, allMods, allPathsLength, assets, audioPreferences, bindLegacyAudioPreferences, chunkSize (+33 more)

### Community 14 - "actionInProgressProvider"
Cohesion: 0.08
Nodes (37): actionInProgressProvider, backupSortAndFilterProvider, backupsSearchQueryProvider, filteredBackupsProvider, matchedBackupsProvider, selectedBackupPathsProvider, BackupBulkActionsMenu, build (+29 more)

### Community 15 - "select_directories_widget_test.dart"
Cohesion: 0.05
Nodes (26): _BrokenPicker, exists, getBackupsDir, getModsDir, getSavesDir, getSettings, initialize, initializeStorage (+18 more)

### Community 16 - "storage.dart"
Cohesion: 0.05
Nodes (38): _appDataBox, _audioMigrationKey, backupsDirKey, bindLegacyAudioPreferences, clearAllModData, _deleteEarlierUrlChecks, deleteMod, deleteModInvalidUrls (+30 more)

### Community 17 - "backup_actions.dart"
Cohesion: 0.05
Nodes (37): _askHowToImport, choiceFor, chosen, confirmed, container, context, _delete, deleteAllBackups (+29 more)

### Community 18 - "download.dart"
Cohesion: 0.05
Nodes (36): _activeDownload, cancelAllDownloads, _cancelTokens, checkDomainsForUrls, checkUrl, _checkUrl, _coverFrom, _coverInWorker (+28 more)

### Community 19 - "data_folder_test.dart"
Cohesion: 0.06
Nodes (29): DataFolder, checkDocuments, documents, folder, _name, supportFolder, usualDataFolder, emptyError (+21 more)

### Community 20 - "mod.dart"
Cohesion: 0.05
Nodes (35): assetCount, assetLists, AudioAssetVisibility, audioVisibility, backup, backupStatus, countLabel, createdAtTimestamp (+27 more)

### Community 21 - "restore_test.dart"
Cohesion: 0.06
Nodes (24): main, root, send, source, target, write, archive, container (+16 more)

### Community 22 - "backup_target.dart"
Cohesion: 0.06
Nodes (33): add, any, _byJson, _entries, entryOf, file, _fileIdentity, files (+25 more)

### Community 23 - "settings_dialog.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, assetUrlFontSizeController, assetUrlFontSizeFocusNode, backupsDir, checkForUpdatesOnStartBox, defaultBackupSortOption, defaultSortOption (+21 more)

### Community 24 - "asset_file_map.dart"
Cohesion: 0.06
Nodes (31): add, _added, _bytes, _candidate, containsKey, _current, empty, _ends (+23 more)

### Community 25 - "backups_section_test.dart"
Cohesion: 0.06
Nodes (26): App, build, backupFile, card, container, finishAction, json, logged (+18 more)

### Community 26 - "download_failures_test.dart"
Cohesion: 0.06
Nodes (24): build, Vault, adapter, addMod, asked, container, download, fetch (+16 more)

### Community 27 - "backup_state.dart"
Cohesion: 0.06
Nodes (31): archivedPaths, assets, BackupIsolateData, BackupOutcome, BackupProgressMessage, BackupResult, BackupState, BackupStatusEnum (+23 more)

### Community 28 - "single_backup_dialog_test.dart"
Cohesion: 0.07
Nodes (20): addArchive, backUp, main, mod, question, root, target, _entry (+12 more)

### Community 29 - "settings_state.dart"
Cohesion: 0.06
Nodes (29): allowCustomSavesFolder, assetUrlFontSize, checkForUpdatesOnStart, concurrentDownloads, defaultBackupSortOption, defaultSortOption, defaultState, forceBackupJsonFilename (+21 more)

### Community 30 - "library_providers.dart"
Cohesion: 0.07
Nodes (25): ModsStateNotifier, changingEntriesProvider, compare, data, list, map, _ModOrder, _modOrderProvider (+17 more)

### Community 31 - "backup_writer.dart"
Cohesion: 0.07
Nodes (23): base, checkSource, checkTarget, close, closeSync, _DeferredContent, getStream, input (+15 more)

### Community 32 - "json_file.dart"
Cohesion: 0.07
Nodes (25): _copyCreated, copyFile, _copyMode, create, created, _discard, false, full (+17 more)

### Community 33 - "my_application.cc"
Cohesion: 0.10
Nodes (13): main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 34 - "zip_central_directory_reader.dart"
Cohesion: 0.08
Nodes (24): centralDirOffset, _centralDirSignature, centralDirSize, _decodeName, _Directory, _EOCDInfo, _eocdMaxSearchSize, _eocdMinSize (+16 more)

### Community 35 - "selected_mod_actions_menu.dart"
Cohesion: 0.08
Nodes (19): backups, backupToRevealProvider, isHidden, path, selection, true, allMods, hasSharedAssets (+11 more)

### Community 36 - "log_panel.dart"
Cohesion: 0.08
Nodes (16): LogLevel, child, count, icon, isOn, isOpen, level, onDone (+8 more)

### Community 37 - "sort_and_filter.dart"
Cohesion: 0.08
Nodes (24): addFilteredAssets, addFilteredBackupStatus, addFilteredFolder, addFilteredModFolder, addFilteredSavedObjectFolder, addFilteredSaveFolder, addModFolder, addSavedObjectFolder (+16 more)

### Community 38 - "asset_url_scanner.dart"
Cohesion: 0.08
Nodes (24): at, _backslash, end, first, isFirst, _isFirstByte, _isSpace, keys (+16 more)

### Community 39 - "sidebar.dart"
Cohesion: 0.11
Nodes (10): _GradientDivider, icon, isDisabled, isExpanded, label, onPressed, _SidebarItem, width (+2 more)

### Community 40 - "log_entry.dart"
Cohesion: 0.08
Nodes (20): ModTypeEnum, _clock, contains, _date, details, error, id, _indent (+12 more)

### Community 41 - "asset_folder_worker.dart"
Cohesion: 0.08
Nodes (22): add, AssetFolderResult, AssetFolderWorker, cancel, _cancelled, _countAssets, existing, _fail (+14 more)

### Community 42 - "asset_index.dart"
Cohesion: 0.09
Nodes (23): add, addExistingAsset, addExistingAssets, AssetFoldersScan, AssetSummary, _byType, cancel, doesAssetFileExist (+15 more)

### Community 43 - "backup.dart"
Cohesion: 0.11
Nodes (14): createBackup, ref, _resolveSources, _runWriter, BackupLocationChoice, confirmed, _confirmReplacing, mod (+6 more)

### Community 44 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.10
Nodes (13): main, open, putAll, root, backup, main, write, main (+5 more)

### Community 45 - "win32_window.cpp"
Cohesion: 0.12
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 46 - "graphify.py"
Cohesion: 0.20
Nodes (10): build(), current(), digest(), git(), inputs(), main(), snapshot(), git() (+2 more)

### Community 47 - "cleanup.dart"
Cohesion: 0.09
Nodes (19): backupStatus, bulkActionStatus, cleanUpStatus, deleteAssetsStatus, deletingBackup, downloadBusy, isChangingEntry, modsAsyncValue (+11 more)

### Community 48 - "mods_page.dart"
Cohesion: 0.10
Nodes (3): build, _asset, _mod

### Community 49 - "selected_mod_view.dart"
Cohesion: 0.10
Nodes (15): asset, _AssetItem, assets, assetType, _buildHeader, _buildListItems, downloadedOnly, ExistingAssetsFilter (+7 more)

### Community 50 - "FlutterWindow"
Cohesion: 0.10
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 51 - "dart:io"
Cohesion: 0.11
Nodes (13): bundledPdfiumPath, contents, setUpPdfium, container, entry, file, main, container (+5 more)

### Community 52 - "data_folder.dart"
Cohesion: 0.10
Nodes (19): _boxes, cause, _copy, CopyFailed, CopyProblem, CopyProblemKind, DataInUse, _expectSame (+11 more)

### Community 53 - "asset_urls.dart"
Cohesion: 0.10
Nodes (20): addRole, EntryUrls, isAssetOfType, isNext, keys, name, of, only (+12 more)

### Community 54 - "backup_providers.dart"
Cohesion: 0.10
Nodes (17): backupContentsProvider, backupSortAndFilter, BackupVersion, byPath, catalog, entries, existingBackups, filtered (+9 more)

### Community 55 - "hidden_entries.dart"
Cohesion: 0.10
Nodes (19): bytes, _Folder, forget, HiddenScan, _kept, kinds, names, read (+11 more)

### Community 56 - "workshop_test.dart"
Cohesion: 0.10
Nodes (17): adapter, container, dio, endless, fields, fileBytes, fileStatus, main (+9 more)

### Community 57 - "sort_and_filter_state.dart"
Cohesion: 0.10
Nodes (18): copyWith, emptyFilters, FilterAssetsEnum, filteredAssets, filteredBackupStatuses, filteredModsFolders, filteredSavedObjectsFolders, filteredSavesFolders (+10 more)

### Community 58 - "unicode.dart"
Cohesion: 0.10
Nodes (14): _append, composed, _create, formC, _length, _library, location, _normalize (+6 more)

### Community 59 - "backup_thumbnail_test.dart"
Cohesion: 0.11
Nodes (12): build, GridCover, path, bytes, decodedSize, image, main, picture (+4 more)

### Community 60 - "directories_state.dart"
Cohesion: 0.11
Nodes (19): assetBundlesDir, audioDir, backupsDir, DirectoriesState, DirectoriesStateExtensions, empty, fromDirs, imagesDir (+11 more)

### Community 61 - "workshop_install.dart"
Cohesion: 0.10
Nodes (17): _convertInWorker, convertWorkshopData, decodedData, _detailsUrl, _download, entries, error, InstallResult (+9 more)

### Community 62 - "asset_folder_worker_test.dart"
Cohesion: 0.11
Nodes (9): find, folder, main, port, _resolve, root, show, summarize (+1 more)

### Community 63 - "folder_listing.dart"
Cohesion: 0.11
Nodes (17): close, directory, errorAt, listFileNames, listFileNamesWithDart, _listWithReaddir, mac, name (+9 more)

### Community 64 - "selectedModTypeProvider"
Cohesion: 0.15
Nodes (18): existingBackupsProvider, _cancelAllBackups, _cancelDeleteAssetsAll, _cancelUpdateUrls, _indexEntry, selectedModTypeProvider, build, ShowBackups (+10 more)

### Community 65 - "StatelessWidget"
Cohesion: 0.11
Nodes (17): _FileFilters, _FileRow, _GroupHeader, _Message, _MissingFilesButton, _OpenImagesViewerButton, _LevelButton, _ResizeHandle (+9 more)

### Community 66 - "AppDelegate"
Cohesion: 0.14
Nodes (6): Cocoa, FlutterMacOS, AppDelegate, MainFlutterWindow, RunnerTests, XCTest

### Community 67 - "log_entry_row.dart"
Cohesion: 0.11
Nodes (14): build, DataFolderError, _describe, error, onRetry, onStartWithout, LogEntry, build (+6 more)

### Community 68 - "bulk_actions_state.dart"
Cohesion: 0.11
Nodes (14): BulkActionsState, BulkActionsStatusEnum, BulkBackupBehaviorEnum, BulkResult, cancelledBulkAction, checkUrlsAll, copyWith, currentModNumber (+6 more)

### Community 69 - "url_check_results_dialog.dart"
Cohesion: 0.11
Nodes (16): build, cached, index, _InvalidUrlRow, invalidUrls, mod, r, runUrlCheckThenShowResults (+8 more)

### Community 70 - "earlier_names_test.dart"
Cohesion: 0.12
Nodes (14): addBackup, backups, fixture, image, main, names, cleanup, fixture (+6 more)

### Community 71 - "log.dart"
Cohesion: 0.12
Nodes (15): build, clear, counts, _dropped, entries, error, info, Log (+7 more)

### Community 72 - "created_time.dart"
Cohesion: 0.12
Nodes (11): _ask, _createdAt, createdSeconds, currentFolder, name, null, path, result (+3 more)

### Community 73 - "backup_filename.dart"
Cohesion: 0.12
Nodes (16): also, _code, _escapable, forceIncludeJsonFilename, getBackupFilename, getBackupFilenameByMod, getEarlierBackupFilenames, _html (+8 more)

### Community 74 - "log_file.dart"
Cohesion: 0.12
Nodes (16): _append, flush, folder, LogFile, _makeRoom, maxBytes, maxFiles, _newest (+8 more)

### Community 75 - "bulk_failure_test.dart"
Cohesion: 0.12
Nodes (16): backups, container, expectReady, failsAfterBackup, failsToList, failsToRefresh, images, _Library (+8 more)

### Community 76 - "backup_sort_and_filter_state.dart"
Cohesion: 0.12
Nodes (13): backupFolders, BackupMatchStatusEnum, BackupSortAndFilterState, BackupSortOptionEnum, copyWith, filteredBackupFolders, filteredMatchStatuses, fromStoredName (+5 more)

### Community 77 - "backup_catalog_test.dart"
Cohesion: 0.12
Nodes (10): main, add, addMod, backups, catalog, container, _linkFolder, main (+2 more)

### Community 78 - "pdf_thumbnail.dart"
Cohesion: 0.12
Nodes (12): asset, build, cancel, _cancelled, fileName, _PlaceholderTile, renderer, result (+4 more)

### Community 79 - "log_providers.dart"
Cohesion: 0.17
Nodes (13): _add, entries, folder, levels, logFileProvider, logPanelProvider, query, shownLogProvider (+5 more)

### Community 80 - "Win32Window"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 81 - "bulk_backup_test.dart"
Cohesion: 0.12
Nodes (15): addBackup, addMod, addSavedObject, backups, container, load, main, names (+7 more)

### Community 82 - "backup_cache.dart"
Cohesion: 0.13
Nodes (12): _box, _boxName, cacheKey, clear, getAll, initialize, _initialized, _maxKeyBytes (+4 more)

### Community 83 - "transfer_test.dart"
Cohesion: 0.13
Nodes (11): content, dio, download, file, main, ranges, rest, root (+3 more)

### Community 84 - "bulkActionsProvider"
Cohesion: 0.15
Nodes (12): deleteBackup, bulkActionsProvider, _BulkActionsDropDownButton, build, BulkActionsProgressBar, HiddenEntries, filteredModsProvider, selectedModsListProvider (+4 more)

### Community 85 - "download_rules.dart"
Cohesion: 0.13
Nodes (14): hasByteOrderMark, host, _hostOf, _htmlTag, isExcludedDomain, isRetryableDownloadError, isWebPage, map (+6 more)

### Community 86 - "utils.cpp"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 87 - "grid_badge_test.dart"
Cohesion: 0.14
Nodes (5): build, mods, _backup, main, _save

### Community 88 - "import_backups_dialog.dart"
Cohesion: 0.14
Nodes (11): ask, build, hasOthers, ImportBackupsDialog, importedCount, ImportOptions, label, NewerFiles (+3 more)

### Community 89 - "release_check.dart"
Cohesion: 0.14
Nodes (11): checkForUpdatesOnGitHub, currentVersion, getGitHubReleaseUrl, installed, parsed, release, _releaseVersion, response (+3 more)

### Community 90 - "asset_deletion.dart"
Cohesion: 0.14
Nodes (12): counts, deleted, deletePlannedAssets, details, exclusive, files, hashes, _isSameContent (+4 more)

### Community 91 - "backup_lookup.dart"
Cohesion: 0.14
Nodes (13): ambiguous, _assetKey, assets, assetStemKey, BackupSources, dir, files, image (+5 more)

### Community 92 - "library_urls.dart"
Cohesion: 0.14
Nodes (13): all, beginEdit, _byEntry, _changes, _edits, endEdit, LibraryUrls, remove (+5 more)

### Community 93 - "log_panel_state.dart"
Cohesion: 0.14
Nodes (12): copyWith, height, isOpen, levels, maxHeight, minHeight, query, _save (+4 more)

### Community 94 - "directories.dart"
Cohesion: 0.14
Nodes (13): _getDefaultTtsDirectory, getDirectoryByType, getRawDirectoryByType, _getUserHome, isModsDirectoryValid, isSavesDirectoryValid, ref, _resolve (+5 more)

### Community 95 - "confirmation.dart"
Cohesion: 0.14
Nodes (10): askToConfirm, checkboxValue, confirmed, false, message, result, showConfirmDialog, showConfirmDialogWithCheckbox (+2 more)

### Community 96 - "download_by_id_result.dart"
Cohesion: 0.14
Nodes (13): DownloadByIdResult, DownloadByIdSummary, errorMessage, failCount, failed, modId, modName, results (+5 more)

### Community 97 - "library_identity_test.dart"
Cohesion: 0.14
Nodes (13): byPath, clearAllModData, container, failClear, failReads, fixture, getAllModInvalidUrlResults, loadExistingAssetsLists (+5 more)

### Community 98 - "existing_backup.dart"
Cohesion: 0.15
Nodes (11): copyWith, filename, filepath, fileSize, fileSizeMB, fitsSeveral, isImported, lastModifiedTimestamp (+3 more)

### Community 99 - "package:dio/dio.dart"
Cohesion: 0.15
Nodes (3): failureReason, dio, main

### Community 100 - "Fake"
Cohesion: 0.17
Nodes (11): BackupCache, Storage, _Storage, _Cache, _Directory, _Storage, _FullDisk, _Storage (+3 more)

### Community 101 - "asset_lists.dart"
Cohesion: 0.15
Nodes (12): assetBundles, AssetLists, audio, _buildLists, _filledTypes, _finished, hasType, images (+4 more)

### Community 102 - "delete_assets_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, DeleteAssetsState, DeleteAssetsStatusEnum, filesToDelete, ScanResult, sharedAssetDetails, SharedAssetInfo, sharedFilesToDelete (+4 more)

### Community 103 - "library_grid.dart"
Cohesion: 0.15
Nodes (8): build, items, LibraryGrid, onScroll, toReveal, build, mods, ModsList

### Community 104 - "download_dialogs_test.dart"
Cohesion: 0.15
Nodes (9): dioProvider, cancelAllDownloads, cancels, check, checkAllModAndSaveDomains, _Downloads, main, show (+1 more)

### Community 105 - "asset_index_state.dart"
Cohesion: 0.17
Nodes (9): AssetFileMap, assetBundles, audio, empty, images, models, ofType, pdf (+1 more)

### Community 106 - "package:tts_mod_vault/src/backups/catalog/existing_backup.dart"
Cohesion: 0.18
Nodes (6): backups, BackupsGrid, build, backups, BackupsList, build

### Community 107 - "bulk_url_check_results_dialog.dart"
Cohesion: 0.17
Nodes (11): build, _buildSummary, _buildSummaryItem, BulkUrlCheckResultsDialog, index, _InvalidUrlRow, _ModSection, result (+3 more)

### Community 108 - "library_fixture.dart"
Cohesion: 0.17
Nodes (10): addImage, container, create, entry, file, image, library, load (+2 more)

### Community 109 - "pdf_thumbnail_test.dart"
Cohesion: 0.18
Nodes (8): dispose, disposed, _Document, heights, main, _page, readPages, render

### Community 110 - "int get"
Cohesion: 0.18
Nodes (7): _BackupCover, _change, _changes, coverChanged, CoverImage, hashCode, operator

### Community 111 - "pdf_thumbnail_renderer.dart"
Cohesion: 0.18
Nodes (8): _maxHeight, _maxWidth, PdfThumbnailRenderer, _ready, render, _render, _tail, _RecordingRenderer

### Community 112 - "asset_name.dart"
Cohesion: 0.18
Nodes (10): assetStemKey, assetUrlKey, _current, getFileNameFromURL, _legacy, lower, newSteamUserContentUrl, _nonAlphanumericRegex (+2 more)

### Community 113 - "mod_update_result.dart"
Cohesion: 0.18
Nodes (10): DownloadModUpdatesResult, errorMessage, failCount, modName, ModUpdateResult, ModUpdateStatus, results, skippedCount (+2 more)

### Community 114 - "desktop_picker.dart"
Cohesion: 0.18
Nodes (10): file, files, _linux, path, pickBackups, pickFolder, pickImportFile, toFilePath (+2 more)

### Community 115 - "backup_sort_and_filter.dart"
Cohesion: 0.20
Nodes (8): addFilteredFolder, addFilteredMatchStatus, clearFilteredFolders, clearFilteredMatchStatuses, removeFilteredFolder, removeFilteredMatchStatus, setFolders, setSortOption

### Community 116 - "String get"
Cohesion: 0.20
Nodes (6): ExistingBackupStatusEnum, isBackupOutOfDate, label, noBackup, updateUrlsHelp, updateUrlsInstruction

### Community 117 - "existing_backups_state.dart"
Cohesion: 0.20
Nodes (9): backups, copyWith, deletingBackup, empty, ExistingBackupsState, _index, matchFor, _newestByName (+1 more)

### Community 118 - "editable_list.dart"
Cohesion: 0.20
Nodes (8): addLabel, build, EditableStringList, _editDialog, hint, title, tooltipMessage, values

### Community 120 - "dart:convert"
Cohesion: 0.22
Nodes (3): main, compare, main

### Community 121 - "String?"
Cohesion: 0.22
Nodes (5): UpdateChecks, type, fileExists, filePath, url

### Community 122 - "asset_extension.dart"
Cohesion: 0.22
Nodes (7): any, brand, filePath, getExtensionByType, _mediaExtension, start, videos

### Community 123 - "backup_contents.dart"
Cohesion: 0.22
Nodes (8): assetTypeInBackup, BackupFile, entries, name, parts, readBackupContents, size, type

### Community 124 - "bulk_results.dart"
Cohesion: 0.22
Nodes (4): navigator, presentUpdates, presentUrlChecks, result

### Community 125 - "bulk_update_results_dialog.dart"
Cohesion: 0.22
Nodes (8): build, _buildModItem, _buildSection, _buildSummary, _buildSummaryItem, BulkUpdateResultsDialog, results, wasCancelled

### Community 126 - "download_state.dart"
Cohesion: 0.22
Nodes (8): cancelledDownloads, copyWith, DownloadState, isCheckingUrls, isDownloading, isDownloadingMods, progress, statusMessage

### Community 127 - "library_state.dart"
Cohesion: 0.22
Nodes (8): copyWith, loadWarnings, mods, ModsState, savedObjects, saves, scanIncomplete, skippedPaths

### Community 128 - "url_replacement_preset.dart"
Cohesion: 0.22
Nodes (8): fromJson, hashCode, label, newUrl, oldUrl, operator, toJson, UrlReplacementPreset

### Community 129 - "files.dart"
Cohesion: 0.22
Nodes (6): basenameWithoutExtension, getFileNameFromPath, normalizedPath, openFile, openInFileExplorer, openUrl

### Community 131 - "dart:typed_data"
Cohesion: 0.25
Nodes (5): close, closed, fetch, FixtureAdapter, requests

### Community 132 - "startup_update.dart"
Cohesion: 0.25
Nodes (6): _checkingManually, child, clear, manual, start, _startup

### Community 133 - "shared_asset_helpers.dart"
Cohesion: 0.25
Nodes (7): assetSharedWith, buildSharedAssetSummary, buildSharedAssetText, detailParts, sharingUnknown, showSharedAssetDialog, summaryParts

### Community 134 - "download_dialogs.dart"
Cohesion: 0.25
Nodes (6): build, confirmBackupAfterCancellation, confirmed, _DomainReachabilityResultsDialog, results, showDomainReachabilityResultsDialog

### Community 135 - "Map"
Cohesion: 0.25
Nodes (6): AssetUsers, find, _find, update, usedByOthers, _users

### Community 136 - "AppLocalizations"
Cohesion: 0.25
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, of, appText

### Community 137 - "package:tts_mod_vault/src/assets/asset_urls.dart"
Cohesion: 0.29
Nodes (4): FolderNames, find, main, mapOf

### Community 138 - "cleanup_state.dart"
Cohesion: 0.29
Nodes (6): CleanUpState, CleanUpStatusEnum, copyWith, errorMessage, filesToDelete, status

### Community 139 - "mod_url_check_result.dart"
Cohesion: 0.29
Nodes (6): cancelled, invalidUrls, modName, ModUrlCheckResult, uncheckedUrls, unreachableDomains

### Community 140 - "List"
Cohesion: 0.33
Nodes (4): fileLabel, folderName, label, subtypes

### Community 141 - "zip_asset_counter.dart"
Cohesion: 0.33
Nodes (3): countAssets, countAssetsFromFileNames, ZipAssetCounter

### Community 142 - "import_backup_state.dart"
Cohesion: 0.33
Nodes (5): cancelled, copyWith, failedPaths, ImportBackupState, unindexedPath

### Community 143 - "library_column.dart"
Cohesion: 0.33
Nodes (4): build, child, LibraryColumn, toolbar

### Community 144 - "formatting.dart"
Cohesion: 0.33
Nodes (4): formatSize, formatTimestamp, size, sizeGigabytes

### Community 145 - "message_progress_indicator.dart"
Cohesion: 0.40
Nodes (4): build, message, MessageProgressIndicator, showCircularIndicator

### Community 146 - "links.dart"
Cohesion: 0.50
Nodes (3): kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl

### Community 147 - "domain_reachability_result.dart"
Cohesion: 0.50
Nodes (3): domain, DomainReachabilityResult, isReachable

### Community 149 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

### Community 150 - "BulkBackupPlan"
Cohesion: 0.67
Nodes (3): BulkBackupPlan, KeepBackup, WriteBackup

## Knowledge Gaps
- **3488 isolated node(s):** `main`, `build`, `modsAsyncValue`, `downloadBusy`, `bulkActionStatus` (+3483 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 3670 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **8 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `flutter_window.h`, `win32_window.cpp`, `FlutterWindow`, `Size`, `.MessageHandler`?**
  _High betweenness centrality (0.017) - this node is a cross-community bridge._
- **What connects `main`, `build`, `modsAsyncValue` to the rest of the system?**
  _3488 weakly-connected nodes found - possible missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002607561929595828 - nodes in this community are weakly interconnected._
- **Why does `Size` connect `Size` to `Win32Window`, `win32_window.cpp`?**
  _High betweenness centrality (0.011) - this node is a cross-community bridge._
- **Should `app_localizations_en.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.002635046113306983 - nodes in this community are weakly interconnected._
- **Why does `DirectoriesNotifier` connect `library.dart` to `directories_state.dart`, `settings_dialog.dart`, `directories.dart`, `modsProvider`?**
  _High betweenness centrality (0.004) - this node is a cross-community bridge._
- **Should `library_isolates.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.015267175572519083 - nodes in this community are weakly interconnected._
