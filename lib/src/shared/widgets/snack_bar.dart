import 'package:material_ui/material_ui.dart';

void showSnackBar(BuildContext context, String message, {Duration? duration}) {
  final snackBar = SnackBar(
    content: Text(message, style: TextStyle(fontSize: 20)),
    showCloseIcon: false,
    duration: duration ?? const Duration(milliseconds: 4000),
  );

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}
