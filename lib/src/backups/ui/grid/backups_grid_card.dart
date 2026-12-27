import 'dart:io' show File;
import 'dart:ui' show ImageFilter;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/shared/widgets/grid_cover.dart'
    show GridCover;
import 'package:flutter_hooks/flutter_hooks.dart' show useMemoized, useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, ProviderListenableSelect, WidgetRef;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show selectedBackupPathsProvider;
import 'package:tts_mod_vault/src/backups/ui/select_backup.dart'
    show onBackupPointerDown;
import 'package:tts_mod_vault/src/shared/formatting.dart' show formatTimestamp;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class BackupsGridCard extends HookConsumerWidget {
  final ExistingBackup backup;

  const BackupsGridCard({super.key, required this.backup});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isHovered = useState(false);
    final isSelected = ref.watch(
      selectedBackupPathsProvider.select(
        (paths) => paths.contains(backup.filepath),
      ),
    );

    final matchingModImagePath = useMemoized(() {
      if (backup.matchingModFilepath == null) return null;

      // Replace .json extension with .png
      final jsonPath = backup.matchingModFilepath!;
      if (!jsonPath.toLowerCase().endsWith('.json')) return null;

      return '${jsonPath.substring(0, jsonPath.length - 5)}.png';
    }, [backup.matchingModFilepath]);

    final imageExists = useMemoized(() {
      return matchingModImagePath != null
          ? File(matchingModImagePath).existsSync()
          : false;
    }, [matchingModImagePath]);

    final isImported = backup.isImported;

    final backupFilename = useMemoized(() {
      return p.basenameWithoutExtension(backup.filename);
    }, [backup]);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => isHovered.value = true,
      onExit: (_) => isHovered.value = false,
      child: Listener(
        onPointerDown: (event) =>
            onBackupPointerDown(context, ref, event, backup),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(
              width: 4,
              color: isSelected
                  ? Colors.white
                  : isHovered.value
                  ? Colors.white70
                  : Colors.transparent,
            ),
          ),
          child: ClipRect(
            child: Stack(
              children: [
                // Background image or fallback
                if (imageExists)
                  Positioned.fill(
                    child: GridCover(matchingModImagePath!),
                  ),

                if (!imageExists)
                  Container(
                    color: Colors.grey[850],
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.folder_zip_outlined,
                      size: 60,
                    ),
                  ),

                // Top-right status icon (only overlay left)
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: CustomTooltip(
                      message: appText.backupSummary(
                        backup.fitsSeveral
                            ? appText.importedFitsSeveralEntries
                            : isImported
                            ? appText.imported
                            : appText.notImported,
                        backup.fileSizeMB,
                        backup.totalAssetCount,
                        formatTimestamp(
                              backup.lastModifiedTimestamp.toString(),
                            ) ??
                            '',
                      ),
                      waitDuration: const Duration(milliseconds: 300),
                      child: Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: Colors.black.withAlpha(180),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              spacing: 2,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  backup.totalAssetCount.toString(),
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                                Icon(
                                  Icons.extension,
                                  size: 20,
                                  color: isImported
                                      ? Colors.green
                                      : Colors.red,
                                ),
                              ],
                            ),
                            Text(
                              backup.fileSizeMB,
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: ClipRect(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.black.withAlpha(140),
                        ),
                        child: Text(
                          backupFilename,
                          maxLines: 5,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
