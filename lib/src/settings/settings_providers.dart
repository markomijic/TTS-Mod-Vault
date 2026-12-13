import 'package:hooks_riverpod/legacy.dart' show StateNotifierProvider;
import 'package:tts_mod_vault/src/settings/directories/directories.dart'
    show DirectoriesNotifier;
import 'package:tts_mod_vault/src/settings/directories/directories_state.dart'
    show DirectoriesState;
import 'package:tts_mod_vault/src/settings/settings.dart' show SettingsNotifier;
import 'package:tts_mod_vault/src/settings/settings_state.dart'
    show SettingsState;

final directoriesProvider =
    StateNotifierProvider<DirectoriesNotifier, DirectoriesState>(
      (ref) => DirectoriesNotifier(ref),
    );

final settingsProvider = StateNotifierProvider<SettingsNotifier, SettingsState>(
  (ref) => SettingsNotifier(ref),
);
