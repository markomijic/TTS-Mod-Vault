import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:tts_mod_vault/src/settings/url_replacement_preset.dart'
    show UrlReplacementPreset;
import 'package:tts_mod_vault/src/backups/catalog/backup_sort_and_filter_state.dart'
    show BackupSortOptionEnum;
import 'package:tts_mod_vault/src/library/filtering/sort_and_filter_state.dart'
    show SortOptionEnum;

class SettingsState {
  static const minAssetUrlFontSize = 8.0;
  static const maxAssetUrlFontSize = 32.0;
  static const maxConcurrentDownloads = 99;

  final bool useModsListView;
  final bool useBackupsListView;
  final bool showTitleOnCards;
  final bool showCompleteTick;
  final bool checkForUpdatesOnStart;
  final int concurrentDownloads;
  final bool showSavedObjects;
  final bool showBackupState;
  final SortOptionEnum defaultSortOption;
  final BackupSortOptionEnum defaultBackupSortOption;
  final bool forceBackupJsonFilename;
  final bool ignoreAudioAssets;
  final bool allowCustomSavesFolder;
  final List<UrlReplacementPreset> urlReplacementPresets;
  final double assetUrlFontSize;
  final List<String> ignoredSubfolders;
  final List<String> ignoredDomains;
  final bool showPdfThumbnails;

  const SettingsState({
    required this.useModsListView,
    required this.useBackupsListView,
    required this.showTitleOnCards,
    required this.showCompleteTick,
    required this.checkForUpdatesOnStart,
    required this.concurrentDownloads,
    required this.showSavedObjects,
    required this.showBackupState,
    required this.defaultSortOption,
    required this.defaultBackupSortOption,
    required this.forceBackupJsonFilename,
    required this.ignoreAudioAssets,
    required this.allowCustomSavesFolder,
    required this.assetUrlFontSize,
    required this.urlReplacementPresets,
    required this.ignoredSubfolders,
    required this.ignoredDomains,
    required this.showPdfThumbnails,
  });

  factory SettingsState.defaultState() {
    return SettingsState(
      useModsListView: false,
      useBackupsListView: false,
      showTitleOnCards: false,
      showCompleteTick: false,
      checkForUpdatesOnStart: true,
      concurrentDownloads: 5,
      showSavedObjects: false,
      showBackupState: true,
      defaultSortOption: SortOptionEnum.alphabeticalAsc,
      defaultBackupSortOption: BackupSortOptionEnum.nameAsc,
      forceBackupJsonFilename: false,
      ignoreAudioAssets: true,
      allowCustomSavesFolder: false,
      assetUrlFontSize: 12,
      urlReplacementPresets: const [],
      ignoredSubfolders: const [],
      ignoredDomains: const [],
      showPdfThumbnails: false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'useModsListView': useModsListView,
      'useBackupsListView': useBackupsListView,
      'showTitleOnCards': showTitleOnCards,
      'showCompleteTick': showCompleteTick,
      'checkForUpdatesOnStart': checkForUpdatesOnStart,
      'concurrentDownloads': concurrentDownloads,
      'showSavedObjects': showSavedObjects,
      'showBackupState': showBackupState,
      'defaultSortOption': defaultSortOption.storedName,
      'defaultBackupSortOption': defaultBackupSortOption.storedName,
      'forceBackupJsonFilename': forceBackupJsonFilename,
      'ignoreAudioAssets': ignoreAudioAssets,
      'allowCustomSavesFolder': allowCustomSavesFolder,
      'urlReplacementPresets':
          urlReplacementPresets.map((p) => p.toJson()).toList(),
      'assetUrlFontSize': assetUrlFontSize,
      'ignoredSubfolders': ignoredSubfolders,
      'ignoredDomains': ignoredDomains,
      'showPdfThumbnails': showPdfThumbnails,
    };
  }

