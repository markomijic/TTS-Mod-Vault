import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/backups/ui/list/backups_list_item.dart'
    show BackupsListItem;
import 'package:tts_mod_vault/src/backups/ui/select_backup.dart'
    show backupToRevealProvider;
import 'package:tts_mod_vault/src/library/ui/use_reveal_scroll.dart'
    show useRevealScroll;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;

class BackupsList extends HookConsumerWidget {
  final List<ExistingBackup> backups;

  const BackupsList({super.key, required this.backups});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView.builder(
      controller: useRevealScroll(
          ref, backupToRevealProvider, backups, (backup) => backup.filepath, 1),
      itemCount: backups.length,
      itemBuilder: (context, index) {
        return BackupsListItem(backup: backups[index]);
      },
    );
  }
}
