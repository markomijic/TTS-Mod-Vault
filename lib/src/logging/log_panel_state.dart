import 'package:hooks_riverpod/hooks_riverpod.dart' show Notifier;
import 'package:tts_mod_vault/src/logging/log_entry.dart' show LogLevel;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

class LogPanelState {
  const LogPanelState({
    this.isOpen = false,
    this.height = 240,
    this.levels = const {},
    this.query = '',
  });

  final bool isOpen;

  /// Of the open panel without its top line, if the window has room for it.
  final double height;

  /// The levels to show, or empty for all.
  final Set<LogLevel> levels;
  final String query;

  LogPanelState copyWith({
    bool? isOpen,
    double? height,
    Set<LogLevel>? levels,
    String? query,
  }) =>
      LogPanelState(
        isOpen: isOpen ?? this.isOpen,
        height: height ?? this.height,
        levels: levels ?? this.levels,
        query: query ?? this.query,
      );
}

/// The entries and the backups share one panel. Whether it's open and its height
/// are kept between starts, the filters aren't.
class LogPanelNotifier extends Notifier<LogPanelState> {
  static const minHeight = 120.0;
  static const maxHeight = 1200.0;

  @override
  LogPanelState build() {
    final saved = ref.watch(storageProvider).getLogPanel();
    if (saved == null) return const LogPanelState();
    return LogPanelState(
        isOpen: saved.isOpen,
        height: saved.height.clamp(minHeight, maxHeight));
  }

  Future<void> toggle() {
    state = state.copyWith(isOpen: !state.isOpen);
    if (state.isOpen) ref.read(logProvider.notifier).markSeen();
    return _save();
  }

  Future<void> setHeight(double height) {
    state = state.copyWith(height: height.clamp(minHeight, maxHeight));
    return _save();
  }

  void toggleLevel(LogLevel level) {
    final levels = {...state.levels};
    if (!levels.remove(level)) levels.add(level);
    state = state.copyWith(levels: levels);
  }

  void setQuery(String query) => state = state.copyWith(query: query);

  Future<void> _save() => ref
      .read(storageProvider)
      .saveLogPanel((isOpen: state.isOpen, height: state.height));
}
