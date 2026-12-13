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
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;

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
                if (count > 0) {
                  final itemTypes = ref.read(settingsProvider).showSavedObjects
                      ? "mods, saves and saved objects"
                      : "mods and saves";

                  showConfirmDialog(
                    context,
                    '$count files found that are not used by any of your $itemTypes.\nAre you sure you want to delete them?',
                    () async {
                      await cleanupNotifier.executeDelete();
                    },
                    () {
                      cleanupNotifier.resetState();
                    },
                  );
                } else {
                  showSnackBar(context, 'No files found to delete');
                }
              },
            );
          },
          leadingIcon: Icon(Icons.delete_sweep, color: Colors.black),
          child: Text(
            'Clean up unused files',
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
              'This will clear the Vault\'s cache and reload mod information from your files.\n\nYour downloaded asset files will not be affected.\n\nContinue?',
              () async => await ref.read(modsProvider.notifier).loadModsData(clearCache: true),
            );
          },
          leadingIcon: const Icon(
            Icons.refresh,
            color: Colors.black,
          ),
          child: const Text(
            'Clear Vault cache',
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
          child: const Text('Download Workshop Mods',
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
          label: Text('Tools'),
          icon: Icon(Icons.build),
        );
      },
    );
  }
}
