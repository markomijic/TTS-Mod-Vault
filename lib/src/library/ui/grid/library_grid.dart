import 'package:tts_mod_vault/src/library/view_size.dart'
    show viewSizesProvider;
import 'package:flutter_hooks/flutter_hooks.dart' show useEffect, useMemoized;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, HookConsumer, ProviderListenableSelect, WidgetRef;
import 'package:hooks_riverpod/legacy.dart' show StateProvider;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/library/ui/grid/top_row.dart' show TopRow;
import 'package:tts_mod_vault/src/library/ui/use_reveal_scroll.dart'
    show useRevealScroll;
import 'package:tts_mod_vault/src/shared/widgets/scrollbar_strip.dart'
    show ScrollbarStrip;

class LibraryGrid<T> extends ConsumerWidget {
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
  Widget build(BuildContext context, WidgetRef ref) {
    final size = ref.watch(viewSizesProvider.select((sizes) => sizes.grid));
    final spacing = size.gridSpacing;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth - ScrollbarStrip.width;
        final columns = size.columns(width);
        return HookConsumer(
          builder: (context, ref, _) {
            final scroll = useRevealScroll(
              ref,
              toReveal,
              items,
              pathOf,
              columns,
            );
            final listener = onScroll;
            useEffect(() {
              if (listener == null) return null;
              scroll.addListener(listener);
              return () => scroll.removeListener(listener);
            }, [scroll, listener]);

            useMemoized(() => TopRow(), [items]).keep(
              scroll,
              items: items.length,
              columns: columns,
              width: width,
              height: constraints.maxHeight,
              spacing: spacing,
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
}
