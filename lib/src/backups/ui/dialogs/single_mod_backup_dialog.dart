import 'dart:io' show FileSystemEntity, FileSystemEntityType;
import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/platform/desktop_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useMemoized, useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/backups/backup_filename.dart'
    show getBackupFilenameByMod;
import 'package:tts_mod_vault/src/backups/backup_status.dart'
    show ExistingBackupStatusEnum;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show PostBackupDeletionEnum;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;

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
      // The backup that "Replace existing" stands for needs no question. Any
      // other file does, also if the library shows no backup.
      final known = mod.backup?.filepath;
      var replace = hasExistingBackup &&
          locationChoice.value == BackupLocationChoice.replace &&
          known != null &&
          p.equals(known, target);
      if (!replace &&
          FileSystemEntity.typeSync(target, followLinks: false) !=
              FileSystemEntityType.notFound) {
        replace = await _confirmReplacing(context, target);
        if (!replace || !context.mounted) return;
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
        "Set a backup folder in Settings to show backup state after a restart or data refresh\nOr disable Backup State feature in Settings to hide this warning";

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
                  label: const Text('Select folder'),
                ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: effectiveFolder == null || effectiveFolder.isEmpty
                    ? null
                    : () => confirm(effectiveFolder),
                child: const Text('Confirm'),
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
                'Backup ${mod.saveName}',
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
                  const Expanded(
                    child: Text('Backup location:'),
                  ),
                  DropdownButton<BackupLocationChoice>(
                    mouseCursor: SystemMouseCursors.click,
                    value: locationChoice.value,
                    dropdownColor: Colors.white,
                    style: TextStyle(color: Colors.white),
                    underline: Container(
                      height: 2,
                      color: Colors.white,
                    ),
                    focusColor: Colors.transparent,
                    selectedItemBuilder: (BuildContext context) {
                      return [
                        Container(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Replace existing',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        Container(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Select new folder',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ];
                    },
                    items: [
                      DropdownMenuItem<BackupLocationChoice>(
                        value: BackupLocationChoice.replace,
                        child: Text(
                          'Replace existing',
                          style: const TextStyle(color: Colors.black),
                        ),
                      ),
                      DropdownMenuItem<BackupLocationChoice>(
                        value: BackupLocationChoice.selectNew,
                        child: Text(
                          'Select new folder',
                          style: const TextStyle(color: Colors.black),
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
                    checkColor: Colors.black,
                    activeColor: Colors.white,
                  ),
                  Text(
                    'Download missing assets first',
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
                const Expanded(
                  child: Text('After backup:'),
                ),
                DropdownButton<PostBackupDeletionEnum>(
                  mouseCursor: SystemMouseCursors.click,
                  value: selectedPostBackupDeletion.value,
                  dropdownColor: Colors.white,
                  style: TextStyle(color: Colors.white),
                  underline: Container(
                    height: 2,
                    color: Colors.white,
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
                        style: const TextStyle(color: Colors.black),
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
                    checkColor: Colors.black,
                    activeColor: Colors.white,
                  ),
                  const Text(
                    'Set as default backup folder',
                    style: TextStyle(color: Colors.white),
                  ),
                  const CustomTooltip(
                    message:
                        'After the backup finishes, this folder will be saved as your default backup folder and a full data reload will run.',
                    child: Icon(Icons.info_outline),
                  ),
                ],
              ),
            // Show current backup path
            if (hasExistingBackup &&
                locationChoice.value == BackupLocationChoice.replace)
              Text('Backup to: $existingBackupFolder')
            else
              Text(
                  'Backup to: ${selectedFolder.value.isEmpty ? "(select folder)" : selectedFolder.value}'),
          ],
        ),
      ),
    );
  }
}

Future<bool> _confirmReplacing(BuildContext context, String target) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialog) => AlertDialog(
      title: const Text('Backup already exists'),
      content: Text(
          'Replace this file? It can hold assets that are no longer on this '
          'computer.\n\n$target'),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: const Text('Keep it')),
        FilledButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: const Text('Replace')),
      ],
    ),
  );
  return confirmed == true;
}
