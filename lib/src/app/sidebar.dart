import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:tts_mod_vault/src/shared/platform/desktop_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/updates/startup_update.dart'
    show updateChecksProvider;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/backups/ui/dialogs/import_json_dialog.dart'
    show ImportJsonDialog;
import 'package:tts_mod_vault/src/workshop/ui/download_mod_by_id_dialog.dart'
    show DownloadModsDialog;
import 'package:tts_mod_vault/src/settings/ui/settings_dialog.dart'
    show SettingsDialog;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show cleanupProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/backups/ui/backup_actions.dart'
    show importBackupFiles, importJsonFile;
import 'package:tts_mod_vault/src/shared/dialogs/confirmation.dart'
    show showConfirmDialog, showConfirmDialogWithCheckbox;
import 'package:tts_mod_vault/src/app/help/help_dialog.dart'
    show showHelpDialog;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;

typedef _Action = ({IconData icon, String label, VoidCallback onPressed});

({List<_Action> adding, List<_Action> upkeep, List<_Action> app}) _actions(
  BuildContext context,
  WidgetRef ref,
) => (
  upkeep: [
    (
      icon: Icons.refresh,
      label: appText.refresh,
      onPressed: () => showConfirmDialogWithCheckbox(
        context,
        title: appText.refreshAllData,
        confirmLabel: appText.refresh,
        onConfirm: (checkboxValue) async => await ref
            .read(modsProvider.notifier)
            .loadModsData(clearCache: checkboxValue),
        checkboxInfoMessage: appText.clearCacheHint,
        checkboxLabel: appText.clearVaultCache,
      ),
    ),
    (
      icon: Icons.delete_sweep,
      label: appText.cleanup,
      onPressed: () async {
        final cleanupNotifier = ref.read(cleanupProvider.notifier);
        await cleanupNotifier.startCleanup((count) {
          final itemTypes = ref.read(settingsProvider).showSavedObjects
              ? appText.modsSavesAndSavedObjects
              : appText.modsAndSaves;

          showConfirmDialog(
            context,
            appText.cleanupConfirm(count, itemTypes),
            () async {
              await cleanupNotifier.executeDelete();
            },
            onCancel: cleanupNotifier.cancel,
            confirmLabel: appText.delete,
          );
        });
      },
    ),
  ],
  adding: [
    (
      icon: Icons.unarchive,
      label: appText.importBackups,
      onPressed: () async {
        final folder = ref.read(directoriesProvider).backupsDir;
        final paths = await pickBackups(
          initialDirectory: folder.isEmpty ? null : folder,
        );
        if (!context.mounted ||
            paths.isEmpty ||
            ref.read(actionInProgressProvider)) {
          return;
        }
        await importBackupFiles(context, paths);
      },
    ),
    (
      icon: Icons.upload_file,
      label: appText.importJson,
      onPressed: () => showDialog(
        context: context,
        builder: (context) => ImportJsonDialog(
          onConfirm: (jsonFilePath, destinationFolder, modType, pngFilePath) {
            importJsonFile(
              context,
              jsonFilePath,
              destinationFolder,
              modType,
              pngFilePath,
            );
          },
        ),
      ),
    ),
    (
      icon: Icons.download,
      label: appText.downloadWorkshopMods,
      onPressed: () => showDialog(
        context: context,
        builder: (context) => DownloadModsDialog(),
      ),
    ),
  ],
  app: [
    (
      icon: Icons.help_outline_rounded,
      label: appText.help,
      onPressed: () => showHelpDialog(
        context,
        ref.read(updateChecksProvider.notifier).manual,
      ),
    ),
    (
      icon: Icons.settings,
      label: appText.settings,
      onPressed: () =>
          showDialog(context: context, builder: (context) => SettingsDialog()),
    ),
  ],
);

/// The actions for the whole library and the app, as icons with tooltips.
class Sidebar extends ConsumerWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBusy = ref.watch(actionInProgressProvider);
    final (:adding, :upkeep, :app) = _actions(context, ref);
    Widget item(_Action action) => _SidebarItem(
      icon: action.icon,
      label: action.label,
      onPressed: isBusy ? null : action.onPressed,
    );

    return Container(
      width: 48,
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: VaultColors.panel,
        borderRadius: BorderRadius.circular(VaultShapes.panelRadius),
      ),
      // The app's own items stay at the bottom while there is room.
      child: LayoutBuilder(
        builder: (context, box) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: box.maxHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    ...adding.map(item),
                    const SizedBox(height: 16),
                    ...upkeep.map(item),
                  ],
                ),
                Column(children: app.map(item).toList()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => CustomTooltip(
    message: label,
    child: Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(VaultShapes.radius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        mouseCursor: SystemMouseCursors.click,
        child: SizedBox.square(
          dimension: 40,
          child: Icon(
            icon,
            size: 24,
            color: onPressed == null
                ? Theme.of(context).disabledColor
                : VaultColors.icon,
          ),
        ),
      ),
    ),
  );
}
