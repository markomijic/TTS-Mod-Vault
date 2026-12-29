import 'dart:math' show max;

import 'package:material_ui/material_ui.dart';

/// Keeps the top row of a grid of square cards in view when the width changes,
/// although the cards then have another size and other neighbors.
class TopRow {
  TopRow(this.spacing);

  final double spacing;

  /// The number of columns and the height of a row with the space below it.
  (int, double)? _layout;

  /// The first item of the row, and how much of the row's height is above the
  /// view. Kept until the user scrolls, so that dragging back and forth ends
  /// where it started.
  ({int item, double above})? _anchor;
  double? _offset;

  /// Call it during the layout, before the grid gets its new width.
  void keep(
    ScrollController scroll, {
    required int items,
    required int columns,
    required double width,
    required double height,
  }) {
    final before = _layout;
    final rowHeight = (width - spacing * (columns - 1)) / columns + spacing;
    _layout = (columns, rowHeight);
    if (before == null || before == _layout) return;
    if (items == 0 || !scroll.hasClients) return;

    final position = scroll.position;
    if (!position.hasPixels) return;
    var anchor = _anchor;
    if (anchor == null || position.pixels != _offset) {
      final (oldColumns, oldRowHeight) = before;
      final rows = position.pixels / oldRowHeight;
      // The next one when less than half of a row is still in view.
      final row = rows.round().clamp(0, (items - 1) ~/ oldColumns);
      anchor = _anchor = (item: row * oldColumns, above: rows - row);
    }
    final rowCount = (items / columns).ceil();
    final end = max(0.0, rowCount * rowHeight - spacing - height);
    final offset = ((anchor.item ~/ columns + anchor.above) * rowHeight)
        .clamp(0.0, end);
    // The grid is laid out right after this, so there is nothing to notify.
    position.correctPixels(offset);
    _offset = offset;
  }
}
