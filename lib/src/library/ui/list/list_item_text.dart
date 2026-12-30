import 'dart:math' show max, min;

import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/library/view_size.dart' show ViewSize;

/// The name in a list, with [info] below it. The small size has both in one
/// line.
class ListItemText extends StatelessWidget {
  const ListItemText({
    super.key,
    required this.size,
    required this.name,
    required this.nameSize,
    required this.info,
  });

  final ViewSize size;
  final String name;

  /// The font size of the name in the large size.
  final double nameSize;
  final Widget info;

  static double infoSize(ViewSize size) => size == ViewSize.large ? 20 : 15;

  @override
  Widget build(BuildContext context) {
    final isSmall = size == ViewSize.small;
    final text = Text(
      name,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: switch (size) {
          ViewSize.small => 16,
          ViewSize.medium => 18,
          ViewSize.large => nameSize,
        },
        fontWeight: FontWeight.w500,
      ),
    );
    return isSmall
        ? Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Row(
              spacing: 8,
              children: [
                Expanded(child: text),
                info,
              ],
            ),
          )
        : Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [text, info],
          );
  }
}

/// Keeps the item at the top of a list where it is when the size changes.
void keepTopItem(ScrollController scroll, ViewSize? before, ViewSize now) {
  if (before == null || before == now || !scroll.hasClients) return;
  final position = scroll.position;
  if (!position.hasPixels) return;
  const margins = 4;
  // The list is laid out right after this, so there is nothing to notify.
  final change = (now.listCover + margins) / (before.listCover + margins);
  final viewport = position.viewportDimension;
  final end = (position.maxScrollExtent + viewport) * change - viewport;
  position.correctPixels(min(position.pixels * change, max(0, end)));
}
