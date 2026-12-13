import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart' show StateNotifierProvider;
import 'package:tts_mod_vault/src/logging/log_entry.dart' show LogEntry;
import 'package:tts_mod_vault/src/logging/log_notifier.dart' show LogNotifier;

final logProvider = StateNotifierProvider<LogNotifier, List<LogEntry>>((ref) {
  return LogNotifier();
});

final filteredLogProvider = Provider.family<List<LogEntry>, String>((
  ref,
  searchQuery,
) {
  final logs = ref.watch(logProvider);

  if (searchQuery.isEmpty) {
    return logs;
  }

  final lowerQuery = searchQuery.toLowerCase();
  return logs.where((entry) {
    return entry.message.toLowerCase().contains(lowerQuery) ||
        entry.formattedTimestamp.contains(lowerQuery);
  }).toList();
});
