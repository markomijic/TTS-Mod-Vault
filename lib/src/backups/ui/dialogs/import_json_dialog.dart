import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:tts_mod_vault/src/shared/platform/desktop_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:path/path.dart' as path;
import 'package:tts_mod_vault/src/library/mod.dart' show ModTypeEnum;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class ImportJsonDialog extends HookConsumerWidget {
  final Function(
    String jsonFilePath,
    String destinationFolder,
    ModTypeEnum modType,
    String? pngFilePath,
  )
  onConfirm;

  const ImportJsonDialog({super.key, required this.onConfirm});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workshopDir = ref.watch(directoriesProvider).workshopDir;
    final savesDir = ref.watch(directoriesProvider).savesDir;
    final savedObjectsDir = ref.watch(directoriesProvider).savedObjectsDir;

    final jsonFile = useState<String?>(null);
    final pngFile = useState<String?>(null);
    final folderPath = useState(workshopDir);
    final modType = useState(ModTypeEnum.mod);

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: AlertDialog(
        contentPadding: EdgeInsets.all(24),
        actions: [
          Row(
            spacing: 8,
            children: [
              ElevatedButton.icon(
                onPressed: () async {
                  try {
                    final initialFolder = folderPath.value;
                    final normalizedPath = path.normalize(initialFolder);
                    final folder = await pickFolder(
                      initialDirectory: normalizedPath,
                    );
                    if (folder != null) {
                      folderPath.value = folder;
                    }
                  } catch (e) {
                    if (context.mounted) showSnackBar(context, e.toString());
                  }
                },
                icon: const Icon(Icons.folder),
                label: Text(appText.selectFolder),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text(appText.cancel),
              ),
              ElevatedButton.icon(
                style: primaryButtonStyle,
                onPressed: () {
                  if (jsonFile.value == null || folderPath.value.isEmpty) {
                    return;
                  }

                  final filePath = jsonFile.value!;
                  // First, because the import can open a dialog itself.
                  Navigator.pop(context);
                  onConfirm.call(
                    filePath,
                    folderPath.value,
                    modType.value,
                    pngFile.value,
                  );
                },
                icon: const Icon(Icons.upload_file),
                label: Text(appText.importButton),
              ),
            ],
          ),
        ],
        content: SizedBox(
          width: 700,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Text(
                appText.importJson,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              Row(
                children: [
                  Text(
                    appText.jsonFilepath(
                      jsonFile.value != null
                          ? path.basename(jsonFile.value!)
                          : '',
                    ),
                    style: const TextStyle(fontSize: 16),
                  ),
                  Spacer(),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () async {
                  try {
                    final result = await pickImportFile('json');
                    if (result != null) {
                      jsonFile.value = result;
                    }
                  } catch (e) {
                    if (context.mounted) showSnackBar(context, e.toString());
                  }
                },
                icon: const Icon(Icons.file_open),
                label: Text(appText.selectJson),
              ),
              Row(
                children: [
                  Text(
                    appText.imageFilepath(
                      pngFile.value != null
                          ? path.basename(pngFile.value!)
                          : '',
                    ),
                    style: const TextStyle(fontSize: 16),
                  ),
                  if (pngFile.value != null)
                    IconButton(
                      icon: const Icon(Icons.clear),
                      mouseCursor: SystemMouseCursors.click,
                      onPressed: () => pngFile.value = null,
                      tooltip: appText.clearSelection,
                    ),
                  Spacer(),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () async {
                  try {
                    final result = await pickImportFile('png');
                    if (result != null) {
                      pngFile.value = result;
                    }
                  } catch (e) {
                    if (context.mounted) showSnackBar(context, e.toString());
                  }
                },
                icon: const Icon(Icons.image),
                label: Text(appText.selectImageOptional),
              ),
              if (jsonFile.value != null && pngFile.value != null)
                Text(
                  appText.savedAsPng(
                    path.basenameWithoutExtension(
                      path.basename(jsonFile.value!),
                    ),
                  ),
                  style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                ),
              // const Divider(),
              Row(
                spacing: 8,
                children: [
                  Text(appText.typeField, style: TextStyle(fontSize: 16)),
                  DropdownButton<ModTypeEnum>(
                    mouseCursor: SystemMouseCursors.click,
                    value: modType.value,
                    dropdownColor: VaultColors.menu,
                    borderRadius: BorderRadius.circular(VaultShapes.radius),
                    style: const TextStyle(color: Colors.white),
                    underline: Container(height: 2, color: VaultColors.line),
                    focusColor: Colors.transparent,
                    selectedItemBuilder: (BuildContext context) {
                      return ModTypeEnum.values.map<Widget>((item) {
                        return Container(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            item.label.toUpperCase(),
                            style: const TextStyle(color: Colors.white),
                          ),
                        );
                      }).toList();
                    },
                    items: ModTypeEnum.values.map((type) {
                      return DropdownMenuItem<ModTypeEnum>(
                        value: type,
                        child: Text(
                          type.label.toUpperCase(),
                          style: const TextStyle(color: VaultColors.onControl),
                        ),
                      );
                    }).toList(),
                    onChanged: (ModTypeEnum? newValue) {
                      if (newValue != null) {
                        modType.value = newValue;

                        switch (newValue) {
                          case ModTypeEnum.mod:
                            folderPath.value = workshopDir;
                            break;
                          case ModTypeEnum.save:
                            folderPath.value = savesDir;
                            break;
                          case ModTypeEnum.savedObject:
                            folderPath.value = savedObjectsDir;
                            break;
                        }
                      }
                    },
                  ),
                ],
              ),
              Text(
                appText.importTo(folderPath.value),
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
