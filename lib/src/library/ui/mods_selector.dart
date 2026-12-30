import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, ProviderListenableSelect, WidgetRef;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show existingBackupsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider, selectedModTypeProvider;
import 'package:tts_mod_vault/src/library/library_section.dart'
    show showBackups, showBackupsProvider, showMods;
import 'package:tts_mod_vault/src/library/mod.dart' show ModTypeEnum;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

/// Chooses between the mods, saves, saved objects and backups.
class ModsSelector extends ConsumerWidget {
  const ModsSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(modsProvider).value;
    final backupCount = ref.watch(
      existingBackupsProvider.select((catalog) => catalog.backups.length),
    );
    final type = ref.watch(selectedModTypeProvider);
    final isBackups = ref.watch(showBackupsProvider);
    final showSavedObjects = ref.watch(
      settingsProvider.select((settings) => settings.showSavedObjects),
    );
    final hasBackupFolder = ref.watch(
      directoriesProvider.select((dirs) => dirs.backupsDir.isNotEmpty),
    );

    // Without a type it's the backups.
    final sections = <({String label, int count, ModTypeEnum? type})>[
      (
        label: appText.modsTitle,
        count: data?.mods.length ?? 0,
        type: ModTypeEnum.mod,
      ),
      (
        label: appText.savesTitle,
        count: data?.saves.length ?? 0,
        type: ModTypeEnum.save,
      ),
      if (showSavedObjects)
        (
          label: appText.savedObjectsTitle,
          count: data?.savedObjects.length ?? 0,
          type: ModTypeEnum.savedObject,
        ),
      if (hasBackupFolder)
        (label: appText.backups, count: backupCount, type: null),
    ];
    final counts = [
      for (final section in sections)
        if (section.count > 0)
          '${section.count} ${section.label.toLowerCase()}',
    ];

    return CustomTooltip(
      message: counts.isEmpty ? null : counts.join(', '),
      waitDuration: const Duration(milliseconds: 300),
      child: FittedBox(
        // Only a very narrow window makes it smaller.
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: SizedBox(
          height: 32,
          child: ToggleButtons(
            // Unselect items colors
            color: Colors.white,
            borderColor: VaultColors.line,
            // Selected items colors
            selectedColor: VaultColors.onAccent, // Text
            fillColor: VaultColors.accent, // Background
            selectedBorderColor: VaultColors.accent,
            isSelected: [
              for (final section in sections)
                section.type == (isBackups ? null : type),
            ],
            onPressed: (index) {
              if (ref.read(actionInProgressProvider)) return;
              final chosen = sections[index].type;
              chosen == null ? showBackups(ref) : showMods(ref, chosen);
            },
            borderRadius: BorderRadius.circular(VaultShapes.radius),
            children: [
              for (final section in sections)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    section.label,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
