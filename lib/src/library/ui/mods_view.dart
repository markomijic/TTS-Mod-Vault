import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/library/ui/grid/mods_grid.dart' show ModsGrid;
import 'package:tts_mod_vault/src/library/ui/list/mods_list.dart' show ModsList;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show filteredModsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show settingsProvider;

class ModsView extends ConsumerWidget {
  const ModsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final useModsListView = ref.watch(settingsProvider).useModsListView;
    final mods = ref.watch(filteredModsProvider);

    return useModsListView ? ModsList(mods: mods) : ModsGrid(mods: mods);
  }
}
