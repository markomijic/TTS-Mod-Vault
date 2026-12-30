import 'dart:async' show Timer;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';

/// The space between two parts of the window, which can be dragged. It shows a
/// line while the pointer rests on it.
class ResizeHandle extends StatefulWidget {
  const ResizeHandle({
    super.key,
    required this.axis,
    required this.onDrag,
    required this.onDone,
    this.isEnabled = true,
  });

  /// The size across the line.
  static const thickness = 8.0;

  /// The direction to drag in, across the line.
  final Axis axis;
  final ValueChanged<double> onDrag;
  final VoidCallback onDone;

  /// Only for the cursor, because a drag can still be going on.
  final bool isEnabled;

  @override
  State<ResizeHandle> createState() => _ResizeHandleState();
}

class _ResizeHandleState extends State<ResizeHandle> {
  bool _isHovered = false;
  bool _isDragged = false;

  /// Waits until the pointer rests here, so that the line doesn't flash when it
  /// only crosses.
  Timer? _rest;

  void _onHover(bool isHovered) {
    _rest?.cancel();
    if (isHovered) {
      _rest = Timer(
        const Duration(milliseconds: 300),
        () => setState(() => _isHovered = true),
      );
    } else {
      setState(() => _isHovered = isHovered);
    }
  }

  @override
  void dispose() {
    _rest?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ResizeHandle(:axis, :onDrag, :isEnabled) = widget;
    final isHorizontal = axis == Axis.horizontal;
    void onDone() {
      setState(() => _isDragged = false);
      widget.onDone();
    }

    final isActive = isEnabled && (_isHovered || _isDragged);
    // Nothing at rest: a short grip looks like the scrollbar next to it.
    final line = Container(
      width: isHorizontal ? ResizeHandle.thickness : null,
      height: isHorizontal ? null : ResizeHandle.thickness,
      // As long as the panel it resizes, without the round corners.
      padding: isHorizontal
          ? const EdgeInsets.symmetric(horizontal: 3, vertical: 20)
          : const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
      child: AnimatedOpacity(
        opacity: isActive ? 1 : 0,
        duration: Duration(milliseconds: _isDragged ? 0 : 200),
        child: ColoredBox(color: VaultColors.accent),
      ),
    );

    void update(DragUpdateDetails details) {
      if (!_isDragged) setState(() => _isDragged = true);
      onDrag(details.primaryDelta!);
    }

    void end(DragEndDetails _) => onDone();
    return MouseRegion(
      onEnter: (_) => _onHover(true),
      onExit: (_) => _onHover(false),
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
