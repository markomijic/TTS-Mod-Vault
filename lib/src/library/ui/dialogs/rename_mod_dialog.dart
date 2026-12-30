import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart'
    show useState, useTextEditingController;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod, ModTypeEnum;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class RenameModDialog extends HookConsumerWidget {
  final Mod mod;

  const RenameModDialog({super.key, required this.mod});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nameController = useTextEditingController(text: mod.saveName);
    final isRenaming = useState(false);
    final hasBackup = mod.backup != null;
    final renameBackup = useState(true);

    Future<void> rename() async {
      final name = nameController.text.trim();
      if (name.isEmpty) {
        showSnackBar(context, appText.pleaseEnterAValidName);
        return;
      }

      isRenaming.value = true;

      await ref
          .read(modsProvider.notifier)
          .renameMod(mod, name, renameBackup: hasBackup && renameBackup.value);

      if (context.mounted) Navigator.of(context).pop();
    }

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: AlertDialog(
        content: SizedBox(
          width: 700,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            spacing: 16,
            children: [
              Text(
                appText.renameEntry(mod.modType.label),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              Text(
                mod.modType == ModTypeEnum.savedObject
                    ? appText.renameFileHint
                    : appText.renameHint,
                style: TextStyle(fontSize: 16),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(appText.name, style: TextStyle(fontSize: 16)),
                  TextField(
                    controller: nameController,
                    autofocus: true,
                    cursorColor: VaultColors.onControl,
                    style: TextStyle(
                      color: VaultColors.onControl,
                      fontWeight: FontWeight.bold,
                    ),
                    onSubmitted: (_) {
                      if (!isRenaming.value) rename();
                    },
                    decoration: InputDecoration(
                      fillColor: VaultColors.field,
                      filled: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
              if (hasBackup)
                CheckboxListTile(
                  value: renameBackup.value,
                  checkColor: VaultColors.onAccent,
                  activeColor: VaultColors.accent,
                  visualDensity: VisualDensity.compact,
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  onChanged: isRenaming.value
                      ? null
                      : (value) => renameBackup.value = value ?? false,
                  title: Text(
                    appText.renameBackupToo(mod.modType.label),
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              Row(
                spacing: 8,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: isRenaming.value
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: Text(appText.cancel),
                  ),
                  ElevatedButton.icon(
                    onPressed: isRenaming.value ? null : rename,
                    icon: Icon(Icons.drive_file_rename_outline),
                    label: Text(appText.renameButton),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
