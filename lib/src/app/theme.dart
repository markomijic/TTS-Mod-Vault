import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';

final _button = ElevatedButton.styleFrom(
  backgroundColor: VaultColors.button,
  foregroundColor: VaultColors.onControl,
  disabledBackgroundColor: VaultColors.disabledButton,
  disabledForegroundColor: VaultColors.onDisabledButton,
  elevation: 0,
  shape: VaultShapes.button,
  side: BorderSide.none,
  enabledMouseCursor: SystemMouseCursors.click,
);

OutlineInputBorder _fieldBorder(Color color) => OutlineInputBorder(
  borderRadius: BorderRadius.circular(VaultShapes.radius),
  borderSide: BorderSide(color: color),
);

final _base = ThemeData(
  brightness: Brightness.dark,
  primaryColor: Colors.black,
  scaffoldBackgroundColor: VaultColors.background,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.black,
    foregroundColor: Colors.white,
  ),
  iconButtonTheme: IconButtonThemeData(
    style: ButtonStyle(
      mouseCursor: WidgetStatePropertyAll(SystemMouseCursors.click),
    ),
  ),
  colorScheme: ColorScheme.dark(
    primary: VaultColors.accent,
    onPrimary: VaultColors.onAccent,
    secondary: VaultColors.accent,
    onSecondary: VaultColors.onAccent,
    secondaryContainer: VaultColors.accent,
    onSecondaryContainer: VaultColors.onAccent,
    surface: VaultColors.background,
    onSurface: VaultColors.text,
    onSurfaceVariant: Color(0xFFCAC4D0),
    outline: Color(0xFF938F99),
    outlineVariant: Color(0xFF49454F),
    error: Color(0xFFF2B8B5),
    tertiary: Color(0xFFA8C7FA),
  ),
  textTheme: TextTheme(
    headlineSmall: TextStyle(color: Colors.white),
    bodyLarge: TextStyle(color: Colors.white),
    bodyMedium: TextStyle(color: Colors.white),
    bodySmall: TextStyle(color: Colors.white),
  ),
  textSelectionTheme: TextSelectionThemeData(
    selectionColor: VaultColors.selectedText,
  ),
  iconTheme: IconThemeData(color: VaultColors.icon),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Colors.red,
    foregroundColor: Colors.white,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(style: _button),
  outlinedButtonTheme: OutlinedButtonThemeData(style: _button),
  textButtonTheme: TextButtonThemeData(
    style: ButtonStyle(
      foregroundColor: WidgetStatePropertyAll(Colors.blue),
      mouseCursor: WidgetStatePropertyAll(SystemMouseCursors.click),
    ),
  ),
  navigationRailTheme: NavigationRailThemeData(
    selectedIconTheme: IconThemeData(color: Colors.black),
    unselectedIconTheme: IconThemeData(color: Colors.white),
    selectedLabelTextStyle: TextStyle(color: Colors.white, fontSize: 16),
    unselectedLabelTextStyle: TextStyle(color: Colors.white, fontSize: 16),
  ),
  dialogTheme: DialogThemeData(
    backgroundColor: VaultColors.panel,
    shape: VaultShapes.panel,
  ),
  menuTheme: MenuThemeData(
    style: MenuStyle(
      shape: WidgetStatePropertyAll(VaultShapes.panel),
      padding: WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 4)),
    ),
  ),
  chipTheme: ChipThemeData(
    backgroundColor: VaultColors.chip,
    side: BorderSide.none,
  ),
  dividerTheme: DividerThemeData(color: Color(0xFF49454F)),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.black87,
    focusedBorder: _fieldBorder(VaultColors.accent),
    enabledBorder: _fieldBorder(Colors.white70),
    labelStyle: TextStyle(color: VaultColors.text),
    hintStyle: TextStyle(color: Colors.white54),
  ),
);

/// The look of the app. Its colors are in [VaultColors].
final ThemeData vaultTheme = _base.copyWith(
  snackBarTheme: SnackBarThemeData(
    behavior: SnackBarBehavior.floating,
    width: 560,
    backgroundColor: VaultColors.message,
    contentTextStyle: _base.textTheme.bodyMedium?.copyWith(
      color: VaultColors.text,
    ),
    shape: VaultShapes.panel,
  ),
);
