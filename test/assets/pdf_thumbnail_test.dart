import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:pdfrx_engine/pdfrx_engine.dart' show pdfrxInitialize;
import 'package:tts_mod_vault/src/assets/previews/pdf_thumbnail_renderer.dart';

// One blank 144 x 72 point page. The xref offsets require LF line endings.
const _page =
    '%PDF-1.4\n'
    '1 0 obj\n'
    '<< /Type /Catalog /Pages 2 0 R >>\n'
    'endobj\n'
    '2 0 obj\n'
    '<< /Type /Pages /Kids [3 0 R] /Count 1 >>\n'
    'endobj\n'
    '3 0 obj\n'
    '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 144 72] /Resources << >> >>\n'
    'endobj\n'
    'xref\n'
    '0 4\n'
    '0000000000 65535 f \n'
    '0000000009 00000 n \n'
    '0000000058 00000 n \n'
    '0000000115 00000 n \n'
    'trailer\n'
    '<< /Size 4 /Root 1 0 R >>\n'
    'startxref\n'
    '202\n'
    '%%EOF\n';

void main() {
  test('PDFium renders a thumbnail after a corrupt file', () async {
    await pdfrxInitialize();
    final dir = await Directory.systemTemp.createTemp('vault-pdf-');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/thumbnail.pdf');
    await file.writeAsString('invalid PDF');
    expect(await renderPdfFirstPage(file.path), isNull);

    await file.writeAsString(_page);
    final bytes = await renderPdfFirstPage(file.path);
    expect(bytes, isNotNull);
    final image = img.decodePng(bytes!)!;
    expect((image.width, image.height), (72, 36));
  });
}
