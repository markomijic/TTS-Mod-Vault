import 'package:hooks_riverpod/hooks_riverpod.dart'
    show Notifier, NotifierProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

/// How much of the page's width the asset view gets, if the window has room for
/// it. The entries and the backups share it. It is kept between starts.
final assetViewShareProvider =
    NotifierProvider<AssetViewShare, double>(AssetViewShare.new);

class AssetViewShare extends Notifier<double> {
  static const standard = 1 / 3;

  @override
  double build() {
    final saved = ref.watch(storageProvider).getAssetViewShare();
    return saved != null && saved > 0 && saved < 1 ? saved : standard;
  }

  Future<void> set(double share) {
    state = share;
    return ref.read(storageProvider).saveAssetViewShare(share);
  }
}
