import 'package:flutter_hooks/flutter_hooks.dart'
    show useEffect, useScrollController;
import 'package:hooks_riverpod/hooks_riverpod.dart' show WidgetRef;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;
import 'package:tts_mod_vault/src/library/reveal_mod.dart'
    show modToRevealProvider;

/// Scrolls to the entry of [modToRevealProvider], in a scroll view that shows
/// [mods] in rows of the same height with [columns] each.
ScrollController useRevealScroll(WidgetRef ref, List<Mod> mods, int columns) {
  final scroll = useScrollController();
  final path = ref.watch(modToRevealProvider);

  useEffect(() {
    if (path == null) return null;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scroll.hasClients) return;
      final index = mods.indexWhere((mod) => mod.jsonFilePath == path);
      if (index >= 0) {
        final position = scroll.position;
        final rows = (mods.length / columns).ceil();
        final rowHeight =
            (position.maxScrollExtent + position.viewportDimension) / rows;
        final middle = (index ~/ columns + 0.5) * rowHeight;
        // Everything fits when there is nothing to scroll.
        scroll.jumpTo((middle - position.viewportDimension / 2)
            .clamp(0, position.maxScrollExtent));
      }
      ref.read(modToRevealProvider.notifier).state = null;
    });
    return null;
  }, [path, mods, columns]);

  return scroll;
}
