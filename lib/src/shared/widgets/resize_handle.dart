import 'package:material_ui/material_ui.dart';

/// A thin line between two parts of the window that can be dragged.
class ResizeHandle extends StatelessWidget {
  const ResizeHandle({
    super.key,
    required this.axis,
    required this.onDrag,
    required this.onDone,
    this.isEnabled = true,
  });

  /// The size across the line.
  static const thickness = 9.0;

  /// The direction to drag in, across the line.
  final Axis axis;
  final ValueChanged<double> onDrag;
  final VoidCallback onDone;

  /// Only for the cursor, because a drag can still be going on.
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    const color = Colors.white54;
    final isHorizontal = axis == Axis.horizontal;
    final line = isHorizontal
        ? const SizedBox(
            width: thickness,
            child: Center(child: VerticalDivider(width: 1, color: color)),
          )
        : const SizedBox(
            height: thickness,
            child: Center(child: Divider(height: 1, color: color)),
          );

    void update(DragUpdateDetails details) => onDrag(details.primaryDelta!);
    void end(DragEndDetails _) => onDone();
    return MouseRegion(
      cursor: !isEnabled
          ? MouseCursor.defer
          : isHorizontal
          ? SystemMouseCursors.resizeColumn
          : SystemMouseCursors.resizeRow,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onHorizontalDragUpdate: isHorizontal ? update : null,
        onHorizontalDragEnd: isHorizontal ? end : null,
        onHorizontalDragCancel: isHorizontal ? onDone : null,
        onVerticalDragUpdate: isHorizontal ? null : update,
        onVerticalDragEnd: isHorizontal ? null : end,
        onVerticalDragCancel: isHorizontal ? null : onDone,
        child: line,
      ),
    );
  }
}
