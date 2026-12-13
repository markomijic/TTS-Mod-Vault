import 'package:material_ui/material_ui.dart' show BuildContext, WidgetsBinding;
import 'package:flutter_hooks/flutter_hooks.dart' show useEffect;
import 'package:hooks_riverpod/hooks_riverpod.dart' show WidgetRef;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupProvider;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;

void useBackupSnackbar(BuildContext context, WidgetRef ref) {
  final message = ref.watch(backupProvider).message;

  useEffect(() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (message.isNotEmpty) {
        showSnackBar(context, message);
        ref.read(backupProvider.notifier).resetMessage();
      }
    });

    return null;
  }, [message]);
}
