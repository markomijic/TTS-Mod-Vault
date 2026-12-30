import 'package:tts_mod_vault/src/assets/asset.dart';
import 'package:tts_mod_vault/src/assets/asset_index_state.dart'
    show ExistingAssetsListsState;
import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;
import 'package:tts_mod_vault/src/assets/asset_urls.dart'
    show EntryUrls, isAssetOfType;

class AssetLists {
  AssetLists({
    List<Asset>? assetBundles,
    List<Asset>? audio,
    List<Asset>? images,
    List<Asset>? models,
    List<Asset>? pdf,
  })  : _build = null,
        _filledTypes = null,
        _finished = [
          assetBundles ?? [],
          audio ?? [],
          images ?? [],
          models ?? [],
          pdf ?? [],
        ];

  /// Creates the assets when they are first read. A library refresh only needs
  /// their number, and most entries are never opened.
  ///
  /// [files] is the state of the folders at the refresh, so the lists always
  /// agree with the numbers counted then. All entries of a refresh must share
  /// the same [files]. Pass finished lists after a change to a single entry,
  /// otherwise every such change would keep one more index in memory.
  AssetLists.onDemand(
    EntryUrls urls,
    ExistingAssetsListsState files, {
    required bool ignoreAudio,
    required int this._filledTypes,
  })  : _build = (urls: urls, files: files, ignoreAudio: ignoreAudio),
        _finished = null;

  final ({EntryUrls urls, ExistingAssetsListsState files, bool ignoreAudio})?
      _build;

  /// One bit for each [AssetTypeEnum.index] with assets.
  final int? _filledTypes;

  final List<List<Asset>>? _finished;
  late final List<List<Asset>> _lists = _finished ?? _buildLists();

  List<Asset> get assetBundles => ofType(AssetTypeEnum.assetBundle);
  List<Asset> get audio => ofType(AssetTypeEnum.audio);
  List<Asset> get images => ofType(AssetTypeEnum.image);
  List<Asset> get models => ofType(AssetTypeEnum.model);
  List<Asset> get pdf => ofType(AssetTypeEnum.pdf);

  List<Asset> ofType(AssetTypeEnum type) => _lists[type.index];

  /// Cheaper than reading a list. Filters ask this for the whole library.
  bool hasType(AssetTypeEnum type) => switch (_filledTypes) {
        final int filled => filled & (1 << type.index) != 0,
        null => ofType(type).isNotEmpty,
      };

  List<List<Asset>> _buildLists() {
    final (:urls, :files, :ignoreAudio) = _build!;
    final lists = [for (final _ in AssetTypeEnum.values) <Asset>[]];
    urls.visit((name, from, to) {
      for (final type in AssetTypeEnum.values) {
        if (!isAssetOfType(name, type)) continue;
        if (ignoreAudio && type == AssetTypeEnum.audio) continue;
        final path = files.ofType(type).pathForUrl(urls.text, from, to);
        lists[type.index].add(Asset(
          url: urls.text.substring(from, to),
          fileExists: path != null,
          type: type,
          filePath: path,
        ));
      }
    });
    return lists;
  }
}
