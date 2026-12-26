import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart'
    show StateNotifierProvider, StateProvider;
import 'package:tts_mod_vault/src/backups/archive/backup_contents.dart'
    show BackupFile, readBackupContents;
import 'package:tts_mod_vault/src/backups/backup.dart' show BackupNotifier;
import 'package:tts_mod_vault/src/backups/backup_state.dart' show BackupState;
import 'package:tts_mod_vault/src/backups/catalog/backup_cache.dart'
    show BackupCache;
import 'package:tts_mod_vault/src/backups/catalog/backup_sort_and_filter.dart'
    show BackupSortAndFilterNotifier;
import 'package:tts_mod_vault/src/backups/catalog/backup_sort_and_filter_state.dart'
    show BackupSortOptionEnum, BackupMatchStatusEnum, BackupSortAndFilterState;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:tts_mod_vault/src/backups/catalog/existing_backups.dart'
    show ExistingBackupsStateNotifier;
import 'package:tts_mod_vault/src/backups/catalog/existing_backups_state.dart'
    show ExistingBackupsState;
import 'package:tts_mod_vault/src/backups/restore/import_backup.dart'
    show ImportBackupNotifier;
import 'package:tts_mod_vault/src/backups/restore/import_backup_state.dart'
    show ImportBackupState;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show settingsProvider;

final backupsSearchQueryProvider = StateProvider<String>((ref) => '');

final backupCacheProvider = Provider((ref) => BackupCache());

final existingBackupsProvider =
    StateNotifierProvider<ExistingBackupsStateNotifier, ExistingBackupsState>(
      (ref) => ExistingBackupsStateNotifier(ref),
    );

final backupProvider = StateNotifierProvider<BackupNotifier, BackupState>(
  (ref) => BackupNotifier(ref),
);

final importBackupProvider =
    StateNotifierProvider<ImportBackupNotifier, ImportBackupState>(
      (ref) => ImportBackupNotifier(ref),
    );

final backupSortAndFilterProvider =
    StateNotifierProvider<
      BackupSortAndFilterNotifier,
      BackupSortAndFilterState
    >((ref) => BackupSortAndFilterNotifier(ref));

/// Every backup with the entry it belongs to, whatever the search and filters.
final matchedBackupsProvider = Provider.autoDispose<List<ExistingBackup>>((
  ref,
) {
  final catalog = ref.watch(existingBackupsProvider);
  final entries = ref.watch(modsProvider).value;
  if (entries == null || catalog.backups.isEmpty) return catalog.backups;
  final forceJsonName = ref.watch(
    settingsProvider.select((settings) => settings.forceBackupJsonFilename),
  );
  return catalog.withMatches(
    entries.mods.followedBy(entries.saves).followedBy(entries.savedObjects),
    forceJsonName: forceJsonName,
  );
});

/// Paths, in the order they were selected.
final selectedBackupPathsProvider = StateProvider<Set<String>>((ref) => {});

final selectedBackupsProvider = Provider.autoDispose<List<ExistingBackup>>((
  ref,
) {
  final paths = ref.watch(selectedBackupPathsProvider);
  if (paths.isEmpty) return const [];
  final byPath = {
    for (final backup in ref.watch(matchedBackupsProvider))
      backup.filepath: backup,
  };
  return [for (final path in paths) ?byPath[path]];
});

typedef BackupVersion = ({String path, int modified, int size});

/// Read again when the file changes, but not after a failure.
final backupContentsProvider = FutureProvider.autoDispose
    .family<List<BackupFile>, BackupVersion>(
      (ref, version) => readBackupContents(version.path),
      retry: (_, _) => null,
    );

final filteredBackupsProvider = Provider.autoDispose<List<ExistingBackup>>((
  ref,
) {
  final existingBackups = ref.watch(matchedBackupsProvider);
  final searchQuery = ref.watch(backupsSearchQueryProvider);
  final backupSortAndFilter = ref.watch(backupSortAndFilterProvider);

  final filtered = existingBackups.where((bk) {
    if (searchQuery.isNotEmpty &&
        !bk.filename.toLowerCase().contains(searchQuery.toLowerCase())) {
      return false;
    }

    if (backupSortAndFilter.filteredBackupFolders.isNotEmpty &&
        !backupSortAndFilter.filteredBackupFolders.contains(
          bk.parentFolderName,
        )) {
      return false;
    }

    if (backupSortAndFilter.filteredMatchStatuses.isNotEmpty) {
      final hasMatch = bk.matchingModFilepath != null;
      final matchesStatus =
          (backupSortAndFilter.filteredMatchStatuses.contains(
                BackupMatchStatusEnum.hasMatchingMod,
              ) &&
              hasMatch) ||
          (backupSortAndFilter.filteredMatchStatuses.contains(
                BackupMatchStatusEnum.noMatchingMod,
              ) &&
              !hasMatch);
      if (!matchesStatus) return false;
    }

    return true;
  }).toList();

  switch (backupSortAndFilter.sortOption) {
    case BackupSortOptionEnum.nameAsc:
      filtered.sort(
        (a, b) => a.filename.toLowerCase().compareTo(b.filename.toLowerCase()),
      );
    case BackupSortOptionEnum.nameDesc:
      filtered.sort(
        (a, b) => b.filename.toLowerCase().compareTo(a.filename.toLowerCase()),
      );
    case BackupSortOptionEnum.sizeDesc:
      filtered.sort((a, b) => b.fileSize.compareTo(a.fileSize));
    case BackupSortOptionEnum.sizeAsc:
      filtered.sort((a, b) => a.fileSize.compareTo(b.fileSize));
    case BackupSortOptionEnum.dateDesc:
      filtered.sort(
        (a, b) => b.lastModifiedTimestamp.compareTo(a.lastModifiedTimestamp),
      );
    case BackupSortOptionEnum.dateAsc:
      filtered.sort(
        (a, b) => a.lastModifiedTimestamp.compareTo(b.lastModifiedTimestamp),
      );
  }

  return filtered;
});
