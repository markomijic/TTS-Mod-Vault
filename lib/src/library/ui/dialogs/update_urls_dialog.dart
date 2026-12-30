import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart'
    show useState, useTextEditingController;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart'
    show isUsableUrl;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show selectedModTypeProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show settingsProvider;
import 'package:tts_mod_vault/src/library/editing/url_help.dart'
    show updateUrlsHelp, updateUrlsInstruction;
import 'package:tts_mod_vault/src/shared/platform/clipboard.dart'
    show copyToClipboard;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

void showUpdateUrlsDialog(
  BuildContext context,
  WidgetRef ref, {
  required Function(
    String oldUrlPrefix,
    String newUrlPrefix,
    bool renameFile,
  ) onConfirm,
}) {
  if (context.mounted) {
    showDialog(
      context: context,
      builder: (context) {
        return UpdateUrlsDialog(onConfirm: onConfirm);
      },
    );
  }
}

class UpdateUrlsDialog extends HookConsumerWidget {
  final Function(
    String oldUrlPrefix,
    String newUrlPrefix,
    bool renameFile,
  ) onConfirm;

  const UpdateUrlsDialog({
    super.key,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final presets = ref.watch(settingsProvider).urlReplacementPresets;

    final oldPrefixTextFieldController = useTextEditingController();
    final newPrefixTextFieldController = useTextEditingController();

    final showExample = useState(false);
    final renameFileBox = useState(true);
    final isUsable = useState(true);

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: Stack(
        children: [
          AlertDialog(
            contentPadding: EdgeInsets.symmetric(horizontal: 24),
            title: Row(
              children: [
                Text(appText.updateUrls),
                Spacer(),
                CustomTooltip(
                  message: showExample.value
                      ? appText.hideExample
                      : appText.showExample,
                  child: IconButton(
                    icon: Icon(
                      showExample.value ? Icons.help : Icons.help_outline,
                    ),
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      showExample.value = !showExample.value;
                    },
                  ),
                ),
                CustomTooltip(
                  message: appText.copyPipeSymbolToClipboard,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () => copyToClipboard(
                      context,
                      '|',
                      showSnackBarAfterCopying: false,
                    ),
                    icon: Icon(Icons.copy),
                  ),
                ),
                CustomTooltip(
                  message: updateUrlsHelp,
                  child: Icon(
                    Icons.info_outline,
                    size: 30,
                  ),
                ),
              ],
            ),
            content: SizedBox(
              width: 950,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showExample.value)
                    Container(
                      decoration: BoxDecoration(
                        color: VaultColors.field,
                        borderRadius: BorderRadius.circular(VaultShapes.radius),
                      ),
                      padding: const EdgeInsets.all(8),
                      child: SelectableText(
                        updateUrlsInstruction,
                        style: const TextStyle(
                          fontSize: 16,
                          color: VaultColors.onControl,
                        ),
                      ),
                    ),
                  if (presets.isNotEmpty) ...[
                    SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: presets.map((preset) {
                        return OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: VaultColors.fieldLine),
                          ),
                          onPressed: () {
                            oldPrefixTextFieldController.text = preset.oldUrl;
                            newPrefixTextFieldController.text = preset.newUrl;
                          },
                          child: Text(preset.label),
                        );
                      }).toList(),
                    ),
                    SizedBox(height: 16),
                  ],
                  Text(
                    appText.oldPrefix,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 8),
                  TextField(
                    autofocus: true,
                    controller: oldPrefixTextFieldController,
                    cursorColor: VaultColors.onControl,
                    style: TextStyle(fontSize: 16, color: VaultColors.onControl),
                    scrollPadding: EdgeInsets.all(0),
                    decoration: InputDecoration(
                      fillColor: VaultColors.field,
                      border: OutlineInputBorder(),
                      hintText: appText.enterNewUrl,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    appText.newPrefix,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8),
                  TextField(
                    autofocus: true,
                    controller: newPrefixTextFieldController,
                    cursorColor: VaultColors.onControl,
                    style: TextStyle(fontSize: 16, color: VaultColors.onControl),
                    scrollPadding: EdgeInsets.all(0),
                    decoration: InputDecoration(
                      fillColor: VaultColors.field,
                      border: OutlineInputBorder(),
                      hintText: appText.enterNewUrl,
                      errorText:
                          isUsable.value ? null : appText.urlNotUsableHint,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Checkbox(
                        value: renameFileBox.value,
                        checkColor: VaultColors.onAccent,
                        activeColor: VaultColors.accent,
                        visualDensity: VisualDensity.compact,
                        onChanged: (value) {
                          renameFileBox.value = value ?? false;
                        },
                      ),
                      Text(
                        appText.renameExistingAssetFiles,
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                ],
              ),
            ),
            actionsAlignment: MainAxisAlignment.start,
            actions: [
              Icon(Icons.warning_amber_rounded, size: 32),
              Text(
                appText.editsJsonFiles(ref.read(selectedModTypeProvider).label),
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(width: 406),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text(appText.cancel),
              ),
              ElevatedButton.icon(
                style: primaryButtonStyle,
                onPressed: () {
                  final oldUrlPrefix = oldPrefixTextFieldController.text.trim();
                  final newUrlPrefix = newPrefixTextFieldController.text.trim();

                  if (newUrlPrefix.isEmpty || oldUrlPrefix.isEmpty) return;
                  isUsable.value = isUsableUrl(newUrlPrefix);
                  if (!isUsable.value) return;

                  onConfirm(oldUrlPrefix, newUrlPrefix, renameFileBox.value);
                  Navigator.pop(context);
                },
                icon: Icon(Icons.edit),
                label: Text(appText.apply),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
