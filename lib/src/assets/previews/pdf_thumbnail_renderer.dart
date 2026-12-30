import 'dart:math' show min;
import 'dart:typed_data' show Uint8List;

import 'package:image/image.dart' as img;
import 'package:pdfrx_engine/pdfrx_engine.dart';
import 'package:tts_mod_vault/src/assets/previews/bundled_pdfium.dart'
    show setUpPdfium;

// Support a 192 logical pixel tile at up to 4x and a 2:1 landscape page
// at that density. One BGRA raster is at most 4.5 MiB.
const _maxHeight = 768;
const _maxWidth = 2 * _maxHeight;
final pdfThumbnailRenderer =
    PdfThumbnailRenderer(PdfDocument.openFile, setUp: setUpPdfium);

/// Opens PDFs by path and serializes first-page renders through disposal.
/// PDFium rasterizes in its worker isolate. PNG encoding runs here.
class PdfThumbnailRenderer {
  PdfThumbnailRenderer(this._open, {this._setUp});

  final Future<PdfDocument> Function(String) _open;
  final Future<void> Function()? _setUp;

  /// Starts with the first preview and runs once. If it fails, there are no
  /// previews until the next start of the app.
  late final Future<void> _ready = Future.sync(() => _setUp?.call());
  Future<void> _tail = Future.value();

  /// Keep the slot through disposal. A failed operation must not block the next.
  Future<Uint8List?> render(
    String path, {
    int targetHeight = 192,
    bool Function()? isCancelled,
  }) {
    final result = _tail
        .then((_) => _render(path, targetHeight, isCancelled))
        .catchError((Object _) => null);
    _tail = result.then<void>((_) {});
    return result;
  }

  Future<Uint8List?> _render(
    String path,
    int targetHeight,
    bool Function()? isCancelled,
  ) async {
    if (isCancelled?.call() == true) return null;
    await _ready;
    if (isCancelled?.call() == true) return null;
    final doc = await _open(path);
    try {
      if (isCancelled?.call() == true || doc.pages.isEmpty) return null;

      final page = doc.pages.first;
      final width = page.width;
      final height = page.height;
      if (!width.isFinite || !height.isFinite || width <= 0 || height <= 0) {
        return null;
      }

      // Keep the previous 36 dpi ceiling for small pages. Scale both axes
      // together, then round explicitly because PDFium truncates fractions.
      final limit = targetHeight.clamp(1, _maxHeight);
      final scale = min(0.5, min(limit / height, _maxWidth / width));
      final image = await page.render(
        fullWidth: (width * scale).round().clamp(1, _maxWidth).toDouble(),
        fullHeight: (height * scale).round().clamp(1, limit).toDouble(),
        backgroundColor:
            0xFFFFFFFF, // opaque white; transparent PDFs not black.
      );
      if (image == null) return null;
      try {
        if (isCancelled?.call() == true) return null;
        return img.encodePng(image.createImageNF());
      } finally {
        image.dispose();
      }
    } finally {
      await doc.dispose();
    }
  }
}