  /// The same settings with another view of the entries or the backups.
  SettingsState withListView({bool? mods, bool? backups}) =>
      SettingsState.fromJson({
        ...toJson(),
        'useModsListView': mods ?? useModsListView,
        'useBackupsListView': backups ?? useBackupsListView,
      });

  SettingsState withAssetUrlFontSize(double size) =>
      SettingsState.fromJson({...toJson(), 'assetUrlFontSize': size});

  factory SettingsState.fromJson(Map<String, dynamic> json) {
    return SettingsState(
      useModsListView: _parseBool(json['useModsListView'], false),
      useBackupsListView: _parseBool(json['useBackupsListView'], false),
      showTitleOnCards: _parseBool(json['showTitleOnCards'], false),
      showCompleteTick: _parseBool(json['showCompleteTick'], false),
      checkForUpdatesOnStart: _parseBool(json['checkForUpdatesOnStart'], true),
      concurrentDownloads: _parseInt(json['concurrentDownloads'], 5)
          .clamp(1, maxConcurrentDownloads),
      showSavedObjects: _parseBool(json['showSavedObjects'], false),
      showBackupState: _parseBool(json['showBackupState'], true),
      defaultSortOption: _parseSortOptionEnum(
          json['defaultSortOption'], SortOptionEnum.alphabeticalAsc),
      defaultBackupSortOption: _parseBackupSortOptionEnum(
          json['defaultBackupSortOption'], BackupSortOptionEnum.nameAsc),
      forceBackupJsonFilename:
          _parseBool(json['forceBackupJsonFilename'], false),
      ignoreAudioAssets: _parseBool(json['ignoreAudioAssets'], true),
      allowCustomSavesFolder: _parseBool(json['allowCustomSavesFolder'], false),
      urlReplacementPresets: _parsePresetList(json['urlReplacementPresets']),
      assetUrlFontSize: _parseDouble(json['assetUrlFontSize'], 12.0)
          .clamp(minAssetUrlFontSize, maxAssetUrlFontSize),
      ignoredSubfolders: _parseStringList(json['ignoredSubfolders']),
      ignoredDomains: _parseStringList(json['ignoredDomains']),
      showPdfThumbnails: _parseBool(json['showPdfThumbnails'], false),
    );
  }

  static BackupSortOptionEnum _parseBackupSortOptionEnum(
      dynamic value, BackupSortOptionEnum defaultValue) {
    if (value == null) return defaultValue;
    if (value is String) return BackupSortOptionEnum.fromStoredName(value);
    return defaultValue;
  }

  static SortOptionEnum _parseSortOptionEnum(
      dynamic value, SortOptionEnum defaultValue) {
    if (value == null) return defaultValue;
    if (value is String) {
      return SortOptionEnum.fromStoredName(value);
    }
    return defaultValue;
  }

  static bool _parseBool(dynamic value, bool defaultValue) {
    if (value == null) return defaultValue;
    if (value is bool) return value;
    if (value is String) {
      return value.toLowerCase() == 'true';
    }
    return defaultValue;
  }

  static int _parseInt(dynamic value, int defaultValue) {
    if (value == null) return defaultValue;
    if (value is int) return value;
    if (value is String) {
      return int.tryParse(value) ?? defaultValue;
    }
    return defaultValue;
  }

  static double _parseDouble(dynamic value, double defaultValue) {
    if (value == null) return defaultValue;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      return double.tryParse(value) ?? defaultValue;
    }
    return defaultValue;
  }

  static List<UrlReplacementPreset> _parsePresetList(dynamic value) {
    if (value == null) return [];
    if (value is! List) return [];

    return value
        .map((item) {
          try {
            if (item is Map<String, dynamic>) {
              return UrlReplacementPreset.fromJson(item);
            }
          } catch (e) {
            debugPrint('Failed to parse preset: $e');
          }
          return null;
        })
        .whereType<UrlReplacementPreset>()
        .toList();
  }

  static List<String> _parseStringList(dynamic value) {
    if (value == null) return [];
    if (value is! List) return [];

    return value.map((item) => item?.toString()).whereType<String>().toList();
  }
}
