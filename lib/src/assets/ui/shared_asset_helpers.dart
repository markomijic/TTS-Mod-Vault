import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/library/mod.dart' show ModTypeEnum;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

String get sharingUnknown => appText.sharingUnknown;

/// Returns "This asset is shared with X mods, Y saves."
String buildSharedAssetSummary(Map<ModTypeEnum, List<String>> sharingMods) {
  final summaryParts = <String>[];
  for (final type in ModTypeEnum.values) {
    final names = sharingMods[type];
    if (names == null || names.isEmpty) continue;
    summaryParts.add(type.countLabel(names.length));
  }
  return appText.assetSharedWith(summaryParts.join(", "));
}

/// Formats sharing info as "This asset is shared with X mods, Y saves.\n\nMods:\n..."
String buildSharedAssetText(Map<ModTypeEnum, List<String>> sharingMods) {
  final detailParts = <String>[];
  for (final type in ModTypeEnum.values) {
    final names = sharingMods[type];
    if (names == null || names.isEmpty) continue;
    detailParts.add('${type.titleLabel}:\n${names.join("\n")}');
  }
  return '${buildSharedAssetSummary(sharingMods)}\n\n${detailParts.join("\n\n")}';
}

/// Shows an AlertDialog listing all mods/saves that share the asset.
void showSharedAssetDialog(
  BuildContext context,
  Map<ModTypeEnum, List<String>> sharingMods,
) {
  showDialog<void>(
    context: context,
    builder: (context) => BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: AlertDialog(
        title: Text(appText.sharedAsset),
        content: SingleChildScrollView(
          child: SelectableText(
            buildSharedAssetText(sharingMods),
            selectionColor: VaultColors.row,
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(appText.close),
          ),
        ],
      ),
    ),
  );
}
