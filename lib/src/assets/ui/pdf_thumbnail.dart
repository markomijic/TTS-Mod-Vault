import 'dart:async' show Completer, Timer;
import 'dart:typed_data' show Uint8List;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart'
    show useEffect, useFuture, useMemoized, useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/assets/ui/asset_context_menu.dart'
    show showAssetContextMenu;
import 'package:tts_mod_vault/src/assets/asset.dart'
    show Asset;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/assets/previews/pdf_thumbnail_renderer.dart'
    show PdfThumbnailRenderer, pdfThumbnailRenderer;
import 'package:tts_mod_vault/src/shared/platform/files.dart' show openFile;
import 'package:tts_mod_vault/src/assets/asset_name.dart'
    show getFileNameFromURL;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

/// Renders the first page of a downloaded PDF as a thumbnail.
///
/// For PDFs that are not downloaded (no local [Asset.filePath]) a greyed
/// placeholder tile with the filename is shown instead.
class PdfThumbnail extends HookConsumerWidget {
  final Asset asset;

  final PdfThumbnailRenderer? renderer;

  const PdfThumbnail({super.key, required this.asset, this.renderer});

  static const double _thumbnailHeight = 192;

  /// Width for placeholder/idle tiles, sized to A4 portrait (210x297mm) so they
  /// match the aspect ratio of a typical rendered PDF page.
  static const double _thumbnailWidth = _thumbnailHeight * 210 / 297;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isHovered = useState(false);
    final fileName = getFileNameFromURL(asset.url);
    final hasFile = asset.fileExists &&
        asset.filePath != null &&
        asset.filePath!.isNotEmpty;

    // Delay kicking off the render so quickly scrolling past the PDF section
    // doesn't start work (or allocate buffers) for tiles the user never lingers
    // on. There is no cache, so each tile renders on demand when first shown.
    final targetHeight =
        (_thumbnailHeight * MediaQuery.devicePixelRatioOf(context)).ceil();
    final request = useMemoized(
      () => hasFile
          ? _ThumbnailRequest(
              asset.filePath!,
              renderer ?? pdfThumbnailRenderer,
              targetHeight,
            )
          : null,
      [asset.filePath, hasFile, renderer, targetHeight],
    );
    useEffect(() => request?.cancel, [request]);
    final snapshot = useFuture(request?.result.future, preserveState: false);

    // Wrap the rendered bytes in a provider so we can drop the decoded bitmap
    // from Flutter's image cache the moment this tile leaves the tree (e.g. its
    // section scrolls out), instead of waiting for the global LRU to evict it.
    final bytes = snapshot.data;
    final imageProvider = useMemoized(
      () => bytes == null ? null : MemoryImage(bytes),
      [bytes],
    );
    useEffect(() => () => imageProvider?.evict(), [imageProvider]);

    Widget content;
    if (!hasFile) {
      content = _PlaceholderTile(
        fileName: fileName,
        icon: Icons.picture_as_pdf,
        label: appText.notDownloadedYet,
        iconColor: Colors.red,
      );
    } else if (imageProvider != null) {
      content = Image(
        image: imageProvider,
        height: _thumbnailHeight,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => _PlaceholderTile(
          fileName: fileName,
          icon: Icons.broken_image,
          label: appText.failedToLoadPdf,
          iconColor: Colors.orange,
        ),
      );
    } else if (snapshot.hasError ||
        snapshot.connectionState == ConnectionState.done) {
      content = _PlaceholderTile(
        fileName: fileName,
        icon: Icons.broken_image,
        label: appText.failedToLoadPdf,
        iconColor: Colors.orange,
      );
    } else {
      // Plain fixed-size tile while idle/loading, so the Wrap layout doesn't
      // shift when the thumbnail finishes rendering.
      content = Container(
        height: _thumbnailHeight,
        width: _thumbnailWidth,
        color: Colors.black,
      );
    }

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => isHovered.value = true,
      onExit: (_) => isHovered.value = false,
      child: GestureDetector(
        onTapUp: (details) => showAssetContextMenu(
            context, ref, details.globalPosition, asset, AssetTypeEnum.pdf),
        onSecondaryTapUp: (details) => showAssetContextMenu(
            context, ref, details.globalPosition, asset, AssetTypeEnum.pdf),
        onDoubleTap: () {
          if (hasFile) openFile(asset.filePath!);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          decoration: BoxDecoration(
            border: Border.all(
              width: 4,
              color: isHovered.value ? Colors.white : Colors.transparent,
            ),
          ),
          child: content,
        ),
      ),
    );
  }
}

class _PlaceholderTile extends StatelessWidget {
  final String fileName;
  final IconData icon;
  final String label;
  final Color iconColor;

  const _PlaceholderTile({
    required this.fileName,
    required this.icon,
    required this.label,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: PdfThumbnail._thumbnailHeight,
      width: PdfThumbnail._thumbnailWidth,
      color: Colors.black,
      padding: const EdgeInsets.all(4),
      alignment: Alignment.center,
      child: Text(
        fileName,
        textAlign: TextAlign.center,
        maxLines: 10,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: Colors.red, fontSize: 14),
      ),
    );
  }
}

class _ThumbnailRequest {
  _ThumbnailRequest(String path, PdfThumbnailRenderer renderer, int targetHeight) {
    _timer = Timer(const Duration(milliseconds: 300), () {
      result.complete(
        renderer.render(
          path,
          targetHeight: targetHeight,
          isCancelled: () => _cancelled,
        ),
      );
    });
  }

  final result = Completer<Uint8List?>();
  late final Timer _timer;
  bool _cancelled = false;

  void cancel() {
    _cancelled = true;
    _timer.cancel();
    if (!result.isCompleted) result.complete(null);
  }
}
