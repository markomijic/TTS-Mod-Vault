import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/assets/asset.dart';
import 'package:tts_mod_vault/src/assets/asset_type.dart';
import 'package:tts_mod_vault/src/assets/ui/pdf_thumbnail.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:pdfrx_engine/pdfrx_engine.dart'
    show PdfDocument, PdfPage;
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

class _Document extends Fake implements PdfDocument {
  final disposed = Completer<void>();
  bool readPages = false;

  @override
  List<PdfPage> get pages {
    readPages = true;
    return [];
  }

  @override
  Future<void> dispose() => disposed.future;
}

class _RecordingRenderer extends Fake implements PdfThumbnailRenderer {
  final heights = <int>[];

  @override
  Future<Uint8List?> render(
    String path, {
    int targetHeight = 192,
    bool Function()? isCancelled,
  }) async {
    heights.add(targetHeight);
    return null;
  }
}

void main() {
  testWidgets('a density change requests a new physical thumbnail size', (
    tester,
  ) async {
    final renderer = _RecordingRenderer();
    final tile = PdfThumbnail(
      renderer: renderer,
      asset: Asset(
        url: 'https://example.test/a.pdf',
        fileExists: true,
        filePath: 'a.pdf',
        type: AssetTypeEnum.pdf,
      ),
    );
    for (final density in [1.0, 1.25, 2.0]) {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: MediaQuery(
              data: MediaQueryData(devicePixelRatio: density),
              child: tile,
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));
    }
    expect(renderer.heights, [192, 240, 384]);
  });

  test('PDFium bounds large pages on both axes with a common scale', () async {
    final dir = await Directory.systemTemp.createTemp('vault-pdf-size-');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/thumbnail.pdf');
    for (final (points, target, expected) in [
      ('4096 3072', 192, (256, 192)),
      ('3072 4096', 384, (288, 384)),
      ('3072 4096', 4096, (576, 768)),
      ('4096 2048', 4096, (1536, 768)),
      ('8192 512', 384, (1536, 96)),
      ('512 8192', 192, (12, 192)),
    ]) {
      final pdf = _page.replaceFirst('144 72', points);
      await file.writeAsString(
        pdf.replaceFirst('202\n', '${pdf.indexOf('xref')}\n'),
      );
      final bytes = await pdfThumbnailRenderer.render(
        file.path,
        targetHeight: target,
      );
      final image = img.decodePng(bytes!)!;
      expect((image.width, image.height), expected, reason: points);
    }
  });

  test(
    'abandoned burst skips opens and waits through failed disposal',
    () async {
      final active = _Document();
      final started = Completer<void>();
      final paths = <String>[];
      final renderer = PdfThumbnailRenderer((path) async {
        paths.add(path);
        if (path == 'active') {
          started.complete();
          return active;
        }
        throw FileSystemException();
      });
      var cancelled = false;
      final first = renderer.render('active', isCancelled: () => cancelled);
      await started.future;
      final queued = [
        for (var i = 0; i < 49; i++)
          renderer.render('old$i', isCancelled: () => cancelled),
        renderer.render('visible'),
      ];
      cancelled = true;
      await Future<void>.delayed(Duration.zero);
      expect(paths, ['active']);
      expect(active.readPages, isFalse);
      active.disposed.completeError(StateError('dispose failed'));
      expect(await first, isNull);
      expect(await Future.wait(queued), everyElement(isNull));
      expect(paths, ['active', 'visible']);
    },
  );

  testWidgets(
    'replacement restarts delay and disposed tiles skip queued opens',
    (tester) async {
      final paths = <String>[];
      final blocker = Completer<PdfDocument>();
      final renderer = PdfThumbnailRenderer((path) async {
        paths.add(path);
        if (path == 'active') return blocker.future;
        throw FileSystemException();
      });
      final first = renderer.render('active');
      Future<void> tile(String path) => tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: PdfThumbnail(
              renderer: renderer,
              asset: Asset(
                url: 'https://example.test/$path.pdf',
                fileExists: true,
                filePath: path,
                type: AssetTypeEnum.pdf,
              ),
            ),
          ),
        ),
      );
      await tile('old');
      await tester.pump(const Duration(milliseconds: 300));
      await tile('removed');
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpWidget(const SizedBox());
      await tile('current');
      await tester.pump(const Duration(milliseconds: 299));
      blocker.completeError(FileSystemException());
      await tester.pump();
      await first;
      expect(paths, ['active']);
      await tester.pump(const Duration(milliseconds: 1));
      expect(paths, ['active', 'current']);
      await tester.pump();
      expect(find.byType(Text), findsOneWidget);
      await tile('next');
      expect(find.byType(Text), findsNothing);
      await tester.pump(const Duration(milliseconds: 299));
      expect(paths, ['active', 'current']);
      await tester.pump(const Duration(milliseconds: 1));
      expect(paths.last, 'next');
    },
  );
  test('PDF support is set up once, with the first preview', () async {
    var setUps = 0;
    final paths = <String>[];
    final renderer = PdfThumbnailRenderer((path) async {
      paths.add(path);
      throw FileSystemException();
    }, setUp: () async {
      setUps++;
      await Future<void>.delayed(Duration.zero);
    });
    expect(setUps, 0);
    await Future.wait([for (var i = 0; i < 5; i++) renderer.render('$i')]);
    await renderer.render('later');
    expect(setUps, 1);
    expect(paths, ['0', '1', '2', '3', '4', 'later']);
  });

  test('without PDF support there are no previews, and no new tries', () async {
    var setUps = 0;
    final paths = <String>[];
    final renderer = PdfThumbnailRenderer((path) async {
      paths.add(path);
      return _Document();
    }, setUp: () async {
      setUps++;
      throw ArgumentError('No library');
    });
    final previews =
        await Future.wait([for (var i = 0; i < 5; i++) renderer.render('$i')]);
    expect([...previews, await renderer.render('later')], everyElement(isNull));
    expect(setUps, 1);
    expect(paths, isEmpty);
  });

  test('PDFium renders a thumbnail after a corrupt file', () async {
    final dir = await Directory.systemTemp.createTemp('vault-pdf-');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/thumbnail.pdf');
    await file.writeAsString('invalid PDF');
    expect(await pdfThumbnailRenderer.render(file.path), isNull);

    await file.writeAsString(_page);
    final bytes = await pdfThumbnailRenderer.render(file.path);
    expect(bytes, isNotNull);
    final image = img.decodePng(bytes!)!;
    expect((image.width, image.height), (72, 36));
  });

  testWidgets('the menu stays closed while the app is busy', (tester) async {
    for (final isBusy in [true, false]) {
      await tester.pumpWidget(
        ProviderScope(
          key: ValueKey(isBusy),
          overrides: [actionInProgressProvider.overrideWithValue(isBusy)],
          child: MaterialApp(
            // The test font is wider than a real one.
            builder: (context, child) => MediaQuery.withClampedTextScaling(
              maxScaleFactor: 0.5,
              child: child!,
            ),
            home: Center(
              child: PdfThumbnail(
                asset: Asset(
                  url: 'https://example.test/a.pdf',
                  fileExists: false,
                  type: AssetTypeEnum.pdf,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.byType(PdfThumbnail));
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(
        find.byWidgetPredicate((widget) => widget is PopupMenuEntry),
        isBusy ? findsNothing : findsWidgets,
      );
    }
  });
}
