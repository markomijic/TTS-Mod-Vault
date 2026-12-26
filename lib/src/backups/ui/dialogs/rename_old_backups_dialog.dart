import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart'
    show useState, useMemoized, useEffect;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show existingBackupsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class RenameOldBackupsDialog extends HookConsumerWidget {
  const RenameOldBackupsDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backupsDir = ref.watch(directoriesProvider).backupsDir;
    final existingBackups = ref.watch(existingBackupsProvider);

    final selectedIndices = useState<Set<int>>({});
    final renamingInProgress = useState(false);

    // Calculate which files need fixing and what they should be renamed to
    final renamingData = useMemoized(() {
      final data = <RenameData>[];

      for (int i = 0; i < existingBackups.backups.length; i++) {
        final original = existingBackups.backups[i].filename;
        final fixed = fixFilename(original);

        if (original != fixed) {
          data.add(RenameData(
            index: i,
            original: original,
            fixed: fixed,
          ));
        }
      }

      return data;
    }, [existingBackups.backups]);

    // Initialize selected items when data loads
    useEffect(() {
      if (renamingData.isNotEmpty && selectedIndices.value.isEmpty) {
        selectedIndices.value = Set.from(renamingData.map((d) => d.index));
      }
      return null;
    }, [renamingData]);

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: Dialog(
        backgroundColor: Theme.of(context).colorScheme.surface,
        child: SizedBox(
          width: 1280 * 0.95,
          height: 720 * 0.95,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Row(
                  spacing: 4,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                        appText.renameOldBackupsIntro),
                    CustomTooltip(
                      message:
                          appText.renameOldBackupsHelp,
                      child: Icon(
                        Icons.info_outline,
                        size: 30,
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: Column(
                    spacing: 8,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            appText.currentName,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            appText.fixedName,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Expanded(
                        child: renamingData.isEmpty
                            ? Center(
                                child: Text(
                                  backupsDir.isEmpty
                                      ? appText.backupFolderMissing
                                      : appText.allFilesAreCorrectlyNamed,
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              )
                            : ListView.builder(
                                itemCount: renamingData.length,
                                itemBuilder: (context, index) {
                                  final data = renamingData[index];
                                  final isSelected = selectedIndices.value
                                      .contains(data.index);

                                  return Container(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.grey[850],
                                      border: Border(
                                        bottom: BorderSide(
                                          color: Colors.white,
                                          width: 1,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      spacing: 4,
                                      children: [
                                        SizedBox.shrink(),
                                        Expanded(
                                          child: CustomTooltip(
                                            waitDuration:
                                                Duration(milliseconds: 350),
                                            message: data.fixed,
                                            child: Text(
                                              data.original,
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  overflow:
                                                      TextOverflow.ellipsis),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: CustomTooltip(
                                            waitDuration:
                                                Duration(milliseconds: 350),
                                            message: data.fixed,
                                            child: Text(
                                              data.fixed,
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  overflow:
                                                      TextOverflow.ellipsis),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(right: 8),
                                          child: Checkbox(
                                            value: isSelected,
                                            checkColor: Colors.black,
                                            activeColor: Colors.white,
                                            onChanged: (value) {
                                              final newSet = Set<int>.from(
                                                  selectedIndices.value);
                                              if (value == true) {
                                                newSet.add(data.index);
                                              } else {
                                                newSet.remove(data.index);
                                              }
                                              selectedIndices.value = newSet;
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  spacing: 8,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        selectedIndices.value =
                            Set.from(renamingData.map((d) => d.index));
                      },
                      child: Text(appText.selectAll),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        selectedIndices.value = {};
                      },
                      child: Text(appText.deselectAll),
                    ),
                    Text(
                      appText.selectedOf(
                        selectedIndices.value.length,
                        renamingData.length,
                      ),
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Spacer(),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(appText.cancel),
                    ),
                    CustomTooltip(
                      message:
                          appText.renameOldBackupsAfter,
                      child: ElevatedButton.icon(
                        onPressed: selectedIndices.value.isEmpty
                            ? null
                            : () async {
                                if (renamingInProgress.value) return;

                                renamingInProgress.value = true;

                                final List<RenameData> filesToRename = [];

                                for (final data in renamingData) {
                                  if (selectedIndices.value
                                      .contains(data.index)) {
                                    filesToRename.add(data);
                                  }
                                }

                                bool filesRenamed = false;

                                final catalog = ref.read(existingBackupsProvider.notifier);
                                final loader = ref.read(modsProvider.notifier);
                                for (final file in filesToRename) {
                                  final result = await catalog.renameBackupFile(
                                    existingBackups.backups[file.index],
                                    file.fixed,
                                  );
                                  if (result != null) filesRenamed = true;
                                }

                                if (filesRenamed) {
                                  await loader.loadModsData();
                                }

                                if (context.mounted) {
                                  Navigator.pop(context, filesToRename);
                                }
                              },
                        icon: const Icon(Icons.edit),
                        label: Text(
                          selectedIndices.value.isEmpty
                              ? appText.selectFilesToRename
                              : appText.renameFiles(
                                  selectedIndices.value.length,
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String fixFilename(String filename) {
    // Only process .ttsmod files
    if (!filename.endsWith('.ttsmod')) {
      return filename;
    }

    // Match pattern: anything(something).ttsmod
    final regExp = RegExp(r'^(.*)\(([^)]+)\)\.ttsmod$');
    final match = regExp.firstMatch(filename);

    if (match == null) {
      return filename; // No parentheses found, return as is
    }

    final baseName = match.group(1)!.trim();
    final insideParens = match.group(2)!;

    // Number inside parentheses - add space
    if (int.tryParse(insideParens) != null) {
      return '$baseName ($insideParens).ttsmod';
    }

    return '$baseName.ttsmod';
  }
}

class RenameData {
  final int index;
  final String original;
  final String fixed;

  const RenameData({
    required this.index,
    required this.original,
    required this.fixed,
  });
}
