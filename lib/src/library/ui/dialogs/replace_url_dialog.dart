import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart'
    show useState, useTextEditingController;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/assets/asset.dart'
    show Asset;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart'
    show isUsableUrl;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider, selectedModTypeProvider;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

void showReplaceUrlDialog(
  BuildContext context,
  WidgetRef ref,
  Asset asset,
  AssetTypeEnum assetType,
  Mod mod,
) {
  if (context.mounted) {
    showDialog(
      context: context,
      builder: (context) {
        return ReplaceUrlDialog(
          asset: asset,
          assetType: assetType,
          mod: mod,
        );
      },
    );
  }
}

class ReplaceUrlDialog extends HookConsumerWidget {
  final Asset asset;
  final AssetTypeEnum assetType;
  final Mod mod;

  const ReplaceUrlDialog({
    super.key,
    required this.asset,
    required this.assetType,
    required this.mod,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textFieldController = useTextEditingController();
    final renameFileBox = useState(asset.fileExists);
    final replacingUrl = useState(false);
    final isUsable = useState(true);

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: Stack(
        children: [
          AlertDialog(
            title: Text(appText.replaceUrl),
            content: SizedBox(
              width: 950,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    appText.currentUrl,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: VaultColors.fieldLine),
                      borderRadius: BorderRadius.circular(VaultShapes.radius),
                      color: VaultColors.field,
                    ),
                    child: SelectableText(
                      asset.url,
                      style: TextStyle(
                        fontSize: 16,
                        color: VaultColors.onControl,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    appText.newUrl,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8),
                  TextField(
                    autofocus: true,
                    controller: textFieldController,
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
                  if (asset.fileExists) ...[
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
                          appText.renameExistingFile,
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            actionsAlignment: MainAxisAlignment.start,
            actions: [
              Icon(Icons.warning_amber_rounded, size: 32),
              Text(
                appText.editsJsonFile(ref.read(selectedModTypeProvider).label),
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(width: 406),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text(appText.cancel),
              ),
              ElevatedButton.icon(
                style: primaryButtonStyle,
                onPressed: () async {
                  final newUrl = textFieldController.text.trim();
                  if (newUrl.isEmpty) return;
                  isUsable.value = isUsableUrl(newUrl);
                  if (!isUsable.value) return;

                  try {
                    replacingUrl.value = true;

                    await ref.read(modsProvider.notifier).updateModAsset(
                          selectedMod: mod,
                          oldAsset: asset,
                          assetType: assetType,
                          newAssetUrl: newUrl,
                          renameFile: renameFileBox.value,
                        );

                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  } catch (e) {
                    debugPrint('Replacing URL error: $e');
                  } finally {
                    replacingUrl.value = false;
                  }
                },
                icon: Icon(Icons.edit),
                label: Text(appText.apply),
              ),
            ],
          ),
          if (replacingUrl.value)
            Positioned.fill(
              child: Container(
                color: Colors.black54,
                child: Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
