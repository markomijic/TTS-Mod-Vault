import 'dart:io' show Platform;

import 'package:tts_mod_vault/src/library/ui/view_button.dart' show ViewButton;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, WidgetRef;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupsSearchQueryProvider;
import 'package:tts_mod_vault/src/backups/ui/backup_bulk_actions_menu.dart'
    show BackupBulkActionsMenu;
import 'package:tts_mod_vault/src/backups/ui/backup_filter_button.dart'
    show BackupFilterButton;
import 'package:tts_mod_vault/src/backups/ui/backup_sort_button.dart'
    show BackupSortButton;
import 'package:tts_mod_vault/src/backups/ui/backups_view.dart'
    show BackupsView;
import 'package:tts_mod_vault/src/library/ui/library_column.dart'
    show LibraryColumn;
import 'package:tts_mod_vault/src/library/ui/mods_selector.dart'
    show ModsSelector;
import 'package:tts_mod_vault/src/library/ui/search.dart' show Search;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class BackupsColumn extends ConsumerWidget {
  const BackupsColumn({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return LibraryColumn(
      toolbar: [
        const ModsSelector(),
        Search(searchQueryProvider: backupsSearchQueryProvider),
        const BackupSortButton(),
        const BackupFilterButton(),
        const ViewButton(),
        const BackupBulkActionsMenu(),
        CustomTooltip(
          message: appText.backupsHelp(
            Platform.isMacOS ? appText.command : appText.controlButton,
          ),
          messageTextStyle: const TextStyle(fontSize: 16, height: 2),
          child: const Icon(Icons.info_outline, size: 32),
        ),
      ],
      child: const BackupsView(),
    );
  }
}
