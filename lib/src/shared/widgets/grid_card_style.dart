import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

BoxDecoration gridCardDecoration({
  required bool selected,
  required bool hovered,
}) => BoxDecoration(
  border: Border.all(
    width: 4,
    color: selected
        ? Colors.white
        : hovered
        ? Colors.white70
        : Colors.transparent,
  ),
);

class GridCardTitle extends StatelessWidget {
  final String title;
  final int? maxLines;

  const GridCardTitle(this.title, {super.key, this.maxLines});

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.bottomCenter,
    child: ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(4),
          color: Colors.black.withAlpha(140),
          child: Text(
            title,
            maxLines: maxLines,
            overflow: maxLines == null ? null : TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
      ),
    ),
  );
}
