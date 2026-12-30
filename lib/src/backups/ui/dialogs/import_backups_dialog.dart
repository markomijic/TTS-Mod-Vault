import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show HookWidget, useState;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

/// What an import does with a JSON file that is newer than the one in the backup.
enum NewerFiles {
  keepMine,
  useBackup,
  ask;

  String get label => switch (this) {
        keepMine => appText.keepMyNewerFile,
        useBackup => appText.useTheBackupsFile,
        ask => appText.askEachTime,
      };
}

typedef ImportOptions = ({bool skipImported, NewerFiles newerFiles});

/// Asks how to import several backups. Closes with [ImportOptions], or null when
/// the user cancels.
class ImportBackupsDialog extends HookWidget {
  const ImportBackupsDialog({
    super.key,
    required this.title,
    this.importedCount = 0,
    this.hasOthers = true,
  });

  final String title;

  /// How many can be skipped because they are already imported.
  final int importedCount;

  /// Whether anything is left after skipping those.
  final bool hasOthers;

  @override
  Widget build(BuildContext context) {
    final skipImported = useState(importedCount > 0);
    final newerFiles = useState(NewerFiles.keepMine);
    final hasNothingToDo = skipImported.value && !hasOthers;

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: AlertDialog(
        content: SizedBox(
          width: 500,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w500)),
                if (importedCount > 0)
                  Row(
                    spacing: 4,
                    children: [
                      Checkbox(
                        value: skipImported.value,
                        checkColor: VaultColors.onAccent,
                        activeColor: VaultColors.accent,
                        visualDensity: VisualDensity.compact,
                        onChanged: (value) =>
                            skipImported.value = value ?? false,
                      ),
                      Expanded(
                        child: Text(appText.skipImported(importedCount)),
                      ),
                    ],
                  ),
                Row(
                  spacing: 8,
                  children: [
                    Expanded(
                      child: Text(
                          appText.newerFileQuestion),
                    ),
                    DropdownButton<NewerFiles>(
                      mouseCursor: SystemMouseCursors.click,
                      value: newerFiles.value,
                      dropdownColor: VaultColors.menu,
                      borderRadius: BorderRadius.circular(VaultShapes.radius),
                      underline: Container(height: 2, color: VaultColors.line),
                      focusColor: Colors.transparent,
                      selectedItemBuilder: (_) => [
                        for (final choice in NewerFiles.values)
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(choice.label,
                                style: const TextStyle(color: Colors.white)),
                          ),
                      ],
                      items: [
                        for (final choice in NewerFiles.values)
                          DropdownMenuItem(
                            value: choice,
                            child: Text(choice.label,
                                style: const TextStyle(color: VaultColors.onControl)),
                          ),
                      ],
                      onChanged: (choice) =>
                          newerFiles.value = choice ?? newerFiles.value,
                    ),
                  ],
                ),
                Text(
                  hasNothingToDo
                      ? appText.allAlreadyImported
                      : appText.assetsImportedEitherWay,
                  style: const TextStyle(fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(appText.cancel),
          ),
          ElevatedButton(
            style: primaryButtonStyle,
            onPressed: hasNothingToDo
                ? null
                : () => Navigator.of(context).pop<ImportOptions>((
                      skipImported: skipImported.value,
                      newerFiles: newerFiles.value,
                    )),
            child: Text(appText.importButton),
          ),
        ],
      ),
    );
  }
}
