import 'dart:ui' show PlatformDispatcher;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useEffect, useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/app/sidebar.dart' show Sidebar;
import 'package:tts_mod_vault/src/library/ui/mods_page.dart' show ModsPage;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class Vault extends HookConsumerWidget {
  const Vault({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sidebarWidth = useState<double>(40);

    // Nothing else would tell the user about an action that stops this way.
    useEffect(() {
      final log = ref.read(logProvider.notifier);
      final before = PlatformDispatcher.instance.onError;
      PlatformDispatcher.instance.onError = (error, stack) {
        log.error(appText.unexpectedError(failureReason(error)),
            details: {appText.detailStack: '$stack'});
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
                const Expanded(child: ModsPage()),
              ],
            ),
            Sidebar(width: sidebarWidth.value),
          ],
        ),
      ),
    );
  }
}
