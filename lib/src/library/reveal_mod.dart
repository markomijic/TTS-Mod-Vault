import 'package:hooks_riverpod/hooks_riverpod.dart' show WidgetRef;
import 'package:hooks_riverpod/legacy.dart' show StateProvider;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show AppPage, selectedPageProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart';
import 'package:tts_mod_vault/src/library/mod.dart' show ModTypeEnum;

/// The path of the entry that the grid or list still has to scroll to.
final modToRevealProvider = StateProvider<String?>((ref) => null);

/// Selects the entry and scrolls to it. Filters stay unless they hide it.
/// Returns false when it isn't in the library.
bool revealMod(WidgetRef ref, String path, ModTypeEnum type) {
  final mod = ref
      .read(modsProvider.notifier)
      .getAllMods()
      .where((mod) => mod.modType == type && mod.jsonFilePath == path)
      .firstOrNull;
  if (mod == null) return false;

  ref.read(selectedPageProvider.notifier).state = AppPage.mods;
  if (ref.read(selectedModTypeProvider) != type) {
    ref.read(selectedModTypeProvider.notifier).state = type;
    // As when the user changes it.
    ref.read(modsSearchQueryProvider.notifier).state = '';
  }
  bool isHidden() => !ref
      .read(filteredModsProvider)
      .any((mod) => mod.modType == type && mod.jsonFilePath == path);
  if (isHidden()) ref.read(modsSearchQueryProvider.notifier).state = '';
  if (isHidden()) {
    ref.read(sortAndFilterProvider.notifier)
      ..clearFilteredModsFolders()
      ..clearFilteredSavesFolders()
      ..clearFilteredSavedObjectsFolders()
      ..clearFilteredAssets()
      ..clearFilteredBackupStatuses();
  }
  ref.read(modsProvider.notifier).setSelectedMod(mod);
  ref.read(modToRevealProvider.notifier).state = path;
  return true;
}
