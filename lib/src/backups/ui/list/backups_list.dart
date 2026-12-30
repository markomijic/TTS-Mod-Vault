import 'package:flutter_hooks/flutter_hooks.dart' show usePrevious;
import 'package:tts_mod_vault/src/library/ui/list/list_item_text.dart'
    show keepTopItem;
import 'package:tts_mod_vault/src/library/view_size.dart'
    show viewSizesProvider;
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, ProviderListenableSelect, WidgetRef;
import 'package:tts_mod_vault/src/backups/ui/list/backups_list_item.dart'
    show BackupsListItem;
import 'package:tts_mod_vault/src/backups/ui/select_backup.dart'
    show backupToRevealProvider;
import 'package:tts_mod_vault/src/library/ui/use_reveal_scroll.dart'
    show useRevealScroll;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:tts_mod_vault/src/shared/widgets/scrollbar_strip.dart'
    show ScrollbarStrip;

class BackupsList extends HookConsumerWidget {
  final List<ExistingBackup> backups;

  const BackupsList({super.key, required this.backups});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scroll = useRevealScroll(
      ref,
      backupToRevealProvider,
      backups,
      (backup) => backup.filepath,
      1,
    );

    final size = ref.watch(viewSizesProvider.select((sizes) => sizes.list));
    keepTopItem(scroll, usePrevious(size), size);

    return ScrollbarStrip(
      controller: scroll,
      child: ListView.builder(
        controller: scroll,
        itemCount: backups.length,
        // All have its height, so another size or a jump doesn't leave them at
        // their old places.
        prototypeItem: backups.isEmpty ? null : BackupsListItem(backup: backups.first),
        itemBuilder: (context, index) {
          return BackupsListItem(backup: backups[index]);
        },
      ),
    );
  }
}
