import 'package:tts_mod_vault/src/backups/backup_status.dart'
    show ExistingBackupStatusEnum;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

enum FilterAssetsEnum {
  missing,
  complete,
  assetBundle,
  audio,
  image,
  model,
  pdf;

  String get label => switch (this) {
    missing => appText.missing,
    complete => appText.complete,
    assetBundle => appText.assetbundles,
    audio => appText.audio,
    image => appText.images,
    model => appText.models,
    pdf => appText.pdf,
  };
}

class SortAndFilterState {
  final Set<String> modsFolders;
  final Set<String> savesFolders;
  final Set<String> savedObjectsFolders;

  // Filtered versions
  final Set<String> filteredModsFolders;
  final Set<String> filteredSavesFolders;
  final Set<String> filteredSavedObjectsFolders;
  final Set<FilterAssetsEnum> filteredAssets;
  final Set<ExistingBackupStatusEnum> filteredBackupStatuses;
  final bool filterHasAudio;

  // Sort
  final SortOptionEnum sortOption;

  const SortAndFilterState({
    required this.modsFolders,
    required this.savesFolders,
    required this.savedObjectsFolders,
    required this.filteredModsFolders,
    required this.filteredSavesFolders,
    required this.filteredSavedObjectsFolders,
    required this.filteredAssets,
    required this.filteredBackupStatuses,
    this.filterHasAudio = false,
    required this.sortOption,
  });

  factory SortAndFilterState.emptyFilters(SortOptionEnum sortOption) {
    return SortAndFilterState(
      modsFolders: {},
      savesFolders: {},
      savedObjectsFolders: {},
      filteredModsFolders: {},
      filteredSavesFolders: {},
      filteredSavedObjectsFolders: {},
      filteredAssets: {},
      filteredBackupStatuses: {},
      filterHasAudio: false,
      sortOption: sortOption,
    );
  }

  SortAndFilterState copyWith({
    Set<String>? modsFolders,
    Set<String>? savesFolders,
    Set<String>? savedObjectsFolders,
    Set<String>? filteredModsFolders,
    Set<String>? filteredSavesFolders,
    Set<String>? filteredSavedObjectsFolders,
    Set<FilterAssetsEnum>? filteredAssets,
    Set<ExistingBackupStatusEnum>? filteredBackupStatuses,
    bool? filterHasAudio,
    SortOptionEnum? sortOption,
  }) {
    return SortAndFilterState(
      modsFolders: modsFolders ?? this.modsFolders,
      savesFolders: savesFolders ?? this.savesFolders,
      savedObjectsFolders: savedObjectsFolders ?? this.savedObjectsFolders,
      filteredModsFolders: filteredModsFolders ?? this.filteredModsFolders,
      filteredSavesFolders: filteredSavesFolders ?? this.filteredSavesFolders,
      filteredSavedObjectsFolders:
          filteredSavedObjectsFolders ?? this.filteredSavedObjectsFolders,
      filteredAssets: filteredAssets ?? this.filteredAssets,
      filteredBackupStatuses:
          filteredBackupStatuses ?? this.filteredBackupStatuses,
      filterHasAudio: filterHasAudio ?? this.filterHasAudio,
      sortOption: sortOption ?? this.sortOption,
    );
  }
}

enum SortOptionEnum {
  alphabeticalAsc('A-Z'),
  dateCreatedDesc('Newest'),
  lastModifiedDesc('Recently updated'),
  missingAssets('Missing assets');

  /// In the settings file. It stays the same in every language.
  final String storedName;

  String get label => switch (this) {
    alphabeticalAsc => appText.nameAscending,
    dateCreatedDesc => appText.newest,
    lastModifiedDesc => appText.recentlyUpdated,
    missingAssets => appText.missingAssets,
  };
  const SortOptionEnum(this.storedName);

  static SortOptionEnum fromStoredName(String name) {
    for (SortOptionEnum option in SortOptionEnum.values) {
      if (option.storedName == name) {
        return option;
      }
    }
    return alphabeticalAsc;
  }
}
