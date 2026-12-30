import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show sortAndFilterProvider;
import 'package:tts_mod_vault/src/library/filtering/sort_and_filter_state.dart'
    show SortOptionEnum;

class SortButton extends HookConsumerWidget {
  const SortButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actionInProgress = ref.watch(actionInProgressProvider);
    final sortAndFilterState = ref.watch(sortAndFilterProvider);
    final sortAndFilterNotifier = ref.read(sortAndFilterProvider.notifier);

    return MenuAnchor(
      style: MenuStyle(
        backgroundColor: WidgetStateProperty.all(VaultColors.menu),
      ),
      builder: (context, controller, child) {
        return ElevatedButton.icon(
          onPressed: () {
            if (actionInProgress) return;

            if (controller.isOpen) {
              controller.close();
            } else {
              controller.open();
            }
          },
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(VaultColors.button),
            foregroundColor: WidgetStateProperty.all(VaultColors.onControl),
          ),
          icon: Icon(
            Icons.sort,
            size: 20,
          ),
          label: Text(
            sortAndFilterState.sortOption.label,
            textAlign: TextAlign.center,
          ),
        );
      },
      menuChildren: [
        ...SortOptionEnum.values.map(
          (sortOption) {
            final isSelected = sortAndFilterState.sortOption == sortOption;

            return MenuItemButton(
              closeOnActivate: true,
              style: MenuItemButton.styleFrom(
                backgroundColor: VaultColors.menu,
                foregroundColor: VaultColors.onControl,
                iconColor: VaultColors.onControl,
              ),
              child: Row(
                spacing: 8,
                children: [
                  Icon(isSelected ? Icons.check : null),
                  Expanded(
                    child: Text(
                      sortOption.label,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              onPressed: () => sortAndFilterNotifier.setSortOption(sortOption),
            );
          },
        ),
      ],
    );
  }
}
