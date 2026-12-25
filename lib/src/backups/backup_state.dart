import 'dart:isolate' show SendPort;

import 'package:tts_mod_vault/src/assets/asset.dart' show Asset;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/backups/creation/backup_target.dart'
    show FileVersion;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;

enum BackupResult { created, skipped, cancelled, failed }

class BackupOutcome {
  final BackupResult result;
  final Set<String> archivedPaths;

  const BackupOutcome.created(this.archivedPaths)
      : result = BackupResult.created;
  const BackupOutcome.skipped()
      : result = BackupResult.skipped,
        archivedPaths = const {};
  const BackupOutcome.cancelled()
      : result = BackupResult.cancelled,
        archivedPaths = const {};
  const BackupOutcome.failed()
      : result = BackupResult.failed,
        archivedPaths = const {};

  bool get created => result == BackupResult.created;
}

enum BackupStatusEnum {
  idle,
  awaitingBackupFolder,
  backingUp,
  verifying,
}

class BackupState {
  final BackupStatusEnum status;
  final int totalCount;
  final int currentCount;
  final String message;

  const BackupState({
    this.status = BackupStatusEnum.idle,
    this.totalCount = 0,
    this.currentCount = 0,
    this.message = "",
  });

  BackupState copyWith({
    BackupStatusEnum? status,
    int? totalCount,
    int? currentCount,
    String? message,
  }) {
    return BackupState(
      status: status ?? this.status,
      totalCount: totalCount ?? this.totalCount,
      currentCount: currentCount ?? this.currentCount,
      message: message ?? this.message,
    );
  }
}

class BackupProgressMessage {
  final BackupStatusEnum status;
  final int current;
  final int total;

  BackupProgressMessage(this.status, this.current, this.total);
}

// Data to send to isolate
class BackupIsolateData {
  final List<String> filePaths;
  final String targetBackupFilePath;
  final bool replaceExisting;
  final FileVersion? replaceOnly;
  final String modsParentPath;
  final String savesParentPath;
  final String savesPath;
  final SendPort sendPort;

  BackupIsolateData({
    required this.filePaths,
    required this.targetBackupFilePath,
    required this.replaceExisting,
    this.replaceOnly,
    required this.modsParentPath,
    required this.savesParentPath,
    required this.savesPath,
    required this.sendPort,
  });
}

/// What a worker needs to find the files of [Mod]. The entry itself can hold the
/// files of the whole library, which would be copied for every backup.
class FilepathsIsolateData {
  FilepathsIsolateData(Mod mod, this.directories)
      : jsonFilePath = mod.jsonFilePath,
        imageFilePath = mod.imageFilePath,
        assets = {
          for (final type in AssetTypeEnum.values)
            type: mod.getAssetsByType(type),
        };

  final String jsonFilePath;
  final String? imageFilePath;
  final Map<AssetTypeEnum, List<Asset>> assets;
  final Map<AssetTypeEnum, String> directories;
}
