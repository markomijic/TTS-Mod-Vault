import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/shared/widgets/cover_image.dart'
    show coverChanged;
import 'package:tts_mod_vault/src/shared/widgets/grid_cover.dart';

void main() {
  testWidgets('cover decoding follows display density and reuses size buckets', (
    tester,
  ) async {
    Future<ResizeImage> cover(double size, double scale) async {
      await tester.pumpWidget(
        MediaQuery(
          data: MediaQueryData(devicePixelRatio: scale),
          child: Center(
            child: SizedBox.square(
              dimension: size,
              child: const GridCover('assets/icon/tts_mod_vault_icon.png'),
            ),
          ),
        ),
      );
      final image = tester.widget<Image>(find.byType(Image));
      expect(image.fit, BoxFit.cover);
      return image.image as ResizeImage;
    }

    final first = await cover(200, 1);
    expect(first.policy, ResizeImagePolicy.fit);
    expect(first.width, first.height);
    expect(first.width, greaterThanOrEqualTo(400));
    expect(await cover(201, 1), first);
    final dense = await cover(200, 2);
    expect(dense.width, greaterThanOrEqualTo(800));
    expect(dense.width, lessThan(864));
  });

  testWidgets('a cover that was replaced is shown after the next build', (
    tester,
  ) async {
    final root = await tester.runAsync(
      () => Directory.systemTemp.createTemp('vault-cover-'),
    );
    addTearDown(() => root!.delete(recursive: true));
    final file = File(p.join(root!.path, '3.png'));

    Future<int> red(int channel) async {
      final image = img.Image(width: 8, height: 8)
        ..clear(img.ColorRgb8(channel, 0, 0));
      return (await tester.runAsync(() async {
        await file.writeAsBytes(img.encodePng(image));
        coverChanged(file.path);
        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(),
            child: Center(
              child: SizedBox.square(
                dimension: 8,
                child: GridCover(file.path, key: const ValueKey('cover')),
              ),
            ),
          ),
        );
        for (var i = 0; i < 50; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 10));
          await tester.pump();
        }
        final shown = tester.widget<RawImage>(find.byType(RawImage)).image!;
        final bytes = await shown.toByteData();
        return bytes!.getUint8(0);
      }))!;
    }

    expect(await red(200), 200);
    expect(await red(100), 100);
  });
}
