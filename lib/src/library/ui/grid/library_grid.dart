import 'package:flutter_hooks/flutter_hooks.dart'
    show useEffect, useMemoized;
import 'package:hooks_riverpod/hooks_riverpod.dart' show HookConsumer;
import 'package:hooks_riverpod/legacy.dart' show StateProvider;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/library/ui/grid/top_row.dart' show TopRow;
import 'package:tts_mod_vault/src/library/ui/use_reveal_scroll.dart'
    show useRevealScroll;
import 'package:tts_mod_vault/src/shared/widgets/scrollbar_strip.dart'
    show ScrollbarStrip;

class LibraryGrid<T> extends StatelessWidget {
  static const spacing = 20.0;

  final List<T> items;
  final StateProvider<String?> toReveal;
  final String Function(T) pathOf;
  final Widget Function(T) card;
  final VoidCallback? onScroll;

  const LibraryGrid({
    super.key,
    required this.items,
    required this.toReveal,
    required this.pathOf,
    required this.card,
    this.onScroll,
  });

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth - ScrollbarStrip.width;
      final columns = width > 500 ? width ~/ 220 : 1;
      return HookConsumer(
        builder: (context, ref, _) {
          final scroll = useRevealScroll(ref, toReveal, items, pathOf, columns);
          final listener = onScroll;
          useEffect(() {
            if (listener == null) return null;
            scroll.addListener(listener);
            return () => scroll.removeListener(listener);
          }, [scroll, listener]);

          useMemoized(() => TopRow(spacing), [items]).keep(
            scroll,
            items: items.length,
            columns: columns,
            width: width,
            height: constraints.maxHeight,
          );
          // The same one while only the width changes, so the cards get a new
          // size but aren't built again.
          final cards = useMemoized(
            () => SliverChildBuilderDelegate(
              (_, index) => card(items[index]),
              childCount: items.length,
            ),
            [items, card],
          );

          return ScrollbarStrip(
            controller: scroll,
            child: GridView.custom(
              controller: scroll,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                mainAxisSpacing: spacing,
                crossAxisSpacing: spacing,
                crossAxisCount: columns,
              ),
              childrenDelegate: cards,
            ),
          );
        },
      );
    },
  );
}
