import 'dart:ui' show ImageFilter;

import 'package:file_picker/file_picker.dart'
    show FilePicker, FilePickerResult, FileType;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:path/path.dart' as path;
import 'package:tts_mod_vault/src/state/mods/mod_model.dart' show ModTypeEnum;
import 'package:tts_mod_vault/src/state/provider.dart' show directoriesProvider;
import 'package:tts_mod_vault/src/utils.dart' show showSnackBar;

class ImportJsonDialog extends HookConsumerWidget {
  final Function(
    String jsonFilePath,
    String destinationFolder,
    ModTypeEnum modType,
    String? pngFilePath,
  ) onConfirm;

  const ImportJsonDialog({
    super.key,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workshopDir = ref.watch(directoriesProvider).workshopDir;
    final savesDir = ref.watch(directoriesProvider).savesDir;
    final savedObjectsDir = ref.watch(directoriesProvider).savedObjectsDir;

    final jsonFile = useState<FilePickerResult?>(null);
    final pngFile = useState<FilePickerResult?>(null);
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
                    final folder = await FilePicker.platform.getDirectoryPath(
                      lockParentWindow: true,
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
                label: const Text('Select folder'),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  if (jsonFile.value == null || folderPath.value.isEmpty) {
                    return;
                  }

                  final filePath = jsonFile.value!.files.single.path!;
                  onConfirm.call(
                    filePath,
                    folderPath.value,
                    modType.value,
                    pngFile.value?.files.single.path,
                  );
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.upload_file),
                label: const Text('Import'),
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
              const Text(
                'Import JSON',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              Row(
                children: [
                  Text(
                    'JSON filepath: ${jsonFile.value != null ? jsonFile.value!.files.single.name : ''}',
                    style: const TextStyle(fontSize: 16),
                  ),
                  Spacer(),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () async {
                  try {
                    final result = await FilePicker.platform.pickFiles(
                      type: FileType.custom,
                      lockParentWindow: true,
                      allowedExtensions: ['json'],
                      allowMultiple: false,
                    );
                    if (result != null && result.files.isNotEmpty) {
                      jsonFile.value = result;
                    }
                  } catch (e) {
                    if (context.mounted) showSnackBar(context, e.toString());
                  }
                },
                icon: const Icon(Icons.file_open),
                label: const Text('Select JSON'),
              ),
              Row(
                children: [
                  Text(
                    'Image filepath: ${pngFile.value != null ? pngFile.value!.files.single.name : ''}',
                    style: const TextStyle(fontSize: 16),
                  ),
                  if (pngFile.value != null)
                    IconButton(
                      icon: const Icon(Icons.clear),
                      mouseCursor: SystemMouseCursors.click,
                      onPressed: () => pngFile.value = null,
                      tooltip: 'Clear selection',
                    ),
                  Spacer(),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () async {
                  try {
                    final result = await FilePicker.platform.pickFiles(
                      type: FileType.custom,
                      lockParentWindow: true,
                      allowedExtensions: ['png'],
                      allowMultiple: false,
                    );
                    if (result != null && result.files.isNotEmpty) {
                      pngFile.value = result;
                    }
                  } catch (e) {
                    if (context.mounted) showSnackBar(context, e.toString());
                  }
                },
                icon: const Icon(Icons.image),
                label: const Text('Select Image (Optional)'),
              ),
              if (jsonFile.value != null && pngFile.value != null)
                Text(
                  'Will be saved as: ${path.basenameWithoutExtension(jsonFile.value!.files.single.name)}.png',
                  style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                ),
              // const Divider(),
              Row(
                spacing: 8,
                children: [
                  Text(
                    'Type:',
                    style: TextStyle(fontSize: 16),
                  ),
                  DropdownButton<ModTypeEnum>(
                    mouseCursor: SystemMouseCursors.click,
                    value: modType.value,
                    dropdownColor: Colors.white,
                    style: const TextStyle(color: Colors.white),
                    underline: Container(
                      height: 2,
                      color: Colors.white,
                    ),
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
                          style: const TextStyle(color: Colors.black),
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
                'Import to: ${folderPath.value}',
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
