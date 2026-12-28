import 'dart:async';

import 'package:flutter_hooks/flutter_hooks.dart' show useEffect, useValueNotifier;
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
    final scroll = useRevealScroll(
        ref, modToRevealProvider, mods, (mod) => mod.jsonFilePath, crossAxisCount);
    final badgeBlur = useValueNotifier(true);
    useEffect(() {
      Timer? restore;
      void onScroll() {
        // A wheel tick can start and stop in one frame. Keep the blur off
        // between ticks, including on cards built as they enter the viewport.
        if (restore == null) {
          scheduleMicrotask(() {
            if (context.mounted) badgeBlur.value = false;
          });
        }
        restore?.cancel();
        restore = Timer(const Duration(milliseconds: 120), () {
          restore = null;
          badgeBlur.value = true;
        });
      }

      scroll.addListener(onScroll);
      return () {
        scroll.removeListener(onScroll);
        restore?.cancel();
      };
    }, [scroll]);

    return GridView.builder(
      controller: scroll,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        crossAxisCount: crossAxisCount,
      ),
      itemCount: mods.length,
      itemBuilder: (context, index) {
        return ModsGridCard(mod: mods[index], badgeBlur: badgeBlur);
      },
    );
  }
}
