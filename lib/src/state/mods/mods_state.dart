import 'package:tts_mod_vault/src/state/mods/mod_model.dart';

class ModsState {
  final List<Mod> mods;
  final List<Mod> saves;
  final List<Mod> savedObjects;
  final Map<String, String> skippedPaths;
  final List<String> loadWarnings;
  final bool scanIncomplete;

  ModsState({
    this.mods = const [],
    this.saves = const [],
    this.savedObjects = const [],
    this.skippedPaths = const {},
    this.loadWarnings = const [],
    this.scanIncomplete = false,
  });

  ModsState copyWith({
    List<Mod>? mods,
    List<Mod>? saves,
    List<Mod>? savedObjects,
  }) {
    return ModsState(
      mods: mods ?? this.mods,
      saves: saves ?? this.saves,
      savedObjects: savedObjects ?? this.savedObjects,
      skippedPaths: skippedPaths,
      loadWarnings: loadWarnings,
      scanIncomplete: scanIncomplete,
    );
  }
}
