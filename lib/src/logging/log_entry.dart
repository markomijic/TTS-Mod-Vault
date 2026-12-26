import 'package:intl/intl.dart' show DateFormat;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod, ModTypeEnum;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

enum LogLevel {
  info,
  success,
  warning,
  error;

  String get label => switch (this) {
        info => appText.info,
        success => appText.success,
        warning => appText.warning,
        error => appText.error,
      };

  bool get isProblem => this == warning || this == error;
}

/// The library entry that a line is about. Not the [Mod] itself, which can hold
/// the files of the whole library.
class LogMod {
  const LogMod({required this.name, required this.path, required this.type});

  LogMod.of(Mod mod)
      : name = mod.saveName.isEmpty ? mod.jsonFileName : mod.saveName,
        path = mod.jsonFilePath,
        type = mod.modType;

  final String name;
  final String path;
  final ModTypeEnum type;
}

class LogEntry {
  LogEntry({
    required this.id,
    required this.time,
    required this.level,
    required this.message,
    this.details = const {},
    this.mod,
  });

  /// Unique while the app runs, in the order of the entries.
  final int id;
  final DateTime time;
  final LogLevel level;

  /// One line that says it all, with the name of the mod.
  final String message;

  /// More to read after opening the line, such as the full URL, by label.
  final Map<String, String> details;
  final LogMod? mod;

  static final _clock = DateFormat('HH:mm:ss');
  static final _date = DateFormat('yyyy-MM-dd HH:mm:ss');

  late final String clock = _clock.format(time);
  late final String _searched = [
    message,
    ...details.values,
    ?mod?.name,
    ?mod?.path,
  ].join('\n').toLowerCase();

  /// [query] in lowercase.
  bool contains(String query) => _searched.contains(query);

  /// As in the log file and on the clipboard. Indented lines belong to the line
  /// above them.
  String toText() {
    final text = StringBuffer(_date.format(time))
      ..write(' ${level.name.toUpperCase().padRight(7)} ')
      ..write(_indent(message));
    for (final MapEntry(:key, :value) in {
      ...details,
      appText.detailJson: ?mod?.path,
    }.entries) {
      text.write('\n    $key: ${_indent(value)}');
    }
    return text.toString();
  }

  static String _indent(String text) =>
      text.trimRight().replaceAll(RegExp(r'\r?\n'), '\n      ');
}
