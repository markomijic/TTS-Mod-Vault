import 'package:flutter_hooks/flutter_hooks.dart' show usePrevious;
import 'package:tts_mod_vault/src/library/ui/list/list_item_text.dart'
    show keepTopItem;
import 'package:tts_mod_vault/src/library/view_size.dart'
    show viewSizesProvider;
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, ProviderListenableSelect, WidgetRef;
import 'package:tts_mod_vault/src/library/reveal_mod.dart'
    show modToRevealProvider;
import 'package:tts_mod_vault/src/library/ui/use_reveal_scroll.dart'
    show useRevealScroll;
import 'package:tts_mod_vault/src/library/ui/list/mods_list_item.dart'
    show ModsListItem;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;
import 'package:tts_mod_vault/src/shared/widgets/scrollbar_strip.dart'
    show ScrollbarStrip;

class ModsList extends HookConsumerWidget {
  final List<Mod> mods;

  const ModsList({super.key, required this.mods});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scroll = useRevealScroll(
      ref,
      modToRevealProvider,
      mods,
      (mod) => mod.jsonFilePath,
      1,
    );

    final size = ref.watch(viewSizesProvider.select((sizes) => sizes.list));
    keepTopItem(scroll, usePrevious(size), size);

    return ScrollbarStrip(
      controller: scroll,
      child: ListView.builder(
        controller: scroll,
        itemCount: mods.length,
        // All have its height, so another size or a jump doesn't leave them at
        // their old places.
        prototypeItem: mods.isEmpty ? null : ModsListItem(mod: mods.first),
        itemBuilder: (context, index) {
          return ModsListItem(mod: mods[index]);
        },
      ),
    );
  }
}
