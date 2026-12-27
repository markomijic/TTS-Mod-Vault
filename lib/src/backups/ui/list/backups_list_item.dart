import 'dart:io' show File;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useMemoized, useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, ProviderListenableSelect, WidgetRef;
import 'package:path/path.dart' as p;

import 'package:tts_mod_vault/src/shared/widgets/cover_image.dart'
    show CoverImage;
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

const _thumbnailSide = 64.0;

class BackupsListItem extends HookConsumerWidget {
  final ExistingBackup backup;

  const BackupsListItem({super.key, required this.backup});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final matchingModImagePath = useMemoized(() {
      if (backup.matchingModFilepath == null) return null;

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

    final isHovered = useState(false);
    final isSelected = ref.watch(
      selectedBackupPathsProvider.select(
        (paths) => paths.contains(backup.filepath),
      ),
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => isHovered.value = true,
      onExit: (_) => isHovered.value = false,
      child: Listener(
        onPointerDown: (event) =>
            onBackupPointerDown(context, ref, event, backup),
        child: Card(
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          color: Colors.grey[850],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
            side: BorderSide(
              color: isSelected
                  ? Colors.white
                  : isHovered.value
                  ? Colors.white70
                  : Colors.transparent,
              width: 2,
            ),
          ),
          child: Row(
            children: [
              // Thumbnail
              if (imageExists)
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image(
                    image: _BackupCover(
                      File(matchingModImagePath!),
                      (_thumbnailSide * MediaQuery.devicePixelRatioOf(context))
                          .ceil(),
                    ),
                    width: _thumbnailSide,
                    height: _thumbnailSide,
                    fit: BoxFit.cover,
                  ),
                )
              else
                Container(
                  width: _thumbnailSide,
                  height: _thumbnailSide,
                  color: Colors.grey,
                  child: const Icon(Icons.folder_zip_outlined, size: 40),
                ),

              const SizedBox(width: 8),

              // Main info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      backupFilename,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    CustomTooltip(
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
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            backup.totalAssetCount.toString(),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: 2),
                          Icon(
                            Icons.extension,
                            size: 22,
                            color: isImported ? Colors.green : Colors.red,
                          ),
                          SizedBox(width: 8),
                          Text(
                            backup.fileSizeMB,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// BoxFit.cover needs the shorter edge at display resolution. Let the codec
// derive the other dimension so the crop retains the original proportions.
class _BackupCover extends CoverImage {
  _BackupCover(super.file, this.side);

  final int side;

  @override
  ImageStreamCompleter loadImage(FileImage key, ImageDecoderCallback decode) {
    return super.loadImage(key, (buffer, {getTargetSize}) {
      return decode(
        buffer,
        getTargetSize: (width, height) {
          if (width <= side || height <= side) {
            return const ui.TargetImageSize();
          }
          return width < height
              ? ui.TargetImageSize(width: side)
              : ui.TargetImageSize(height: side);
        },
      );
    });
  }

  @override
  bool operator ==(Object other) =>
      other is _BackupCover && super == other && side == other.side;

  @override
  int get hashCode => Object.hash(super.hashCode, side);
}
