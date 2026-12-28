import 'package:flutter_hooks/flutter_hooks.dart' show useEffect;
import 'package:hooks_riverpod/hooks_riverpod.dart' show HookConsumer;
import 'package:hooks_riverpod/legacy.dart' show StateProvider;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/library/ui/use_reveal_scroll.dart'
    show useRevealScroll;

class LibraryGrid<T> extends StatelessWidget {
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
      final width = constraints.maxWidth;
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

          return GridView.builder(
            controller: scroll,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              crossAxisCount: columns,
            ),
            itemCount: items.length,
            itemBuilder: (_, index) => card(items[index]),
          );
        },
      );
    },
  );
}
