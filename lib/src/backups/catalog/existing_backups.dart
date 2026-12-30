import 'dart:io'
    show
        Directory,
        File,
        FileSystemEntity,
        FileSystemException,
        Link,
        Platform;
import 'dart:isolate' show Isolate;
import 'dart:math' show max, min;

import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:hooks_riverpod/hooks_riverpod.dart' show Ref;
import 'package:hooks_riverpod/legacy.dart' show StateNotifier;
import 'package:path/path.dart' as path;
import 'package:tts_mod_vault/src/backups/catalog/backup_cache.dart'
    show BackupCache;
import 'package:tts_mod_vault/src/backups/catalog/existing_backups_state.dart'
    show ExistingBackupsState;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show BulkActionsStatusEnum;
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart'
    show isMacCompanion;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider, backupSortAndFilterProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show loadingMessageProvider, modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/backups/archive/zip_asset_counter.dart'
    show ZipAssetCounter;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class ExistingBackupsStateNotifier extends StateNotifier<ExistingBackupsState> {
  final Ref ref;

  ExistingBackupsStateNotifier(this.ref) : super(ExistingBackupsState.empty());

  Future<void> loadExistingBackups() async {
    debugPrint('loadExistingBackups - started at ${DateTime.now()}');

    final backupsDir = ref.read(directoriesProvider).backupsDir;
    final directory = Directory(backupsDir);

    if (backupsDir.isEmpty || !directory.existsSync()) {
      debugPrint(
          'loadExistingBackups - finished at ${DateTime.now()} - backups dir is not set or directory does not exist');
      _publish([]);
      return;
    }

    final unreadable = <String>[];
    final files = await _findBackups(directory, unreadable);
    if (unreadable.isNotEmpty) {
      // The main folder of a drive always has some, so this is no warning.
      ref.read(logProvider.notifier).info(appText.backupFoldersNotRead,
          details: {appText.detailSkipped: unreadable.join('\n')});
    }

    if (files.isEmpty) {
      debugPrint(
          'loadExistingBackups - finished at ${DateTime.now()} - files are empty');
      _publish([]);
      return;
    }

    ref.read(loadingMessageProvider.notifier).state =
        appText.loadingBackupFiles;

    // Stat all files to get filesystem metadata
    final fileMetas = <_FileMeta>[];
    for (final file in files) {
      try {
        final stat = await file.stat();
        final normalizedPath = path.normalize(file.path);
        fileMetas.add(_FileMeta(
          filepath: normalizedPath,
          filename: path.basename(file.path),
          parentFolderName: path.basename(path.dirname(normalizedPath)),
          lastModified: stat.modified.millisecondsSinceEpoch ~/ 1000,
          fileSize: stat.size,
        ));
      } catch (e) {
        debugPrint('loadExistingBackups - stat error: $e');
      }
    }

    // Load cache
    final cache = ref.read(backupCacheProvider);

    // Separate cached vs uncached files
    final backups = <ExistingBackup>[];
    final uncachedMetas = <_FileMeta>[];
    final uncachedIndices = <int>[]; // Index into backups list

    for (final meta in fileMetas) {
      final key =
          BackupCache.cacheKey(meta.filepath, meta.lastModified, meta.fileSize);
      final cachedCount = cache.get(key);

      if (cachedCount != null) {
        backups.add(ExistingBackup(
          filename: meta.filename,
          filepath: meta.filepath,
          parentFolderName: meta.parentFolderName,
          fileSize: meta.fileSize,
          lastModifiedTimestamp: meta.lastModified,
          totalAssetCount: cachedCount,
        ));
      } else {
        uncachedIndices.add(backups.length);
        // Placeholder — will be replaced after isolate processing
        backups.add(ExistingBackup(
          filename: meta.filename,
          filepath: meta.filepath,
          parentFolderName: meta.parentFolderName,
          fileSize: meta.fileSize,
          lastModifiedTimestamp: meta.lastModified,
          totalAssetCount: 0,
        ));
        uncachedMetas.add(meta);
      }
    }

    debugPrint(
        'loadExistingBackups - ${fileMetas.length - uncachedMetas.length} cache hits, '
        '${uncachedMetas.length} cache misses');

    if (uncachedMetas.isNotEmpty) {
      // Chunk uncached file paths across isolates
      final uncachedPaths = uncachedMetas.map((m) => m.filepath).toList();
      final numberOfIsolates = max(Platform.numberOfProcessors - 2, 2);
      final chunks = _chunkList(uncachedPaths, numberOfIsolates);

      final results = await Future.wait(
        chunks.map((chunk) => Isolate.run(() => _countAssetsForFiles(chunk))),
      );

      final allCounts = results.expand((list) => list).toList();

      // Fill in the placeholders and update cache
      final newCacheEntries = <String, int>{};
      for (int j = 0; j < uncachedMetas.length; j++) {
        final meta = uncachedMetas[j];
        final count = allCounts[j];
        final idx = uncachedIndices[j];

        backups[idx] = ExistingBackup(
          filename: meta.filename,
          filepath: meta.filepath,
          parentFolderName: meta.parentFolderName,
          fileSize: meta.fileSize,
          lastModifiedTimestamp: meta.lastModified,
          totalAssetCount: count,
        );

        final key = BackupCache.cacheKey(
            meta.filepath, meta.lastModified, meta.fileSize);
        newCacheEntries[key] = count;
      }

      // Persist new entries and prune stale ones. Without them the next scan
      // takes longer, but this one is complete.
      try {
        await cache.putAll(newCacheEntries);
        final validKeys = fileMetas
            .map((m) =>
                BackupCache.cacheKey(m.filepath, m.lastModified, m.fileSize))
            .toSet();
        await cache.pruneStaleEntries(validKeys);
      } catch (error) {
        debugPrint('loadExistingBackups - counts not cached: $error');
      }
    }

    _publish(backups);

    debugPrint('loadExistingBackups - finished at ${DateTime.now()}');
  }

  List<List<T>> _chunkList<T>(List<T> list, int chunkSize) {
    final chunks = <List<T>>[];
    final itemsPerChunk = (list.length / chunkSize).ceil();

    for (int i = 0; i < list.length; i += itemsPerChunk) {
      final end = min(i + itemsPerChunk, list.length);
      chunks.add(list.sublist(i, end));
    }

    return chunks;
  }

  void _publish(List<ExistingBackup> backups) {
    state = state.copyWith(backups: backups);
    ref.read(backupSortAndFilterProvider.notifier).setFolders(backups);
  }

  void addBackup(ExistingBackup newBackup) {
    final normalized = path.normalize(newBackup.filepath);
    final entry = newBackup.copyWith(
      filepath: normalized,
      filename: path.basename(normalized),
      parentFolderName: path.basename(path.dirname(normalized)),
    );
    final updated = [...state.backups];
    final index = updated.indexWhere(
      (backup) => path.equals(backup.filepath, normalized),
    );
    if (index < 0) {
      updated.add(entry);
    } else {
      updated[index] = entry;
    }
    _publish(updated);
  }

  ExistingBackup? getBackupByMod(Mod mod) => state.matchFor(
        mod,
        forceJsonName: ref.read(settingsProvider).forceBackupJsonFilename,
      );

  /// Renames a backup file on disk to [newFilename] (kept in the same folder)
  /// and updates the matching entry in state. Returns the updated backup, or
  /// `null` if the rename could not be performed (e.g. the source is missing or
  /// a different file already occupies the target name).
  Future<ExistingBackup?> renameBackupFile(
    ExistingBackup backup,
    String newFilename,
  ) async {
    try {
      if (newFilename.isEmpty || path.basename(newFilename) != newFilename) {
        return null;
      }
      final oldFile = File(backup.filepath);
      if (!oldFile.existsSync()) return null;

      final newFilepath = path.normalize(
        path.join(path.dirname(backup.filepath), newFilename),
      );

      // Nothing to do if the name already matches.
      if (path.normalize(backup.filepath) == newFilepath) return backup;

      // Don't clobber an unrelated existing backup.
      // Only the case may differ, which is the same file on most disks.
      if (File(newFilepath).existsSync() &&
          !FileSystemEntity.identicalSync(backup.filepath, newFilepath)) {
        return null;
      }

      await oldFile.rename(newFilepath);

      final index = state.backups.indexWhere(
        (entry) => path.equals(entry.filepath, backup.filepath),
      );
      final current = index < 0 ? backup : state.backups[index];
      final updatedBackup = current.copyWith(
        filename: newFilename,
        filepath: newFilepath,
        parentFolderName: path.basename(path.dirname(newFilepath)),
      );
      if (index >= 0) {
        final updated = [...state.backups]..[index] = updatedBackup;
        _publish(updated);
      }

      return updatedBackup;
    } catch (e) {
      debugPrint('renameBackupFile error: $e');
      return null;
    }
  }

  /// Returns whether it's gone. The log has the reason if not. Several at once
  /// have one line for all that worked.
  Future<bool> deleteBackup(ExistingBackup backup) async {
    final log = ref.read(logProvider.notifier);
    try {
      state = state.copyWith(deletingBackup: true);

      final file = File(backup.filepath);

      if (await file.exists()) await file.delete();
      _publish(state.backups
          .where((entry) => !path.equals(entry.filepath, backup.filepath))
          .toList());

      // Every entry pointing at this path must fall back to the next match.
      final mods = ref.read(modsProvider.notifier);
      for (final mod in mods.getAllMods()) {
        final previous = mod.backup;
        if (previous != null &&
            path.equals(previous.filepath, backup.filepath)) {
          await mods.updateModBackup(mod);
        }
      }
      if (ref.read(bulkActionsProvider).status == BulkActionsStatusEnum.idle) {
        log.success(appText.backupDeleted(backup.filename),
            details: {appText.detailBackup: backup.filepath});
      }
      return true;
    } catch (error) {
      log.error(appText.backupNotDeleted(backup.filename, failureReason(error)),
          details: {appText.detailBackup: backup.filepath});
      return false;
    } finally {
      state = state.copyWith(deletingBackup: false);
    }
  }
}

