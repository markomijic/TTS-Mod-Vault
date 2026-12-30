import 'dart:isolate' show Isolate;

import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:hooks_riverpod/hooks_riverpod.dart' show Ref;
import 'package:hooks_riverpod/legacy.dart' show StateNotifier;
import 'package:tts_mod_vault/src/assets/asset_folder_worker.dart'
    show AssetFolderResult, AssetFolderWorker;
import 'package:tts_mod_vault/src/assets/asset_urls.dart' show EntryUrls;
import 'package:tts_mod_vault/src/assets/asset_file_map.dart'
    show AssetFileMap;
import 'package:tts_mod_vault/src/assets/asset_name.dart' show assetStemKey;
import 'package:tts_mod_vault/src/assets/folder_listing.dart'
    show listFileNames;
import 'package:tts_mod_vault/src/assets/asset_index_state.dart'
    show ExistingAssetsListsState;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;

/// How many assets each entry of a library has.
class AssetSummary {
  AssetSummary(this.files, this._byType);

  final ExistingAssetsListsState files;

  /// In the order of [AssetTypeEnum].
  final List<AssetFolderResult> _byType;

  /// Folders that couldn't be listed, with the reason.
  List<String> get failures =>
      [for (final result in _byType) ?result.failure];

  ({int count, int existing, bool hasAudio, int filledTypes}) of(
    int entry, {
    required bool ignoreAudio,
  }) {
    var count = 0, existing = 0, filledTypes = 0;
    for (final type in AssetTypeEnum.values) {
      if (ignoreAudio && type == AssetTypeEnum.audio) continue;
      final result = _byType[type.index];
      final used = result.used[entry];
      count += used;
      existing += result.existing[entry];
      if (used > 0) filledTypes |= 1 << type.index;
    }
    return (
      count: count,
      existing: existing,
      // Regardless of the setting
      hasAudio: _byType[AssetTypeEnum.audio.index].used[entry] > 0,
      filledTypes: filledTypes,
    );
  }
}

/// A scan of all asset folders. End it with either [finish] or [cancel].
class AssetFoldersScan {
  AssetFoldersScan(this._workers, this._publish);

  final List<AssetFolderWorker> _workers;
  final void Function(ExistingAssetsListsState) _publish;

  /// Counts the files that each of [entries] uses, once the folders are listed.
  void add(List<EntryUrls> entries) {
    for (final worker in _workers) {
      worker.add(entries);
    }
  }

  /// Publishes the files. The summary has the entries in the order of [add].
  Future<AssetSummary> finish() async {
    final results =
        await Future.wait([for (final worker in _workers) worker.finish()]);
    final [assetBundles, audio, images, models, pdf] = results;
    final files = ExistingAssetsListsState(
      assetBundles: assetBundles.files,
      audio: audio.files,
      images: images.files,
      models: models.files,
      pdf: pdf.files,
    );
    _publish(files);
    return AssetSummary(files, results);
  }

  /// Ends the workers, if they still run.
  void cancel() {
    for (final worker in _workers) {
      worker.cancel();
    }
  }
}

class ExistingAssetsNotifier extends StateNotifier<ExistingAssetsListsState> {
  final Ref ref;

  ExistingAssetsNotifier(this.ref) : super(ExistingAssetsListsState.empty());

  /// Lists all asset folders. The log says which ones can't be read.
  Future<void> loadExistingAssetsLists() async {
    final summary = await startLoading().finish();
    for (final reason in summary.failures) {
      ref
          .read(logProvider.notifier)
          .warning(appText.assetFolderUnreadable(reason));
    }
  }

  /// Starts to list all asset folders in workers.
  AssetFoldersScan startLoading() {
    debugPrint('loadExistingAssetsLists - started at ${DateTime.now()}');
    final directories = ref.read(directoriesProvider.notifier);
    return AssetFoldersScan([
      for (final type in AssetTypeEnum.values)
        AssetFolderWorker(type, directories.getDirectoryByType(type))
    ], (files) {
      state = files;
      debugPrint('loadExistingAssetsLists - finished at ${DateTime.now()}');
    });
  }

  Future<void> setExistingAssetsListByType(AssetTypeEnum type) async {
    final directoryPath =
        ref.read(directoriesProvider.notifier).getDirectoryByType(type);

    state = state.withType(type, await _listAssetFiles(directoryPath));
  }

  void addExistingAsset(AssetTypeEnum type, String filename, String filepath) {
    addExistingAssets(type, {filename: filepath});
  }

  void addExistingAssets(AssetTypeEnum type, Map<String, String> files) {
    if (files.isEmpty) return;
    state = state.withType(type, state.ofType(type).withFiles(files));
  }

  bool doesAssetFileExist(String assetFileName, AssetTypeEnum type) {
    return state.ofType(type).containsKey(assetStemKey(assetFileName));
  }
}

Future<AssetFileMap> _listAssetFiles(String directoryPath) => Isolate.run(
    () async => AssetFileMap.of(await listFileNames(directoryPath)));
