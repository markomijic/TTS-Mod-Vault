import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/library/ui/list/mods_list_item.dart'
    show ModsListItem;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;

class ModsList extends ConsumerWidget {
  final List<Mod> mods;

  const ModsList({super.key, required this.mods});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView.builder(
      itemCount: mods.length,
      itemBuilder: (context, index) {
        return ModsListItem(mod: mods[index]);
      },
    );
  }
}