/// Top-level function for Isolate.run — counts assets for a batch of zip files
/// using the custom central directory reader (no process spawning, no full read).
Future<List<int>> _countAssetsForFiles(List<String> filePaths) async {
  final counts = <int>[];
  for (final filePath in filePaths) {
    try {
      final count = await ZipAssetCounter.countAssets(filePath);
      counts.add(count);
    } catch (_) {
      counts.add(0);
    }
  }
  return counts;
}

/// Searches [folder] and its subfolders, but not folders that are linked from
/// there. A link can lead to all applications or a whole drive, which takes
/// long to search at every start. A link to a backup file counts as one, and
/// [folder] can be a link itself. Folders that can't be read are added to
/// [unreadable], with the reason.
Future<List<File>> _findBackups(
    Directory folder, List<String> unreadable) async {
  final files = <File>[];
  final scanRoot = _listingPath(folder.path);
  final original = scanRoot == folder.path ? null : path.normalize(folder.path);
  final folders = [Directory(scanRoot)];
  while (folders.isNotEmpty) {
    final entities = folders
        .removeLast()
        .list(recursive: true, followLinks: false)
        .handleError((Object error) => unreadable.add(failureReason(error)),
            test: (error) => error is FileSystemException);
    await for (final entity in entities) {
      if (entity is Link && await _isWindowsFolder(entity)) {
        folders.add(Directory(entity.path));
      } else if (entity is! Directory &&
          path.extension(entity.path).toLowerCase() == '.ttsmod' &&
          !isMacCompanion(entity.path) &&
          (entity is File || await FileSystemEntity.isFile(entity.path))) {
        // Keep the configured path for matching, cache keys and display.
        files.add(File(original == null
            ? entity.path
            : entity.path.replaceFirst(scanRoot, original)));
      }
    }
  }
  return files;
}

