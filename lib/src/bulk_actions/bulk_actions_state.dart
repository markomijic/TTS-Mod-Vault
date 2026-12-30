import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

typedef BulkResult<T> = ({List<T> results, bool wasCancelled});

enum BulkActionsStatusEnum {
  idle,
  downloadAll,
  backupAll,
  updateUrls,
  downloadAndBackupAll,
  updateModsAll,
  importingBackups,
  deletingBackups,
  deleteAssetsAll,
  checkUrlsAll;
}

enum BulkBackupBehaviorEnum {
  skip,
  replace,
  replaceIfOutOfDate;

  String get label => switch (this) {
        skip => appText.skip,
        replace => appText.replace,
        replaceIfOutOfDate => appText.replaceIfOutOfDate,
      };
}

enum PostBackupDeletionEnum {
  none,
  deleteNonSharedAssets,
  deleteAllAssets;

  String get label => switch (this) {
        none => appText.none,
        deleteNonSharedAssets => appText.deleteNonSharedAssets,
        deleteAllAssets => appText.deleteAllAssets,
      };
}

class BulkActionsState {
  final BulkActionsStatusEnum status;
  final bool cancelledBulkAction;
  final int currentModNumber;
  final int totalModNumber;
  final String statusMessage;

  const BulkActionsState({
    this.status = BulkActionsStatusEnum.idle,
    this.cancelledBulkAction = false,
    this.currentModNumber = 0,
    this.totalModNumber = 0,
    this.statusMessage = "",
  });

  BulkActionsState copyWith({
    BulkActionsStatusEnum? status,
    bool? cancelledBulkAction,
    int? currentModNumber,
    int? totalModNumber,
    String? statusMessage,
  }) {
    return BulkActionsState(
      status: status ?? this.status,
      cancelledBulkAction: cancelledBulkAction ?? this.cancelledBulkAction,
      currentModNumber: currentModNumber ?? this.currentModNumber,
      totalModNumber: totalModNumber ?? this.totalModNumber,
      statusMessage: statusMessage ?? this.statusMessage,
    );
  }
}
