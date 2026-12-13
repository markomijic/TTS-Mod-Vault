import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, ProviderListenableSelect, WidgetRef;
import 'package:tts_mod_vault/src/backups/ui/backups_page.dart'
    show BackupsPage;
import 'package:tts_mod_vault/src/app/sidebar.dart' show Sidebar;
import 'package:tts_mod_vault/src/library/ui/mods_page.dart' show ModsPage;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show selectedPageProvider, AppPage;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show importBackupProvider;
import 'package:tts_mod_vault/src/assets/ui/use_cleanup_snackbar.dart'
    show useCleanupSnackbar;
import 'package:tts_mod_vault/src/backups/ui/use_backup_snackbar.dart'
    show useBackupSnackbar;

class Vault extends HookConsumerWidget {
  const Vault({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedPage = ref.watch(selectedPageProvider);
    final sidebarWidth = useState<double>(40);

    useCleanupSnackbar(context, ref);
    useBackupSnackbar(context, ref);
    ref.listen(importBackupProvider.select((s) => s.unindexedPath), (_, path) {
      if (path == null) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Saved $path. Refresh the library to finish indexing.')),
      );
    });
    ref.listen(importBackupProvider.select((s) => s.failedPaths), (_, failed) {
      if (failed.isEmpty) return;
      final more = failed.length > 1 ? ' and ${failed.length - 1} more' : '';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not restore ${failed.first}$more')),
      );
    });

    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Row(
              children: [
                SizedBox(width: sidebarWidth.value),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: selectedPage == AppPage.mods
                        ? const ModsPage(key: ValueKey(AppPage.mods))
                        : const BackupsPage(key: ValueKey(AppPage.backups)),
                  ),
                ),
              ],
            ),
            Sidebar(width: sidebarWidth.value),
          ],
        ),
      ),
    );
  }
}
