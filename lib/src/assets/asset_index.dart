import 'dart:io' show Directory, File;
import 'dart:isolate' show Isolate;

import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:hooks_riverpod/hooks_riverpod.dart' show Ref;
import 'package:hooks_riverpod/legacy.dart' show StateNotifier;
import 'package:path/path.dart' as path;
import 'package:tts_mod_vault/src/assets/asset_name.dart' show assetStemKey;
import 'package:tts_mod_vault/src/assets/asset_index_state.dart'
    show ExistingAssetsListsState;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;

class ExistingAssetsNotifier extends StateNotifier<ExistingAssetsListsState> {
  final Ref ref;

  ExistingAssetsNotifier(this.ref) : super(ExistingAssetsListsState.empty());

  Future<void> loadExistingAssetsLists() async {
    debugPrint('loadExistingAssetsLists - started at ${DateTime.now()}');

    final directoryPaths = {
      for (final type in AssetTypeEnum.values)
        type: ref.read(directoriesProvider.notifier).getDirectoryByType(type)
    };

    final futures = AssetTypeEnum.values.map((type) async {
      final directoryPath = directoryPaths[type] ?? '';

      final assetMap = await Isolate.run(
        () => _getDirectoryFileNamesAndPaths(directoryPath),
      );

      return (type, assetMap);
    });

    final results = await Future.wait(futures);

    final Map<AssetTypeEnum, Map<String, String>> resultMap = {
      for (final (type, assetMap) in results) type: assetMap
    };

    state = ExistingAssetsListsState(
      assetBundles: resultMap[AssetTypeEnum.assetBundle] ?? {},
      audio: resultMap[AssetTypeEnum.audio] ?? {},
      images: resultMap[AssetTypeEnum.image] ?? {},
      models: resultMap[AssetTypeEnum.model] ?? {},
      pdf: resultMap[AssetTypeEnum.pdf] ?? {},
    );

    debugPrint('loadExistingAssetsLists - finished at ${DateTime.now()}');
  }

  Future<void> setExistingAssetsListByType(AssetTypeEnum type) async {
    final directoryPath =
        ref.read(directoriesProvider.notifier).getDirectoryByType(type);

    final assetMap = await Isolate.run(
      () => _getDirectoryFileNamesAndPaths(directoryPath),
    );

    _updateStateByType(type, assetMap);
  }

  void addExistingAsset(AssetTypeEnum type, String filename, String filepath) {
    addExistingAssets(type, {filename: filepath});
  }

  void addExistingAssets(AssetTypeEnum type, Map<String, String> files) {
    if (files.isEmpty) return;
    _updateStateByType(type, {
      ..._getAssetMapByType(type),
      for (final entry in files.entries) assetStemKey(entry.key): entry.value,
    });
  }

  Map<String, String> _getAssetMapByType(AssetTypeEnum type) {
    return switch (type) {
      AssetTypeEnum.assetBundle => state.assetBundles,
      AssetTypeEnum.audio => state.audio,
      AssetTypeEnum.image => state.images,
      AssetTypeEnum.model => state.models,
      AssetTypeEnum.pdf => state.pdf,
    };
  }

  void _updateStateByType(AssetTypeEnum type, Map<String, String> assetMap) {
    state = switch (type) {
      AssetTypeEnum.assetBundle => state.copyWith(assetBundles: assetMap),
      AssetTypeEnum.audio => state.copyWith(audio: assetMap),
      AssetTypeEnum.image => state.copyWith(images: assetMap),
      AssetTypeEnum.model => state.copyWith(models: assetMap),
      AssetTypeEnum.pdf => state.copyWith(pdf: assetMap),
    };
  }

  bool doesAssetFileExist(String assetFileName, AssetTypeEnum type) {
    return _getAssetMapByType(type).containsKey(assetStemKey(assetFileName));
  }

  String? getAssetFilePath(String assetFilename, AssetTypeEnum type) {
    final filepath = _getAssetMapByType(type)[assetStemKey(assetFilename)];
    return filepath != null ? path.normalize(filepath) : null;
  }
}

///
/// Top-level function required by Isolate.run
/// Returns a map of filename -> filepath for O(1) lookups
///
Future<Map<String, String>> _getDirectoryFileNamesAndPaths(
    String dirPath) async {
  final directory = Directory(dirPath);

  if (!directory.existsSync()) {
    return <String, String>{};
  }

  final files = await directory
      .list()
      .where((entity) => entity is File)
      .cast<File>()
      .toList();

  final assetMap = <String, String>{};

  for (final file in files) {
    final filename = p.basenameWithoutExtension(file.path);
    assetMap[assetStemKey(filename)] = file.path;
  }

  return assetMap;
}
