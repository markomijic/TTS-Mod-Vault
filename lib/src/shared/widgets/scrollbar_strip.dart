import 'package:material_ui/material_ui.dart';

/// Shows the scrollbar of [child] all the time, in a strip of its own on the
/// right. The strip is empty when there is nothing to scroll.
class ScrollbarStrip extends StatelessWidget {
  const ScrollbarStrip({
    super.key,
    required this.controller,
    required this.child,
  });

  /// The scrollbar with its margins, and a gap before it.
  static const width = 10.0;

  /// The one that [child] scrolls with.
  final ScrollController controller;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ScrollbarTheme(
      data: const ScrollbarThemeData(
        thickness: WidgetStatePropertyAll(6),
        crossAxisMargin: 2,
        mainAxisMargin: 0,
        radius: Radius.circular(3),
        thumbColor: WidgetStateProperty.fromMap({
          WidgetState.dragged: Colors.white70,
          WidgetState.hovered: Colors.white54,
          WidgetState.any: Colors.white30,
        }),
      ),
      child: Scrollbar(
        controller: controller,
        thumbVisibility: true,
        child: Padding(
          padding: EdgeInsets.only(right: width),
          // Without the second scrollbar that desktop platforms add.
          child: ScrollConfiguration(
            behavior: ScrollConfiguration.of(context)
                .copyWith(scrollbars: false),
            child: child,
          ),
        ),
      ),
    );
  }
}
