import 'package:tts_mod_vault/src/assets/asset_file_map.dart'
    show AssetFileMap;
import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;

class ExistingAssetsListsState {
  // Maps: filename -> filepath for O(1) lookups
  final AssetFileMap assetBundles;
  final AssetFileMap audio;
  final AssetFileMap images;
  final AssetFileMap models;
  final AssetFileMap pdf;

  ExistingAssetsListsState({
    required this.assetBundles,
    required this.audio,
    required this.images,
    required this.models,
    required this.pdf,
  });

  factory ExistingAssetsListsState.empty() {
    final none = AssetFileMap.empty();
    return ExistingAssetsListsState(
      assetBundles: none,
      audio: none,
      images: none,
      models: none,
      pdf: none,
    );
  }

  AssetFileMap ofType(AssetTypeEnum type) => switch (type) {
        AssetTypeEnum.assetBundle => assetBundles,
        AssetTypeEnum.audio => audio,
        AssetTypeEnum.image => images,
        AssetTypeEnum.model => models,
        AssetTypeEnum.pdf => pdf,
      };

  ExistingAssetsListsState withType(AssetTypeEnum type, AssetFileMap files) {
    AssetFileMap pick(AssetTypeEnum other) =>
        other == type ? files : ofType(other);
    return ExistingAssetsListsState(
      assetBundles: pick(AssetTypeEnum.assetBundle),
      audio: pick(AssetTypeEnum.audio),
      images: pick(AssetTypeEnum.image),
      models: pick(AssetTypeEnum.model),
      pdf: pick(AssetTypeEnum.pdf),
    );
  }
}
