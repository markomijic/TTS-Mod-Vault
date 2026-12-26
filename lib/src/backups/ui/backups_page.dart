import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useMemoized;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, WidgetRef, HookConsumerWidget;
import 'package:tts_mod_vault/src/backups/ui/backups_view.dart'
    show BackupsView;
import 'package:tts_mod_vault/src/backups/ui/backup_filter_button.dart'
    show BackupFilterButton;
import 'package:tts_mod_vault/src/backups/ui/backup_sort_button.dart'
    show BackupSortButton;
import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_actions_progress_bar.dart'
    show BulkActionsProgressBar;
import 'package:tts_mod_vault/src/library/ui/search.dart' show Search;
import 'package:tts_mod_vault/src/logging/ui/log_panel.dart' show WithLogPanel;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupsSearchQueryProvider, filteredBackupsProvider;

class BackupsPage extends ConsumerWidget {
  const BackupsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return WithLogPanel(child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 8),
          child: Row(
            spacing: 8,
            children: [
              _BackupsTitle(),
              Search(searchQueryProvider: backupsSearchQueryProvider),
              BackupSortButton(),
              BackupFilterButton(),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: BackupsView(),
          ),
        ),
        BulkActionsProgressBar(),
      ],
    ));
  }
}

class _BackupsTitle extends HookConsumerWidget {
  const _BackupsTitle();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backupsCount = ref.watch(filteredBackupsProvider).length;

    final tooltipMessage = useMemoized(() {
      return "$backupsCount backups";
    }, [backupsCount]);

    return CustomTooltip(
      message: tooltipMessage,
      waitDuration: const Duration(milliseconds: 300),
      child: SizedBox(
        height: 32,
        child: ToggleButtons(
          // Unselect items colors
          color: Colors.white,
          borderColor: Colors.white,
          // Selected items colors
          selectedColor: Colors.black, // Text
          fillColor: Colors.white, // Background
          selectedBorderColor: Colors.white,
          isSelected: [true],
          borderRadius: BorderRadius.circular(16),
          onPressed: (index) => {},
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'Backups',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
