import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

enum BackupSortOptionEnum {
  nameAsc('A-Z'),
  nameDesc('Z-A'),
  sizeDesc('Largest'),
  sizeAsc('Smallest'),
  dateDesc('Newest'),
  dateAsc('Oldest');

  const BackupSortOptionEnum(this.storedName);

  /// In the settings file. It stays the same in every language.
  final String storedName;

  String get label => switch (this) {
    nameAsc => appText.nameAscending,
    nameDesc => appText.nameDescending,
    sizeDesc => appText.largest,
    sizeAsc => appText.smallest,
    dateDesc => appText.newest,
    dateAsc => appText.oldest,
  };

  static BackupSortOptionEnum fromStoredName(String name) {
    for (BackupSortOptionEnum option in BackupSortOptionEnum.values) {
      if (option.storedName == name) return option;
    }
    return nameAsc;
  }
}

enum BackupMatchStatusEnum {
  hasMatchingMod,
  noMatchingMod;

  String get label => switch (this) {
    hasMatchingMod => appText.hasMatchingMod,
    noMatchingMod => appText.noMatchingMod,
  };
}

class BackupSortAndFilterState {
  final BackupSortOptionEnum sortOption;
  final Set<String> backupFolders;
  final Set<String> filteredBackupFolders;
  final Set<BackupMatchStatusEnum> filteredMatchStatuses;

  const BackupSortAndFilterState({
    required this.sortOption,
    required this.backupFolders,
    required this.filteredBackupFolders,
    required this.filteredMatchStatuses,
  });

  factory BackupSortAndFilterState.initial([
    BackupSortOptionEnum sortOption = BackupSortOptionEnum.nameAsc,
  ]) {
    return BackupSortAndFilterState(
      sortOption: sortOption,
      backupFolders: const {},
      filteredBackupFolders: const {},
      filteredMatchStatuses: const {},
    );
  }

  BackupSortAndFilterState copyWith({
    BackupSortOptionEnum? sortOption,
    Set<String>? backupFolders,
    Set<String>? filteredBackupFolders,
    Set<BackupMatchStatusEnum>? filteredMatchStatuses,
  }) {
    return BackupSortAndFilterState(
      sortOption: sortOption ?? this.sortOption,
      backupFolders: backupFolders ?? this.backupFolders,
      filteredBackupFolders:
          filteredBackupFolders ?? this.filteredBackupFolders,
      filteredMatchStatuses:
          filteredMatchStatuses ?? this.filteredMatchStatuses,
    );
  }
}
