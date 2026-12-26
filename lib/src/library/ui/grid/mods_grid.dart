import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/library/reveal_mod.dart'
    show modToRevealProvider;
import 'package:tts_mod_vault/src/library/ui/use_reveal_scroll.dart'
    show useRevealScroll;
import 'package:tts_mod_vault/src/library/ui/grid/mods_grid_card.dart'
    show ModsGridCard;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;

class ModsGrid extends StatelessWidget {
  final List<Mod> mods;

  const ModsGrid({super.key, required this.mods});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount =
            constraints.maxWidth > 500 ? constraints.maxWidth ~/ 220 : 1;

        return _Grid(mods: mods, crossAxisCount: crossAxisCount);
      },
    );
  }
}

class _Grid extends HookConsumerWidget {
  final List<Mod> mods;
  final int crossAxisCount;

  const _Grid({required this.mods, required this.crossAxisCount});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GridView.builder(
      controller: useRevealScroll(
          ref, modToRevealProvider, mods, (mod) => mod.jsonFilePath, crossAxisCount),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        crossAxisCount: crossAxisCount,
      ),
      itemCount: mods.length,
      itemBuilder: (context, index) {
        return ModsGridCard(mod: mods[index]);
      },
    );
  }
}
