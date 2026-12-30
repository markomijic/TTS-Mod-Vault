import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, WidgetRef;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show
        backupSortAndFilterProvider,
        backupsSearchQueryProvider,
        filteredBackupsProvider,
        matchedBackupsProvider;
import 'package:tts_mod_vault/src/backups/ui/backup_actions.dart'
    show deleteAllBackups, importAllBackups;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

/// Actions for all backups that the search and filters show.
class BackupBulkActionsMenu extends ConsumerWidget {
  const BackupBulkActionsMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actionInProgress = ref.watch(actionInProgressProvider);
    final all = ref.watch(matchedBackupsProvider);
    final shown = ref.watch(filteredBackupsProvider);
    final filters = ref.watch(backupSortAndFilterProvider);
    final isLimited = ref.watch(backupsSearchQueryProvider).isNotEmpty ||
        filters.filteredBackupFolders.isNotEmpty ||
        filters.filteredMatchStatuses.isNotEmpty;

    Widget item(IconData icon, String label, VoidCallback onPressed) {
      final color = shown.isEmpty ? Colors.black38 : VaultColors.onControl;
      return MenuItemButton(
        style: MenuItemButton.styleFrom(
          backgroundColor: VaultColors.menu,
          foregroundColor: VaultColors.onControl,
        ),
        leadingIcon: Icon(icon, color: color),
        onPressed: shown.isEmpty || actionInProgress ? null : onPressed,
        child: Text(label, style: TextStyle(color: color)),
      );
    }

    return CustomTooltip(
      message: isLimited
          ? appText.bulkActionsLimitedHint
          : '',
      waitDuration: const Duration(milliseconds: 750),
      child: Badge(
        label: const Text('!'),
        backgroundColor: Colors.grey[600],
        textColor: Colors.white,
        smallSize: 12,
        isLabelVisible: isLimited && !actionInProgress,
        child: MenuAnchor(
          style: MenuStyle(
            backgroundColor: WidgetStateProperty.all(VaultColors.menu),
          ),
          menuChildren: [
            item(Icons.unarchive, appText.importAllBackups,
                () => importAllBackups(context, shown)),
            item(Icons.delete, appText.deleteAllBackups,
                () => deleteAllBackups(context, shown, isLimited: isLimited)),
          ],
          builder: (context, controller, _) => ElevatedButton.icon(
            onPressed: actionInProgress
                ? null
                : () =>
                    controller.isOpen ? controller.close() : controller.open(),
            label: Text(isLimited
                ? appText.bulkActionsOf(shown.length, all.length)
                : appText.bulkActions),
            icon: const Icon(Icons.arrow_drop_down, size: 26),
          ),
        ),
      ),
    );
  }
}
