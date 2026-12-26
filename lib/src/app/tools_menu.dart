import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/workshop/ui/download_mod_by_id_dialog.dart'
    show DownloadModsDialog;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show cleanupProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show settingsProvider;
import 'package:tts_mod_vault/src/shared/dialogs/confirmation.dart'
    show showConfirmDialog;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class ToolsMenu extends ConsumerWidget {
  const ToolsMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actionInProgress = ref.watch(actionInProgressProvider);
    final cleanupNotifier = ref.watch(cleanupProvider.notifier);

    return MenuAnchor(
      style: MenuStyle(
        backgroundColor: WidgetStateProperty.all(Colors.white),
      ),
      menuChildren: <Widget>[
        MenuItemButton(
          style: MenuItemButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
          onPressed: () async {
            await cleanupNotifier.startCleanup(
              (count) {
                final itemTypes = ref.read(settingsProvider).showSavedObjects
                    ? appText.modsSavesAndSavedObjects
                    : appText.modsAndSaves;

                showConfirmDialog(
                  context,
                  appText.cleanupConfirmShort(count, itemTypes),
                  () async {
                    await cleanupNotifier.executeDelete();
                  },
                  onCancel: cleanupNotifier.cancel,
                  confirmLabel: appText.delete,
                );
              },
            );
          },
          leadingIcon: Icon(Icons.delete_sweep, color: Colors.black),
          child: Text(
            appText.cleanUpUnusedFiles,
            style: TextStyle(color: Colors.black),
          ),
        ),
        MenuItemButton(
          style: MenuItemButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
          onPressed: () {
            showConfirmDialog(
              context,
              appText.clearCacheConfirm,
              () async => await ref.read(modsProvider.notifier).loadModsData(clearCache: true),
              confirmLabel: appText.clearButton,
            );
          },
          leadingIcon: const Icon(
            Icons.refresh,
            color: Colors.black,
          ),
          child: Text(
            appText.clearVaultCache,
            style: TextStyle(color: Colors.black),
          ),
        ),
        MenuItemButton(
          style: MenuItemButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
          onPressed: () => showDialog(
            context: context,
            builder: (context) => DownloadModsDialog(),
          ),
          leadingIcon: const Icon(
            Icons.download,
            color: Colors.black,
          ),
          child: Text(appText.downloadWorkshopMods,
              style: TextStyle(
                color: Colors.black,
              )),
        ),
      ],
      builder: (
        BuildContext context,
        MenuController controller,
        Widget? child,
      ) {
        return ElevatedButton.icon(
          onPressed: actionInProgress
              ? null
              : () {
                  if (controller.isOpen) {
                    controller.close();
                  } else {
                    controller.open();
                  }
                },
          label: Text(appText.tools),
          icon: Icon(Icons.build),
        );
      },
    );
  }
}
