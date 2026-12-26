import 'dart:convert' show utf8;

import 'package:crypto/crypto.dart' show sha256;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_lists.dart';
import 'package:tts_mod_vault/src/assets/asset.dart';
import 'package:tts_mod_vault/src/backups/backup_status.dart';
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart';
import 'package:tts_mod_vault/src/assets/asset_type.dart';
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

enum ModTypeEnum {
  mod,
  save,
  savedObject;

  String get label => switch (this) {
    mod => appText.modSingular,
    save => appText.saveSingular,
    savedObject => appText.savedObjectSingular,
  };

  /// Such as "1 mod" and "2 mods".
  String countLabel(int count) => switch (this) {
    mod => appText.modCount(count),
    save => appText.saveCount(count),
    savedObject => appText.savedObjectCount(count),
  };

  /// For several, as a title.
  String get titleLabel => switch (this) {
    mod => appText.modsTitle,
    save => appText.savesTitle,
    savedObject => appText.savedObjectsGroup,
  };

  /// For several.
  String get pluralLabel => switch (this) {
    mod => appText.modPlural,
    save => appText.savePlural,
    savedObject => appText.savedObjectPlural,
  };
}

enum AudioAssetVisibility { useGlobalSetting, alwaysShow, alwaysHide }

/// Scope records to the library location and entry kind. The digest keeps Hive
/// keys bounded even for long, non-ASCII paths. A slash separates this key
/// space from legacy filenames. Moving a file creates a new entry.
String libraryEntryKey(ModTypeEnum kind, String path) {
  final normalized = p.canonicalize(path);
  return 'v2/${kind.name}/${sha256.convert(utf8.encode(normalized))}';
}

class Mod {
  /// The same as [libraryEntryKey] for this entry. Hashing a path isn't free,
  /// so pass the key along when it's known.
  final String? _entryKey;
  late final String entryKey =
      _entryKey ?? libraryEntryKey(modType, jsonFilePath);
  final ModTypeEnum modType;
  final String jsonFilePath;
  final String jsonFileName;
  final String parentFolderName;
  final String saveName;
  late final String lowercaseSaveName = saveName.toLowerCase();
  final int createdAtTimestamp;
  final int lastModifiedTimestamp;
  final AssetLists assetLists;
  final int assetCount;
  final int existingAssetCount;
  final AudioAssetVisibility audioVisibility;
  final bool hasAudioAssets;
  final String? dateTimeStamp;
  final String? imageFilePath;
  final ExistingBackupStatusEnum backupStatus;
  final ExistingBackup? backup;
  final List<String>? invalidUrls;

  /// Tells entries with the same name apart. Saved objects can also have the
  /// same filename, in different folders.
  String get nameAndFile {
    final folder = p.basename(p.dirname(jsonFilePath));
    return '$saveName ($folder/${p.basename(jsonFilePath)})';
  }

  Mod({
    required this.modType,
    required this.jsonFilePath,
    required this.jsonFileName,
    required this.parentFolderName,
    required this.saveName,
    required this.backupStatus,
    required this.createdAtTimestamp,
    required this.lastModifiedTimestamp,
    required this.backup,
    required this.dateTimeStamp,
    required this.imageFilePath,
    required this.assetLists,
    required this.assetCount,
    required this.existingAssetCount,
    required this.audioVisibility,
    required this.hasAudioAssets,
    this.invalidUrls,
    this._entryKey,
  });

  factory Mod.fromInitial(
    InitialMod initial, {
    required AssetLists assetLists,
    required int assetCount,
    required int existingAssetCount,
    required int missingAssetCount,
    required AudioAssetVisibility audioVisibility,
    required bool hasAudioAssets,
    List<String>? invalidUrls,
    ExistingBackup? backup,
  }) {
    return Mod(
      entryKey: initial.entryKey,
      modType: initial.modType,
      jsonFilePath: initial.jsonFilePath,
      jsonFileName: initial.jsonFileName,
      parentFolderName: initial.parentFolderName,
      saveName: initial.saveName,
      createdAtTimestamp: initial.createdAtTimestamp,
      lastModifiedTimestamp: initial.lastModifiedTimestamp,
      dateTimeStamp: initial.dateTimeStamp,
      imageFilePath: initial.imageFilePath,
      backupStatus: initial.backupStatus,
      backup: backup,
      assetLists: assetLists,
      assetCount: assetCount,
      existingAssetCount: existingAssetCount,
      audioVisibility: audioVisibility,
      hasAudioAssets: hasAudioAssets,
      invalidUrls: invalidUrls,
    );
  }

  int get missingAssetCount => assetCount - existingAssetCount;

  int get missingInvalidAssetCount {
    if (invalidUrls == null) return 0;
    final invalid = invalidUrls!.toSet();
    return getAllAssets()
        .where((asset) => !asset.fileExists && invalid.contains(asset.url))
        .map((asset) => asset.url)
        .toSet()
        .length;
  }

  bool get isDownloadComplete {
    if (missingAssetCount <= 0) return true;
    if (invalidUrls == null) return false;

    final invalid = invalidUrls!.toSet();
    return getAllAssets()
        .where((asset) => !asset.fileExists)
        .every((asset) => invalid.contains(asset.url));
  }

  List<Asset> getAllAssets() {
    return [
      ...assetLists.assetBundles,
      ...assetLists.audio,
      ...assetLists.images,
      ...assetLists.models,
      ...assetLists.pdf,
    ];
  }

  List<Asset> getAssetsByType(AssetTypeEnum type) {
    return assetLists.ofType(type);
  }
}

class InitialMod {
  /// Changes with the time, size or embedded time of the file.
  final String revision;
  final int sizeBytes;

  late final String entryKey = libraryEntryKey(modType, jsonFilePath);
  final ModTypeEnum modType;
  final String jsonFilePath;
  final String jsonFileName;
  final String parentFolderName;
  final String saveName;
  final int createdAtTimestamp;
  final int lastModifiedTimestamp;
  final String? dateTimeStamp;
  final String? imageFilePath;
  final ExistingBackupStatusEnum backupStatus;

  InitialMod({
    required this.revision,
    required this.sizeBytes,
    required this.modType,
    required this.jsonFilePath,
    required this.jsonFileName,
    required this.parentFolderName,
    required this.saveName,
    required this.createdAtTimestamp,
    required this.lastModifiedTimestamp,
    required this.dateTimeStamp,
    required this.imageFilePath,
    required this.backupStatus,
  });
}
