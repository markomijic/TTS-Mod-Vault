import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart' show StateProvider;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show cleanupProvider, deleteAssetsProvider;
import 'package:tts_mod_vault/src/assets/cleanup/cleanup_state.dart'
    show CleanUpStatusEnum;
import 'package:tts_mod_vault/src/assets/deletion/delete_assets_state.dart'
    show DeleteAssetsStatusEnum;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show existingBackupsProvider, backupProvider;
import 'package:tts_mod_vault/src/backups/backup_state.dart'
    show BackupStatusEnum;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show BulkActionsStatusEnum;
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider, refreshingSharedAssetsProvider;

enum AppPage { mods, backups }

final selectedPageProvider = StateProvider<AppPage>((ref) => AppPage.mods);

final actionInProgressProvider = Provider<bool>((ref) {
  final modsAsyncValue = ref.watch(modsProvider);
  final downloadBusy = ref.watch(
    downloadProvider.select((s) => s.isDownloading || s.isCheckingUrls),
  );
  final bulkActionStatus = ref.watch(bulkActionsProvider).status;
  final cleanUpStatus = ref.watch(cleanupProvider).status;
  final deleteAssetsStatus = ref.watch(deleteAssetsProvider).status;
  final backupStatus = ref.watch(backupProvider).status;
  final deletingBackup = ref.watch(existingBackupsProvider).deletingBackup;
  final refreshingSharedAssets = ref.watch(refreshingSharedAssetsProvider);

  return deleteAssetsStatus != DeleteAssetsStatusEnum.idle ||
      cleanUpStatus != CleanUpStatusEnum.idle ||
      backupStatus != BackupStatusEnum.idle ||
      bulkActionStatus != BulkActionsStatusEnum.idle ||
      downloadBusy ||
      modsAsyncValue is AsyncLoading ||
      deletingBackup ||
      refreshingSharedAssets;
});
