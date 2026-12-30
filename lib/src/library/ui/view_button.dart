import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, ProviderListenableSelect, WidgetRef;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/library/library_section.dart'
    show showBackupsProvider;
import 'package:tts_mod_vault/src/library/view_size.dart'
    show ViewSize, viewSizesProvider;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show settingsProvider;
import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';

/// Chooses between the grid and the list, and the size of what they show.
class ViewButton extends ConsumerWidget {
  const ViewButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actionInProgress = ref.watch(actionInProgressProvider);
    final isBackups = ref.watch(showBackupsProvider);
    final isList = ref.watch(
      settingsProvider.select(
        (s) => isBackups ? s.useBackupsListView : s.useModsListView,
      ),
    );
    final sizes = ref.watch(viewSizesProvider);
    final size = isList ? sizes.list : sizes.grid;

    void showList(bool value) {
      if (ref.read(actionInProgressProvider)) return;
      final settings = ref.read(settingsProvider);
      ref
          .read(settingsProvider.notifier)
          .saveSettings(
            isBackups
                ? settings.withListView(backups: value)
                : settings.withListView(mods: value),
          );
    }

    // The menu stays open, to compare the choices behind it.
    Widget item(
      String label, {
      IconData? icon,
      required bool isSelected,
      required VoidCallback onPressed,
    }) => MenuItemButton(
      closeOnActivate: false,
      style: MenuItemButton.styleFrom(
        backgroundColor: VaultColors.menu,
        foregroundColor: VaultColors.onControl,
        iconColor: VaultColors.onControl,
      ),
      onPressed: onPressed,
      child: Row(
        spacing: 8,
        children: [
          Icon(isSelected ? Icons.check : null),
          if (icon != null) Icon(icon, size: 20),
          Text(label),
        ],
      ),
    );

    return MenuAnchor(
      style: MenuStyle(
        backgroundColor: WidgetStateProperty.all(VaultColors.menu),
      ),
      builder: (context, controller, _) => ElevatedButton.icon(
        onPressed: () {
          if (actionInProgress) return;
          controller.isOpen ? controller.close() : controller.open();
        },
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(VaultColors.button),
          foregroundColor: WidgetStateProperty.all(VaultColors.onControl),
        ),
        icon: Icon(isList ? Icons.view_list : Icons.grid_view, size: 20),
        label: Text(appText.view),
      ),
      menuChildren: [
        item(
          appText.viewGrid,
          icon: Icons.grid_view,
          isSelected: !isList,
          onPressed: () => showList(false),
        ),
        item(
          appText.viewList,
          icon: Icons.view_list,
          isSelected: isList,
          onPressed: () => showList(true),
        ),
        Container(
          height: 1,
          margin: const EdgeInsets.symmetric(vertical: 4),
          color: VaultColors.menuLine,
        ),
        for (final value in ViewSize.values)
          item(
            value.label,
            isSelected: value == size,
            onPressed: () => ref
                .read(viewSizesProvider.notifier)
                .set(grid: isList ? null : value, list: isList ? value : null),
          ),
      ],
    );
  }
}
