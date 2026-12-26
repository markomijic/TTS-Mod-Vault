import 'package:tts_mod_vault/src/assets/asset.dart';

enum DeleteAssetsStatusEnum {
  idle,
  scanning,
  awaitingConfirmation,
  deleting,
  completed,
  error,
}

class SharedAssetInfo {
  final int sharedWithMods;
  final int sharedWithSaves;
  final int sharedWithSavedObjects;
  final Map<String, List<String>>
      sharedAssetDetails; // assetUrl -> list of mod names

  const SharedAssetInfo({
    this.sharedWithMods = 0,
    this.sharedWithSaves = 0,
    this.sharedWithSavedObjects = 0,
    this.sharedAssetDetails = const {},
  });
}

class ScanResult {
  final List<Asset> filesToDelete;
  final List<Asset> sharedFilesToDelete;
  final SharedAssetInfo sharedAssetInfo;

  const ScanResult({
    required this.filesToDelete,
    required this.sharedFilesToDelete,
    required this.sharedAssetInfo,
  });
}

class DeleteAssetsState {
  final DeleteAssetsStatusEnum status;
  final List<Asset> filesToDelete;
  final List<Asset> sharedFilesToDelete;
  final SharedAssetInfo? sharedAssetInfo;

  const DeleteAssetsState({
    this.status = DeleteAssetsStatusEnum.idle,
    this.filesToDelete = const [],
    this.sharedFilesToDelete = const [],
    this.sharedAssetInfo,
  });

  DeleteAssetsState copyWith({
    DeleteAssetsStatusEnum? status,
    List<Asset>? filesToDelete,
    List<Asset>? sharedFilesToDelete,
    SharedAssetInfo? sharedAssetInfo,
  }) {
    return DeleteAssetsState(
      status: status ?? this.status,
      filesToDelete: filesToDelete ?? this.filesToDelete,
      sharedFilesToDelete: sharedFilesToDelete ?? this.sharedFilesToDelete,
      sharedAssetInfo: sharedAssetInfo ?? this.sharedAssetInfo,
    );
  }
}
