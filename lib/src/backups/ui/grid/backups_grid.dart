import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/backups/ui/select_backup.dart'
    show backupToRevealProvider;
import 'package:tts_mod_vault/src/library/ui/use_reveal_scroll.dart'
    show useRevealScroll;
import 'package:tts_mod_vault/src/backups/ui/grid/backups_grid_card.dart'
    show BackupsGridCard;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class BackupsGrid extends StatelessWidget {
  final List<ExistingBackup> backups;

  const BackupsGrid({super.key, required this.backups});

  @override
  Widget build(BuildContext context) {
    if (backups.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.only(right: 40),
          child: Text(
            appText.noBackupsFound,
            style: TextStyle(fontSize: 48),
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount =
            constraints.maxWidth > 500 ? constraints.maxWidth ~/ 220 : 1;

        return _Grid(backups: backups, crossAxisCount: crossAxisCount);
      },
    );
  }
}

class _Grid extends HookConsumerWidget {
  final List<ExistingBackup> backups;
  final int crossAxisCount;

  const _Grid({required this.backups, required this.crossAxisCount});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GridView.builder(
      controller: useRevealScroll(ref, backupToRevealProvider, backups,
          (backup) => backup.filepath, crossAxisCount),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        crossAxisCount: crossAxisCount,
      ),
      itemCount: backups.length,
      itemBuilder: (context, index) {
        return BackupsGridCard(backup: backups[index]);
      },
    );
  }
}