// Recursive Windows listings can fail at MAX_PATH even when individual files
// open normally. Use extended syntax only for ordinary absolute roots.
String _listingPath(String root) {
  if (!Platform.isWindows ||
      !path.isAbsolute(root) ||
      path.isRootRelative(root)) {
    return root;
  }
  final normalized = path.normalize(root);
  if (normalized.startsWith(r'\\?\') || normalized.startsWith(r'\\.\')) {
    return root;
  }
  if (normalized.startsWith(r'\\')) {
    return r'\\?\UNC\' + normalized.substring(2);
  }
  return r'\\?\' + normalized;
}

/// On Windows, Dart also lists some normal folders as links, such as the main
/// folder of OneDrive. Only those fail with this error, so that nothing else is
/// entered. There, `.` and `..` can be listed too, which would never end.
Future<bool> _isWindowsFolder(Link link) async {
  const notALink = 4390; // ERROR_NOT_A_REPARSE_POINT
  if (!Platform.isWindows ||
      const {'.', '..'}.contains(path.basename(link.path)) ||
      !await FileSystemEntity.isDirectory(link.path)) {
    return false;
  }
  try {
    await link.target();
    return false;
  } on FileSystemException catch (error) {
    return error.osError?.errorCode == notALink;
  }
}

class _FileMeta {
  final String filepath;
  final String filename;
  final String parentFolderName;
  final int lastModified;
  final int fileSize;

  _FileMeta({
    required this.filepath,
    required this.filename,
    required this.parentFolderName,
    required this.lastModified,
    required this.fileSize,
  });
}
