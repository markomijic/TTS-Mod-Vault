import 'package:flutter_hooks/flutter_hooks.dart'
    show useEffect, useScrollController;
import 'package:hooks_riverpod/hooks_riverpod.dart' show WidgetRef;
import 'package:hooks_riverpod/legacy.dart' show StateProvider;
import 'package:material_ui/material_ui.dart';

/// Scrolls to the item whose path is in [toReveal], in a scroll view that shows
/// [items] in rows of the same height with [columns] each.
ScrollController useRevealScroll<T>(
  WidgetRef ref,
  StateProvider<String?> toReveal,
  List<T> items,
  String Function(T) pathOf,
  int columns,
) {
  final scroll = useScrollController();
  final path = ref.watch(toReveal);

  useEffect(() {
    if (path == null) return null;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scroll.hasClients) return;
      final index = items.indexWhere((item) => pathOf(item) == path);
      if (index >= 0) {
        final position = scroll.position;
        final rows = (items.length / columns).ceil();
        final rowHeight =
            (position.maxScrollExtent + position.viewportDimension) / rows;
        final middle = (index ~/ columns + 0.5) * rowHeight;
        // Everything fits when there is nothing to scroll.
        scroll.jumpTo((middle - position.viewportDimension / 2)
            .clamp(0, position.maxScrollExtent));
      }
      ref.read(toReveal.notifier).state = null;
    });
    return null;
  }, [path, items, columns]);

  return scroll;
}
