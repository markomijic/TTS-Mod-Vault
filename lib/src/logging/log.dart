import 'dart:collection' show UnmodifiableListView;

import 'package:hooks_riverpod/hooks_riverpod.dart' show Notifier;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;
import 'package:tts_mod_vault/src/logging/log_entry.dart'
    show LogEntry, LogLevel, LogMod;
import 'package:tts_mod_vault/src/logging/log_providers.dart'
    show logFileProvider, logPanelProvider;

class LogState {
  const LogState({
    this.entries = const [],
    this.counts = const {},
    this.unseenProblems = 0,
  });

  /// Oldest first. Only valid until the next entry: a copy for each would make
  /// thousands of failures slow.
  final List<LogEntry> entries;
  final Map<LogLevel, int> counts;

  /// Warnings and errors that arrived while the panel was closed.
  final int unseenProblems;
}

/// What happened since the app started: when an action starts, how it ends, and
/// each failure. Files that succeed don't get their own line.
class Log extends Notifier<LogState> {
  static const maxEntries = 10000;

  /// Dropping one entry moves all others, so drop many at once.
  static const _dropped = 1000;

  var _entries = <LogEntry>[];
  var _nextId = 0;

  @override
  LogState build() => const LogState();

  void info(String message, {Map<String, String> details = const {}, Mod? mod}) =>
      _add(LogLevel.info, message, details, mod);

  void success(String message,
          {Map<String, String> details = const {}, Mod? mod}) =>
      _add(LogLevel.success, message, details, mod);

  void warning(String message,
          {Map<String, String> details = const {}, Mod? mod}) =>
      _add(LogLevel.warning, message, details, mod);

  void error(String message,
          {Map<String, String> details = const {}, Mod? mod}) =>
      _add(LogLevel.error, message, details, mod);

  void _add(
      LogLevel level, String message, Map<String, String> details, Mod? mod) {
    final entry = LogEntry(
      id: _nextId++,
      time: DateTime.now(),
      level: level,
      message: message,
      details: details,
      mod: mod == null ? null : LogMod.of(mod),
    );
    ref.read(logFileProvider)?.write(entry.toText());

    final counts = {...state.counts, level: (state.counts[level] ?? 0) + 1};
    if (_entries.length >= maxEntries) {
      for (final old in _entries.take(_dropped)) {
        counts[old.level] = counts[old.level]! - 1;
      }
      _entries = _entries.sublist(_dropped);
    }
    _entries.add(entry);
    state = LogState(
      entries: UnmodifiableListView(_entries),
      counts: counts,
      unseenProblems: level.isProblem && !ref.read(logPanelProvider).isOpen
          ? state.unseenProblems + 1
          : state.unseenProblems,
    );
  }

  void markSeen() {
    if (state.unseenProblems == 0) return;
    state = LogState(entries: state.entries, counts: state.counts);
  }

  /// Empties the panel. The file keeps its lines.
  void clear() {
    _entries = [];
    state = const LogState();
  }
}
