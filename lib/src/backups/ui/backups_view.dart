import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/backups/ui/grid/backups_grid.dart';
import 'package:tts_mod_vault/src/backups/ui/list/backups_list.dart';
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show filteredBackupsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show settingsProvider;

class BackupsView extends ConsumerWidget {
  const BackupsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final useBackupsListView = ref.watch(settingsProvider).useBackupsListView;
    final backups = ref.watch(filteredBackupsProvider);

    return useBackupsListView
        ? BackupsList(backups: backups)
        : BackupsGrid(backups: backups);
  }
}
