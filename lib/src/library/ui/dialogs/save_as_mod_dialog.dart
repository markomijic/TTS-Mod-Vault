import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:tts_mod_vault/src/shared/platform/desktop_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart'
    show useState, useTextEditingController;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class SaveAsModDialog extends HookConsumerWidget {
  final Mod save;

  const SaveAsModDialog({super.key, required this.save});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fileNameController = useTextEditingController(
      text: p.basenameWithoutExtension(save.jsonFilePath),
    );
    final targetDirectory =
        useState(p.normalize(ref.read(directoriesProvider).workshopDir));
    final isSaving = useState(false);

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
                appText.saveAsMod,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              Text(
                appText.saveAsModHint,
                style: TextStyle(fontSize: 16),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(appText.fileName, style: TextStyle(fontSize: 16)),
                  TextField(
                    controller: fileNameController,
                    cursorColor: VaultColors.onControl,
                    style: TextStyle(
                        color: VaultColors.onControl, fontWeight: FontWeight.bold),
                    decoration: InputDecoration(
                      fillColor: VaultColors.field,
                      filled: true,
                      border: OutlineInputBorder(),
                      suffixIcon: Align(
                        widthFactor: 1.0,
                        heightFactor: 1.0,
                        child: Padding(
                          padding: EdgeInsets.only(left: 4, right: 12),
                          child: Text(
                            '.json',
                            style: TextStyle(
                                color: VaultColors.onControl,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                appText.saveToFolder(targetDirectory.value),
                style: TextStyle(fontSize: 16),
              ),
              Row(
                spacing: 8,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton.icon(
                    onPressed: isSaving.value
                        ? null
                        : () async {
                            String? dir;
                            try {
                              dir = await pickFolder(
                                initialDirectory: targetDirectory.value,
                              );
                            } catch (e) {
                              debugPrint("File picker error $e");
                              if (context.mounted) {
                                showSnackBar(
                                    context, appText.failedToOpenFilePicker);
                              }
                              return;
                            }

                            if (dir == null) return;

                            targetDirectory.value = p.normalize(dir);
                          },
                    icon: Icon(Icons.folder),
                    label: Text(appText.selectFolder),
                  ),
                  Spacer(),
                  ElevatedButton(
                    onPressed: isSaving.value
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: Text(appText.cancel),
                  ),
                  ElevatedButton.icon(
                    onPressed: isSaving.value
                        ? null
                        : () async {
                            final fileName = fileNameController.text.trim();
                            if (fileName.isEmpty) {
                              showSnackBar(
                                  context, appText.pleaseEnterAValidFileName);
                              return;
                            }

                            isSaving.value = true;

                            await ref.read(modsProvider.notifier).saveAsMod(
                                  save,
                                  targetDirectory.value,
                                  fileName,
                                );

                            if (context.mounted) Navigator.of(context).pop();
                          },
                    icon: Icon(Icons.drive_file_move),
                    label: Text(appText.saveAsMod),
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
