import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/logging/log_entry.dart' show LogLevel;

extension LogLevelStyle on LogLevel {
  IconData get icon => switch (this) {
        LogLevel.info => Icons.info_outline,
        LogLevel.success => Icons.check_circle_outline,
        LogLevel.warning => Icons.warning_amber,
        LogLevel.error => Icons.error_outline,
      };

  Color get color => switch (this) {
        LogLevel.info => Colors.white70,
        LogLevel.success => Colors.green,
        LogLevel.warning => Colors.amber,
        LogLevel.error => Colors.redAccent,
      };
}
