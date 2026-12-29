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
  static const width = 14.0;

  /// The one that [child] scrolls with.
  final ScrollController controller;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: controller,
      thumbVisibility: true,
      child: Padding(
        padding: const EdgeInsets.only(right: width),
        // Without the second scrollbar that desktop platforms add.
        child: ScrollConfiguration(
          behavior:
              ScrollConfiguration.of(context).copyWith(scrollbars: false),
          child: child,
        ),
      ),
    );
  }
}
