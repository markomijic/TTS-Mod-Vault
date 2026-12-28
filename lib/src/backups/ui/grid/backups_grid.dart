import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/backups/ui/select_backup.dart'
    show backupToRevealProvider;
import 'package:tts_mod_vault/src/library/ui/grid/library_grid.dart'
    show LibraryGrid;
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

    return LibraryGrid<ExistingBackup>(
      items: backups,
      toReveal: backupToRevealProvider,
      pathOf: (backup) => backup.filepath,
      card: (backup) => BackupsGridCard(backup: backup),
    );
  }
}
