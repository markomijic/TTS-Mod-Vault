import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/library/reveal_mod.dart'
    show modToRevealProvider;
import 'package:tts_mod_vault/src/library/ui/use_reveal_scroll.dart'
    show useRevealScroll;
import 'package:tts_mod_vault/src/library/ui/list/mods_list_item.dart'
    show ModsListItem;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;

class ModsList extends HookConsumerWidget {
  final List<Mod> mods;

  const ModsList({super.key, required this.mods});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView.builder(
      controller: useRevealScroll(
          ref, modToRevealProvider, mods, (mod) => mod.jsonFilePath, 1),
      itemCount: mods.length,
      itemBuilder: (context, index) {
        return ModsListItem(mod: mods[index]);
      },
    );
  }
}
