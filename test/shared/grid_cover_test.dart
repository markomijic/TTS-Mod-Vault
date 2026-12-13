import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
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
}
