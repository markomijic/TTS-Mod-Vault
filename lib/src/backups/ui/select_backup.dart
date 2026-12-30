import 'package:flutter/gestures.dart'
    show
        PointerDeviceKind,
        PointerDownEvent,
        kPrimaryButton,
        kSecondaryButton;
import 'package:flutter/services.dart' show HardwareKeyboard;
import 'package:hooks_riverpod/hooks_riverpod.dart' show WidgetRef;
import 'package:hooks_riverpod/legacy.dart' show StateProvider;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart';
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:tts_mod_vault/src/backups/ui/backup_context_menu.dart'
    show showBackupContextMenu;
import 'package:tts_mod_vault/src/library/library_section.dart'
    show showBackups, showBackupsProvider;

/// Clicks on a backup do the same as on a mod.
void onBackupPointerDown(
  BuildContext context,
  WidgetRef ref,
  PointerDownEvent event,
  ExistingBackup backup,
) {
  if (ref.read(actionInProgressProvider)) return;

  final selection = ref.read(selectedBackupPathsProvider.notifier);
  final path = backup.filepath;
  if (event.buttons == kSecondaryButton) {
    selection.state = {path};
    showBackupContextMenu(context, event.position, backup);
  } else if (event.buttons == kPrimaryButton) {
    final keyboard = HardwareKeyboard.instance;
    final addsToSelection = event.kind == PointerDeviceKind.mouse &&
        (keyboard.isControlPressed || keyboard.isMetaPressed);
    final selected = selection.state;
    selection.state = !addsToSelection
        ? {path}
        : selected.contains(path)
            ? ({...selected}..remove(path))
            : {...selected, path};
  }
}

/// The path of the backup that the grid or list still has to scroll to.
final backupToRevealProvider = StateProvider<String?>((ref) => null);

/// Selects the backup and scrolls to it. The search and the filters stay unless
/// they hide it. Returns false when there is no such backup.
bool revealBackup(WidgetRef ref, String path) {
  final backups = ref.read(existingBackupsProvider).backups;
  if (!backups.any((backup) => backup.filepath == path)) return false;

  if (!ref.read(showBackupsProvider)) showBackups(ref);
  bool isHidden() => !ref
      .read(filteredBackupsProvider)
      .any((backup) => backup.filepath == path);
  if (isHidden()) ref.read(backupsSearchQueryProvider.notifier).state = '';
  if (isHidden()) {
    ref.read(backupSortAndFilterProvider.notifier)
      ..clearFilteredFolders()
      ..clearFilteredMatchStatuses();
  }
  ref.read(selectedBackupPathsProvider.notifier).state = {path};
  ref.read(backupToRevealProvider.notifier).state = path;
  return true;
}
