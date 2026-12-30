import 'package:material_ui/material_ui.dart';

/// Every color with a role in the look of the app. Text and icons with the
/// color of the theme, and colors that say something about a file, such as
/// green and red, aren't here.
abstract final class VaultColors {
  static const background = Color(0xFF141218);

  /// Parts of the window and dialogs, in front of the [background].
  static const panel = Color(0xFF1D1B20);
  static const text = Color(0xFFE6E0E9);
  static const icon = Colors.white;

  /// Between two parts, and below titles.
  static const line = Colors.white54;

  /// Light controls with dark text and icons.
  static const button = Colors.white;
  static const menu = Colors.white;
  static const field = Colors.white;
  static const fieldLine = Colors.white;
  static const onControl = Colors.black;
  static const menuLine = Colors.black;

  /// The main action of a dialog, and what is selected.
  static const accent = Colors.white;
  static const onAccent = Colors.black;
  static const selectedLine = Colors.white;

  /// Behind selected text, which can be light or dark.
  static const selectedText = Color(0x802196F3);

  /// Controls with light text, such as switches that are off.
  static const chip = Color(0xFF2B2930);
  static const disabledButton = Color(0xFF2B2930);
  static const onDisabledButton = Colors.white38;
  static const row = Color(0xFF303030);
  static const message = Color(0xFF36343B);
}

/// The shapes that go with [VaultColors].
abstract final class VaultShapes {
  /// Of buttons, fields, rows and covers.
  static const radius = 8.0;
  static const cardRadius = 10.0;
  static const panelRadius = 12.0;

  static const rule = BorderSide(color: VaultColors.line);
  static const button = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(radius)),
  );

  /// Of panels, dialogs, and menus.
  static const panel = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(panelRadius)),
  );
}

/// The one action of a dialog or view that matters most.
final primaryButtonStyle = ElevatedButton.styleFrom(
  backgroundColor: VaultColors.accent,
  foregroundColor: VaultColors.onAccent,
  disabledBackgroundColor: VaultColors.disabledButton,
  disabledForegroundColor: VaultColors.onDisabledButton,
  side: BorderSide.none,
);
