import 'dart:ui' show PlatformDispatcher;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useEffect, useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/backups/ui/backups_page.dart'
    show BackupsPage;
import 'package:tts_mod_vault/src/app/sidebar.dart' show Sidebar;
import 'package:tts_mod_vault/src/library/ui/mods_page.dart' show ModsPage;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show selectedPageProvider, AppPage;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;

class Vault extends HookConsumerWidget {
  const Vault({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedPage = ref.watch(selectedPageProvider);
    final sidebarWidth = useState<double>(40);

    // Nothing else would tell the user about an action that stops this way.
    useEffect(() {
      final log = ref.read(logProvider.notifier);
      final before = PlatformDispatcher.instance.onError;
      PlatformDispatcher.instance.onError = (error, stack) {
        log.error('Unexpected error: ${failureReason(error)}',
            details: {'Stack': '$stack'});
        return before?.call(error, stack) ?? false;
      };
      return () => PlatformDispatcher.instance.onError = before;
    }, []);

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
