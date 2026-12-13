import 'dart:isolate' show SendPort;

import 'package:tts_mod_vault/src/state/enums/asset_type_enum.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/state/mods/mod_model.dart' show Mod;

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
  final int current;
  final int total;

  BackupProgressMessage(this.current, this.total);
}

// Data to send to isolate
class BackupIsolateData {
  final List<String> filePaths;
  final String targetBackupFilePath;
  final String modsParentPath;
  final String savesParentPath;
  final String savesPath;
  final SendPort sendPort;

  BackupIsolateData({
    required this.filePaths,
    required this.targetBackupFilePath,
    required this.modsParentPath,
    required this.savesParentPath,
    required this.savesPath,
    required this.sendPort,
  });
}

class FilepathsIsolateData {
  final Mod mod;
  final Map<AssetTypeEnum, String> directories;
  FilepathsIsolateData(this.mod, this.directories);
}
