import 'dart:ui' show ImageFilter;
import 'dart:io';

import 'package:tts_mod_vault/src/library/ui/view_button.dart' show ViewButton;
import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show AsyncValueExtensions, ConsumerWidget, HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_actions_menu.dart'
    show BulkActionsMenu;
import 'package:tts_mod_vault/src/backups/ui/backups_column.dart'
    show BackupsColumn;
import 'package:tts_mod_vault/src/backups/ui/selected_backup_view.dart'
    show SelectedBackupView;
import 'package:tts_mod_vault/src/library/library_section.dart'
    show showBackupsProvider;
import 'package:tts_mod_vault/src/library/ui/asset_view_split.dart'
    show AssetViewSplit;
import 'package:tts_mod_vault/src/library/ui/library_column.dart'
    show LibraryColumn;
import 'package:tts_mod_vault/src/library/ui/details/selected_mod_view.dart'
    show SelectedModView;
import 'package:tts_mod_vault/src/library/ui/mods_selector.dart'
    show ModsSelector;
import 'package:tts_mod_vault/src/library/ui/mods_view.dart' show ModsView;
import 'package:tts_mod_vault/src/library/ui/search.dart' show Search;
import 'package:tts_mod_vault/src/library/ui/sort_button.dart' show SortButton;
import 'package:tts_mod_vault/src/logging/ui/log_panel.dart' show WithLogPanel;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/shared/widgets/error_message.dart'
    show ErrorMessage;
import 'package:tts_mod_vault/src/shared/widgets/message_progress_indicator.dart'
    show MessageProgressIndicator;
import 'package:tts_mod_vault/src/library/ui/filter_button.dart'
    show FilterButton;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show
        loadingMessageProvider,
        modsProvider,
        modsSearchQueryProvider,
        selectedModTypeProvider;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class ModsPage extends HookConsumerWidget {
  const ModsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loadingMessage = ref.watch(loadingMessageProvider);
    final mods = ref.watch(modsProvider);
    final isBackups = ref.watch(showBackupsProvider);

    return mods.when(
      data: (data) {
        final issues = [
          ...data.loadWarnings,
          for (final skipped in data.skippedPaths.entries)
            '${skipped.key}\n${skipped.value}',
        ];
        return Column(
          children: [
            if (issues.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 8, 8, 0),
                child: Material(
                  color: VaultColors.panel,
                  clipBehavior: Clip.antiAlias,
                  borderRadius: BorderRadius.circular(VaultShapes.panelRadius),
                  child: ListTile(
                    leading: const Icon(Icons.warning_amber),
                    title: Text(
                      appText.libraryPartlyLoadedNotice(
                        data.skippedPaths.length,
                      ),
                    ),
                    trailing: Text(
                      appText.viewLoadIssues,
                      style: const TextStyle(fontSize: 14),
                    ),
                    onTap: () => showDialog<void>(
                      context: context,
                      builder: (dialog) => BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                        child: AlertDialog(
                          title: Text(appText.libraryLoadIssues),
                          content: SizedBox(
                            width: 600,
                            height: 320,
                            child: ListView.builder(
                              itemCount: issues.length,
                              itemBuilder: (_, index) => ListTile(
                                title: SelectableText(issues[index]),
                              ),
                            ),
                          ),
                          actions: [
                            ElevatedButton(
                              onPressed: () => Navigator.pop(dialog),
                              child: Text(appText.close),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            Expanded(
              child: AssetViewSplit(
                cards: WithLogPanel(
                  child: isBackups ? const BackupsColumn() : const ModsColumn(),
                ),
                assetView: isBackups
                    ? const SelectedBackupView()
                    : const SelectedModView(),
              ),
            ),
          ],
        );
      },
      error: (e, st) => Center(
        child: Padding(
          padding: const EdgeInsets.only(right: 40),
          child: ErrorMessage(
            e: e,
            onRetry: () {
              ref.read(modsProvider.notifier).loadModsData();
            },
          ),
        ),
      ),
      loading: () => Center(
        child: Padding(
          padding: const EdgeInsets.only(right: 40),
          child: MessageProgressIndicator(message: loadingMessage),
        ),
      ),
    );
  }
}

class ModsColumn extends ConsumerWidget {
  const ModsColumn({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final type = ref.watch(selectedModTypeProvider);

    return LibraryColumn(
      toolbar: [
        ModsSelector(),
        Search(searchQueryProvider: modsSearchQueryProvider),
        SortButton(),
        FilterButton(),
        ViewButton(),
        BulkActionsMenu(),
        CustomTooltip(
          message: appText.modsHelp(
            type.label,
            Platform.isMacOS ? appText.command : appText.controlButton,
            type.pluralLabel,
          ),
          messageTextStyle: TextStyle(fontSize: 16, height: 2),
          child: Icon(Icons.info_outline, size: 32),
        ),
      ],
      child: ModsView(),
    );
  }
}
