import 'package:flutter/foundation.dart' show debugPrint, setEquals;
import 'package:hooks_riverpod/hooks_riverpod.dart' show Ref;
import 'package:hooks_riverpod/legacy.dart' show StateNotifier;
import 'package:tts_mod_vault/src/settings/directories/directories_state.dart'
    show DirectoriesState;
import 'package:tts_mod_vault/src/library/mod.dart' show ModTypeEnum;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show selectedModTypeProvider, multiModsProvider, modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;
import 'package:tts_mod_vault/src/settings/settings_state.dart'
    show SettingsState;

class SettingsNotifier extends StateNotifier<SettingsState> {
  final Ref ref;

  SettingsNotifier(this.ref) : super(SettingsState.defaultState());

  Future<void> initializeSettings() async {
    try {
      final saved = ref.read(storageProvider).getSettings();
      state = saved == null
          ? SettingsState.defaultState()
          : SettingsState.fromJson(saved);
    } catch (e) {
      debugPrint('Failed to read settings: $e');
      state = SettingsState.defaultState();
    }
  }

  Future<void> saveSettings(SettingsState newState,
      {DirectoriesState? directories}) async {
    final paths = ref.read(directoriesProvider.notifier);
    final changes = directories == null
        ? null
        : await paths.validateChanges(directories,
            allowCustomSaves: newState.allowCustomSavesFolder);
    final refresh = changes != null ||
        newState.ignoreAudioAssets != state.ignoreAudioAssets ||
        newState.showSavedObjects != state.showSavedObjects ||
        !setEquals(newState.ignoredSubfolders.toSet(),
            state.ignoredSubfolders.toSet());
    final hasOtherBackupNames =
        newState.forceBackupJsonFilename != state.forceBackupJsonFilename;
    await ref
        .read(storageProvider)
        .saveSettings(newState, directories: changes);
    if (changes != null) paths.initializeDirectories();
    state = newState;
    if (!newState.showSavedObjects &&
        ref.read(selectedModTypeProvider) == ModTypeEnum.savedObject) {
      ref.read(selectedModTypeProvider.notifier).state = ModTypeEnum.mod;
      ref.read(multiModsProvider.notifier).state = {};
    }
    final dirs = ref.read(directoriesProvider);
    if (refresh && dirs.modsDir.isNotEmpty && dirs.savesDir.isNotEmpty) {
      await ref.read(modsProvider.notifier).loadModsData();
    } else if (hasOtherBackupNames) {
      ref.read(modsProvider.notifier).matchBackupsAgain();
    }
  }

  /// Shown before it is saved, so quick clicks each count.
  Future<void> setAssetUrlFontSize(double size) {
    state = state.withAssetUrlFontSize(size);
    return ref.read(storageProvider).saveSettings(state);
  }

  Future<void> resetToDefaultSettings() async {
    // The view isn't chosen in the settings, so it stays.
    await saveSettings(SettingsState.defaultState().withListView(
        mods: state.useModsListView, backups: state.useBackupsListView));
  }
}
