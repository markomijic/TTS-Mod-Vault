import 'dart:io' show FileSystemEntity, FileSystemEntityType;
import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:tts_mod_vault/src/shared/platform/desktop_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useMemoized, useRef, useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/backups/creation/backup_target.dart'
    show OtherOwner;
import 'package:tts_mod_vault/src/backups/backup_filename.dart'
    show getBackupFilenameByMod;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupProvider;
import 'package:tts_mod_vault/src/backups/backup_status.dart'
    show ExistingBackupStatusEnum;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show PostBackupDeletionEnum;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod, ModTypeEnum;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

enum BackupLocationChoice { replace, selectNew }

class SingleModBackupDialog extends HookConsumerWidget {
  final Mod mod;
  final Function(
    String backupFolder,
    bool replaceExisting,
    bool downloadMissingFirst,
    PostBackupDeletionEnum postBackupDeletion,
    bool setAsDefaultBackupFolder,
  ) onConfirm;

  const SingleModBackupDialog({
    super.key,
    required this.mod,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backupsDir = ref.watch(directoriesProvider).backupsDir;
    final showBackupState = ref.watch(settingsProvider).showBackupState;

    final hasExistingBackup =
        mod.backupStatus != ExistingBackupStatusEnum.noBackup;
    final existingBackupFolder = hasExistingBackup && mod.backup != null
        ? p.dirname(mod.backup!.filepath)
        : null;

    final hasMissingAssets = useMemoized(() {
      return mod.getAllAssets().any((asset) => !asset.fileExists);
    }, [mod]);

    final locationChoice = useState(BackupLocationChoice.replace);
    final selectedFolder = useState(backupsDir);
    final downloadMissingFirst = useState(false);
    final selectedPostBackupDeletion = useState(PostBackupDeletionEnum.none);
    final setAsDefault = useState(false);
    final isConfirming = useRef(false);

    // Determine which folder will be used for backup
    final effectiveFolder = hasExistingBackup &&
            locationChoice.value == BackupLocationChoice.replace
        ? existingBackupFolder
        : selectedFolder.value;

    Future<void> confirm(String folder) async {
      final target = p.join(
        folder,
        getBackupFilenameByMod(
          mod,
          ref.read(settingsProvider).forceBackupJsonFilename,
        ),
      );
      // The backup that "Replace existing" stands for needs no question, unless
      // it could belong to another entry. Any other file does, also if the
      // library shows no backup.
      final known = mod.backup?.filepath;
      var replace = hasExistingBackup &&
          locationChoice.value == BackupLocationChoice.replace &&
          known != null &&
          p.equals(known, target);
      if (FileSystemEntity.typeSync(target, followLinks: false) !=
          FileSystemEntityType.notFound) {
        final other = await ref
            .read(backupProvider.notifier)
            .sharedBackups()
            .otherOwner(target, mod);
        // A cancelled dialog is still mounted while it fades out.
        if (!context.mounted || ModalRoute.of(context)?.isCurrent != true) {
          return;
        }
        if (other != null || !replace) {
          replace = await _confirmReplacing(context, target, mod, other);
          if (!replace || !context.mounted) return;
        }
      }
      onConfirm(
        folder,
        replace,
        downloadMissingFirst.value,
        selectedPostBackupDeletion.value,
        setAsDefault.value,
      );
      Navigator.pop(context);
    }

    final showWarning = showBackupState && backupsDir.isEmpty;
    final setBackupFolderMessage =
        appText.backupStateHint;

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: AlertDialog(
        actions: [
          Row(
            spacing: 8,
            children: [
              if (!hasExistingBackup ||
                  locationChoice.value == BackupLocationChoice.selectNew)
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
                onPressed: effectiveFolder == null || effectiveFolder.isEmpty
                    ? null
                    : () async {
                        // Looking into the existing backup can take a moment.
                        if (isConfirming.value) return;
                        isConfirming.value = true;
                        try {
                          await confirm(effectiveFolder);
                        } finally {
                          isConfirming.value = false;
                        }
                      },
                child: Text(appText.backupButton),
              ),
            ],
          ),
        ],
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            SizedBox(
              width: 500,
              child: Text(
                appText.backupEntryTitle(mod.saveName),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
            ),
            // Backup location choice (only if backup exists)
            if (hasExistingBackup)
              Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: Text(appText.backupLocation),
                  ),
                  DropdownButton<BackupLocationChoice>(
                    mouseCursor: SystemMouseCursors.click,
                    value: locationChoice.value,
                    dropdownColor: VaultColors.menu,
                    borderRadius: BorderRadius.circular(VaultShapes.radius),
                    style: TextStyle(color: Colors.white),
                    underline: Container(
                      height: 2,
                      color: VaultColors.line,
                    ),
                    focusColor: Colors.transparent,
                    selectedItemBuilder: (BuildContext context) {
                      return [
                        Container(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            appText.replaceExisting,
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        Container(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            appText.selectNewFolder,
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ];
                    },
                    items: [
                      DropdownMenuItem<BackupLocationChoice>(
                        value: BackupLocationChoice.replace,
                        child: Text(
                          appText.replaceExisting,
                          style: const TextStyle(color: VaultColors.onControl),
                        ),
                      ),
                      DropdownMenuItem<BackupLocationChoice>(
                        value: BackupLocationChoice.selectNew,
                        child: Text(
                          appText.selectNewFolder,
                          style: const TextStyle(color: VaultColors.onControl),
                        ),
                      ),
                    ],
                    onChanged: (BackupLocationChoice? newValue) {
                      if (newValue != null) {
                        locationChoice.value = newValue;
                      }
                    },
                  ),
                ],
              ),
            // Download missing assets checkbox
            if (hasMissingAssets)
              Row(
                spacing: 8,
                children: [
                  Checkbox(
                    visualDensity: VisualDensity.compact,
                    value: downloadMissingFirst.value,
                    onChanged: (value) {
                      downloadMissingFirst.value = value ?? false;
                    },
                    checkColor: VaultColors.onAccent,
                    activeColor: VaultColors.accent,
                  ),
                  Text(
                    appText.downloadMissingAssetsFirst,
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            // After backup dropdown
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
            // Warning about backup folder
            if (showWarning)
              Row(
                children: [
                  SizedBox(width: 4),
                  Icon(Icons.warning_amber_rounded),
                  SizedBox(width: 8),
                  Expanded(child: Text(setBackupFolderMessage)),
                ],
              ),
            // Offer to save the chosen folder as the default backup folder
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
                        appText.defaultFolderHint,
                    child: Icon(Icons.info_outline),
                  ),
                ],
              ),
            // Show current backup path
            if (hasExistingBackup &&
                locationChoice.value == BackupLocationChoice.replace)
              Text(appText.backupTo('$existingBackupFolder'))
            else
              Text(
                appText.backupTo(
                  selectedFolder.value.isEmpty
                      ? appText.noFolderSelected
                      : selectedFolder.value,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// [other] is the entry that the backup at [target] could belong to instead.
Future<bool> _confirmReplacing(
    BuildContext context, String target, Mod mod, OtherOwner? other) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialog) => AlertDialog(
      title: Text(other == null
          ? appText.backupAlreadyExists
          : appText.backupOfAnotherEntry),
      content: Text(other == null
          ? appText.replaceUnknownBackup(target)
          : appText.replaceBackupOfAnother(
              other.name,
              // Saved objects are named after their file.
              mod.modType == ModTypeEnum.savedObject
                  ? appText.renameJsonToKeepBoth
                  : appText.renameEntryToKeepBoth,
              target,
            )),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(appText.keepIt)),
        FilledButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(appText.replace)),
      ],
    ),
  );
  return confirmed == true;
}
