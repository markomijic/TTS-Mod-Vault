import 'package:hooks_riverpod/hooks_riverpod.dart'
    show Notifier, NotifierProvider, ProviderListenableSelect, WidgetRef;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupsSearchQueryProvider, selectedBackupPathsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsSearchQueryProvider, multiModsProvider, selectedModTypeProvider;
import 'package:tts_mod_vault/src/library/mod.dart' show ModTypeEnum;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;

/// Whether the page shows the backups instead of the entries of
/// [selectedModTypeProvider].
final showBackupsProvider = NotifierProvider<ShowBackups, bool>(
  ShowBackups.new,
);

class ShowBackups extends Notifier<bool> {
  @override
  bool build() {
    // The selector has no Backups without a folder.
    ref.listen(directoriesProvider.select((dirs) => dirs.backupsDir), (
      _,
      folder,
    ) {
      if (folder.isNotEmpty || !state) return;
      state = false;
      ref.read(selectedModTypeProvider.notifier).state = ModTypeEnum.mod;
    });
    return false;
  }

  void set(bool value) => state = value;
}

/// Clears the search and the selection, as every change of the section does.
void showMods(WidgetRef ref, ModTypeEnum type) {
  ref.read(showBackupsProvider.notifier).set(false);
  ref.read(selectedModTypeProvider.notifier).state = type;
  _startOver(ref);
}

void showBackups(WidgetRef ref) {
  ref.read(showBackupsProvider.notifier).set(true);
  _startOver(ref);
}

void _startOver(WidgetRef ref) {
  ref.read(multiModsProvider.notifier).state = {};
  ref.read(modsSearchQueryProvider.notifier).state = '';
  ref.read(selectedBackupPathsProvider.notifier).state = {};
  ref.read(backupsSearchQueryProvider.notifier).state = '';
}
