import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:tts_mod_vault/src/shared/platform/desktop_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart'
    show useState, useTextEditingController;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;
import 'package:tts_mod_vault/src/downloads/ui/download_results_dialog.dart'
    show showDownloadResultsDialog;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class DownloadModsDialog extends HookConsumerWidget {
  const DownloadModsDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final download = ref.watch(downloadProvider);
    final progress = download.progress;
    final isDownloading = download.isDownloadingMods;
    final textController = useTextEditingController();
    final targetDirectory =
        useState(p.normalize(ref.read(directoriesProvider).workshopDir));

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: PopScope(
        // Its progress and Cancel are only here.
        canPop: !isDownloading,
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
                  appText.downloadWorkshopMods,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                TextField(
                  controller: textController,
                  cursorColor: VaultColors.onControl,
                  keyboardType: TextInputType.number,
                  style:
                      TextStyle(color: VaultColors.onControl, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                    fillColor: VaultColors.field,
                    border: OutlineInputBorder(),
                    hintText: appText.enterModIds,
                    hintStyle: TextStyle(color: VaultColors.onControl),
                  ),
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
                      onPressed: isDownloading
                          ? null
                          : () async {
                              String? dir;
                              final initialDirectory = p.normalize(
                                  ref.read(directoriesProvider).workshopDir);

                              try {
                                dir = await pickFolder(
                                  initialDirectory: initialDirectory,
                                );
                              } catch (e) {
                                debugPrint("File picker error $e");
                                if (context.mounted) {
                                  showSnackBar(
                                      context, appText.failedToOpenFilePicker);
                                  Navigator.pop(context);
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
                      onPressed: download.cancelledDownloads
                          ? null
                          : isDownloading
                              ? ref
                                  .read(downloadProvider.notifier)
                                  .cancelAllDownloads
                              : () => Navigator.of(context).pop(),
                      child: Text(appText.cancel),
                    ),
                    ElevatedButton.icon(
                      onPressed: isDownloading
                          ? null
                          : () async {
                              final input = textController.text;
                              if (input.isEmpty) {
                                return;
                              }

                              // Parse mod IDs from input (comma separated)
                              final modIds = input
                                  .split(',')
                                  .map((id) => id.trim())
                                  .where((id) => id.isNotEmpty)
                                  .toList();

                              if (modIds.isEmpty) return;

                              final resultMessage = await ref
                                  .read(downloadProvider.notifier)
                                  .downloadModsByIds(
                                    modIds: modIds,
                                    targetDirectory: targetDirectory.value,
                                  );

                              if (context.mounted) {
                                Navigator.of(context).pop();
                                if (resultMessage.isNotEmpty) {
                                  showDownloadResultsDialog(
                                      context, resultMessage);
                                }
                              }
                            },
                      icon: Icon(Icons.download),
                      label: Text(appText.download),
                    ),
                  ],
                ),
                if (isDownloading)
                  Column(
                    spacing: 4,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          LinearProgressIndicator(
                            value: progress,
                            minHeight: 24,
                            backgroundColor: Colors.grey.shade300,
                            color: Colors.green,
                            borderRadius: BorderRadius.all(Radius.circular(32)),
                          ),
                          Center(
                            child: Text(
                              '${(progress * 100).toStringAsFixed(0)}%',
                              style: TextStyle(
                                fontSize: 16,
                                color: VaultColors.onControl,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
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
}
