import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/logging/log.dart' show Log, LogState;
import 'package:tts_mod_vault/src/logging/log_entry.dart'
    show LogEntry;
import 'package:tts_mod_vault/src/logging/log_file.dart' show LogFile;
import 'package:tts_mod_vault/src/logging/log_panel_state.dart'
    show LogPanelNotifier, LogPanelState;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show dataFolderProvider;

final logProvider = NotifierProvider<Log, LogState>(Log.new);

/// Null until the start has found the data folder, and in tests.
final logFileProvider = Provider<LogFile?>((ref) {
  final folder = ref.watch(dataFolderProvider);
  return folder == null ? null : LogFile(p.join(folder, 'logs'));
});

final logPanelProvider =
    NotifierProvider<LogPanelNotifier, LogPanelState>(LogPanelNotifier.new);

/// The entries that the panel shows, oldest first.
final shownLogProvider = Provider<List<LogEntry>>((ref) {
  final entries = ref.watch(logProvider).entries;
  final (levels, text) =
      ref.watch(logPanelProvider.select((panel) => (panel.levels, panel.query)));
  final query = text.trim().toLowerCase();
  if (levels.isEmpty && query.isEmpty) return entries;
  return [
    for (final entry in entries)
      if ((levels.isEmpty || levels.contains(entry.level)) &&
          (query.isEmpty || entry.contains(query)))
        entry,
  ];
});
