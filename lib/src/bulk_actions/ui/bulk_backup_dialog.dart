import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:tts_mod_vault/src/shared/platform/desktop_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show BulkBackupBehaviorEnum, PostBackupDeletionEnum;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class BulkBackupDialog extends HookConsumerWidget {
  final String title;
  final BulkBackupBehaviorEnum initialBehavior;
  final Function(
    BulkBackupBehaviorEnum behavior,
    String folder,
    PostBackupDeletionEnum postBackupDeletion,
    bool setAsDefaultBackupFolder,
  ) onConfirm;

  const BulkBackupDialog({
    super.key,
    required this.title,
    required this.initialBehavior,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backupsDir = ref.watch(directoriesProvider).backupsDir;
    final showBackupState = ref.watch(settingsProvider).showBackupState;
    final selectedBehavior = useState(initialBehavior);
    final selectedFolder = useState(ref.read(directoriesProvider).backupsDir);
    final selectedPostBackupDeletion = useState(PostBackupDeletionEnum.none);
    final setAsDefault = useState(false);

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: AlertDialog(
        actions: [
          Row(
            spacing: 8,
            children: [
              ElevatedButton.icon(
                onPressed: () async {
                  String? folder = await pickFolder(
                    initialDirectory: backupsDir.isEmpty ? null : backupsDir,
                  );
                  if (folder != null) {
                    selectedFolder.value = folder;
                  }
                },
                icon: Icon(Icons.folder),
                label: Text(appText.selectFolder),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text(appText.cancel),
              ),
              ElevatedButton(
                style: primaryButtonStyle,
                onPressed: selectedFolder.value.isEmpty
                    ? null
                    : () {
                        onConfirm.call(
                          selectedBehavior.value,
                          selectedFolder.value,
                          selectedPostBackupDeletion.value,
                          setAsDefault.value,
                        );
                        Navigator.pop(context);
                      },
                child: Text(appText.backupButton),
              ),
            ],
          ),
        ],
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            SizedBox(
              width: 500,
              child: Text(
                title,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
            ),
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: Text(appText.ifBackupAlreadyExists),
                ),
                DropdownButton<BulkBackupBehaviorEnum>(
                  mouseCursor: SystemMouseCursors.click,
                  value: selectedBehavior.value,
                  dropdownColor: VaultColors.menu,
                  borderRadius: BorderRadius.circular(VaultShapes.radius),
                  style: TextStyle(color: Colors.white),
                  underline: Container(
                    height: 2,
                    color: VaultColors.line,
                  ),
                  focusColor: Colors.transparent,
                  selectedItemBuilder: (BuildContext context) {
                    return BulkBackupBehaviorEnum.values.map<Widget>((item) {
                      return Container(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          item.label,
                          style: TextStyle(color: Colors.white),
                        ),
                      );
                    }).toList();
                  },
                  items: BulkBackupBehaviorEnum.values.map((behavior) {
                    return DropdownMenuItem<BulkBackupBehaviorEnum>(
                      value: behavior,
                      child: Text(
                        behavior.label,
                        style: const TextStyle(color: VaultColors.onControl),
                      ),
                    );
                  }).toList(),
                  onChanged: (BulkBackupBehaviorEnum? newValue) {
                    if (newValue != null) {
                      selectedBehavior.value = newValue;
                    }
                  },
                ),
              ],
            ),
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: Text(appText.afterBackup),
                ),
                DropdownButton<PostBackupDeletionEnum>(
                  mouseCursor: SystemMouseCursors.click,
                  value: selectedPostBackupDeletion.value,
                  dropdownColor: VaultColors.menu,
                  borderRadius: BorderRadius.circular(VaultShapes.radius),
                  style: TextStyle(color: Colors.white),
                  underline: Container(
                    height: 2,
                    color: VaultColors.line,
                  ),
                  focusColor: Colors.transparent,
                  selectedItemBuilder: (BuildContext context) {
                    return PostBackupDeletionEnum.values.map<Widget>((item) {
                      return Container(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          item.label,
                          style: TextStyle(color: Colors.white),
                        ),
                      );
                    }).toList();
                  },
                  items: PostBackupDeletionEnum.values.map((deletion) {
                    return DropdownMenuItem<PostBackupDeletionEnum>(
                      value: deletion,
                      child: Text(
                        deletion.label,
                        style: const TextStyle(color: VaultColors.onControl),
                      ),
                    );
                  }).toList(),
                  onChanged: (PostBackupDeletionEnum? newValue) {
                    if (newValue != null) {
                      selectedPostBackupDeletion.value = newValue;
                    }
                  },
                ),
              ],
            ),
            if (backupsDir.isEmpty && showBackupState)
              Row(
                children: [
                  SizedBox(width: 4),
                  Icon(Icons.warning_amber_rounded),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                        appText.backupStateHint),
                  ),
                ],
              ),
            if (backupsDir.isEmpty)
              Row(
                spacing: 4,
                children: [
                  Checkbox(
                    visualDensity: VisualDensity.compact,
                    value: setAsDefault.value,
                    onChanged: (value) {
                      setAsDefault.value = value ?? false;
                    },
                    checkColor: VaultColors.onAccent,
                    activeColor: VaultColors.accent,
                  ),
                  Text(
                    appText.setAsDefaultBackupFolder,
                    style: TextStyle(color: Colors.white),
                  ),
                  CustomTooltip(
                    message:
                        appText.defaultFolderHintBulk,
                    child: Icon(Icons.info_outline),
                  ),
                ],
              ),
            Text(appText.saveNewBackupsTo(selectedFolder.value)),
          ],
        ),
      ),
    );
  }
}
