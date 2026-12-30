import 'dart:async';

import 'package:flutter_hooks/flutter_hooks.dart'
    show HookWidget, useEffect, useRef, useValueNotifier;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/library/reveal_mod.dart'
    show modToRevealProvider;
import 'package:tts_mod_vault/src/library/ui/grid/library_grid.dart'
    show LibraryGrid;
import 'package:tts_mod_vault/src/library/ui/grid/mods_grid_card.dart'
    show ModsGridCard;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;

class ModsGrid extends HookWidget {
  final List<Mod> mods;

  const ModsGrid({super.key, required this.mods});

  @override
  Widget build(BuildContext context) {
    final badgeBlur = useValueNotifier(true);
    final restore = useRef<Timer?>(null);
    useEffect(
      () =>
          () => restore.value?.cancel(),
      const [],
    );

    void onScroll() {
      // Wheel ticks can start and stop in one frame. Keep blur off between ticks.
      if (restore.value == null) {
        scheduleMicrotask(() {
          if (context.mounted) badgeBlur.value = false;
        });
      }
      restore.value?.cancel();
      restore.value = Timer(const Duration(milliseconds: 120), () {
        restore.value = null;
        badgeBlur.value = true;
      });
    }

    return LibraryGrid<Mod>(
      items: mods,
      toReveal: modToRevealProvider,
      pathOf: (mod) => mod.jsonFilePath,
      onScroll: onScroll,
      card: (mod) => ModsGridCard(mod: mod, badgeBlur: badgeBlur),
    );
  }
}
