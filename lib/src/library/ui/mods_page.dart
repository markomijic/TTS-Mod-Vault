import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show AsyncValueExtensions, ConsumerWidget, HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_actions_menu.dart'
    show BulkActionsMenu;
import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_actions_progress_bar.dart'
    show BulkActionsProgressBar;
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

class ModsPage extends HookConsumerWidget {
  const ModsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loadingMessage = ref.watch(loadingMessageProvider);
    final mods = ref.watch(modsProvider);

    return mods.when(
      data: (data) {
        final issues = [
          ...data.loadWarnings,
          for (final skipped in data.skippedPaths.entries)
            '${skipped.key}\n${skipped.value}',
        ];
        return Column(children: [
          if (issues.isNotEmpty)
            ListTile(
              leading: const Icon(Icons.warning_amber),
              title: Text(
                  'Library partially loaded · ${data.skippedPaths.length} skipped'),
              trailing: const Text('View details'),
              onTap: () => showDialog<void>(
                  context: context,
                  builder: (dialog) => AlertDialog(
                        title: const Text('Library load issues'),
                        content: SizedBox(
                            width: 600,
                            height: 320,
                            child: ListView.builder(
                              itemCount: issues.length,
                              itemBuilder: (_, index) => ListTile(
                                  title: SelectableText(issues[index])),
                            )),
                        actions: [
                          TextButton(
                              onPressed: () => Navigator.pop(dialog),
                              child: const Text('Close'))
                        ],
                      )),
            ),
          Expanded(
              child: Row(children: [
            Expanded(flex: 2, child: ModsColumn()),
            Expanded(child: SelectedModView()),
          ])),
        ]);
      },
      error: (e, st) => Center(
        child: Padding(
          padding: const EdgeInsets.only(right: 40),
          child: ErrorMessage(
              e: e,
              onRetry: () {
                ref.read(modsProvider.notifier).loadModsData();
              }),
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

    return WithLogPanel(child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: 8,
            right: 4,
          ),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ModsSelector(),
              Search(searchQueryProvider: modsSearchQueryProvider),
              SortButton(),
              FilterButton(),
              BulkActionsMenu(),
              CustomTooltip(
                message:
                    """• Left-click a ${type.label} to see assets and actions
• Right-click a ${type.label} to see additional actions
• Left-click while holding ${Platform.isMacOS ? 'command' : 'control button'} to select multiple ${type.label}s
• Hovering over the backup icon on ${type.label}s shows times and file count mismatches
• Hovering over the Mods/Saves selector shows the number of Mods and Saves
• Bulk actions are affected by search and filters""",
                messageTextStyle: TextStyle(fontSize: 16, height: 2),
                child: Icon(
                  Icons.info_outline,
                  size: 32,
                ),
              )
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              top: 8,
              bottom: 8,
              right: 4,
            ),
            child: ModsView(),
          ),
        ),
        BulkActionsProgressBar(),
      ],
    ));
  }
}
