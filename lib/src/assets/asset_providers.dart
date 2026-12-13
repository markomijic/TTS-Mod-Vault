import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart'
    show StateNotifierProvider, StateProvider;
import 'package:tts_mod_vault/src/assets/asset_index.dart'
    show ExistingAssetsNotifier;
import 'package:tts_mod_vault/src/assets/asset_index_state.dart'
    show ExistingAssetsListsState;
import 'package:tts_mod_vault/src/assets/cleanup/cleanup.dart'
    show CleanupNotifier;
import 'package:tts_mod_vault/src/assets/cleanup/cleanup_state.dart'
    show CleanUpState;
import 'package:tts_mod_vault/src/assets/deletion/delete_assets.dart'
    show DeleteAssetsNotifier;
import 'package:tts_mod_vault/src/assets/deletion/delete_assets_state.dart'
    show DeleteAssetsState;

final selectedUrlProvider = StateProvider<String>((ref) => '');

final existingAssetListsProvider =
    StateNotifierProvider<ExistingAssetsNotifier, ExistingAssetsListsState>(
      (ref) => ExistingAssetsNotifier(ref),
    );

final cleanupProvider = StateNotifierProvider<CleanupNotifier, CleanUpState>(
  (ref) => CleanupNotifier(ref),
);

final deleteAssetsProvider =
    NotifierProvider<DeleteAssetsNotifier, DeleteAssetsState>(
      () => DeleteAssetsNotifier(),
    );
