import 'dart:io';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tts_mod_vault/src/library/view_size.dart'
    show ViewSize, viewSizesProvider;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart';
import 'package:tts_mod_vault/src/backups/ui/list/backups_list_item.dart';

Future<void> writeCover(File file, int width, int height) async {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawColor(Colors.blue, BlendMode.src);
  final picture = recorder.endRecording();
  final image = await picture.toImage(width, height);
  picture.dispose();
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  await file.writeAsBytes(bytes!.buffer.asUint8List());
}

Future<Size> decodedSize(WidgetTester tester) async {
  for (var attempt = 0; attempt < 200; attempt++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump();
    final image = tester.widget<RawImage>(find.byType(RawImage)).image;
    if (image != null) {
      return Size(image.width.toDouble(), image.height.toDouble());
    }
  }
  fail('Backup image did not decode');
}

void main() {
  testWidgets('backup covers decode at display density without stretching', (
    tester,
  ) async {
    final dir = Directory.systemTemp.createTempSync('backup-cover-');
    addTearDown(() => dir.deleteSync(recursive: true));

    Future<ImageProvider?> row(String name, double density) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            viewSizesProvider.overrideWithBuild(
              (ref, _) => (grid: ViewSize.large, list: ViewSize.large),
            ),
          ],
          child: MaterialApp(
            home: Scaffold(
              body: MediaQuery(
                data: MediaQueryData(devicePixelRatio: density),
                child: BackupsListItem(
                  backup: ExistingBackup(
                    filename: 'backup.zip',
                    filepath: 'backup.zip',
                    parentFolderName: 'mods',
                    lastModifiedTimestamp: 1700000000000,
                    totalAssetCount: 1,
                    fileSize: 1,
                    matchingModFilepath: '${dir.path}/$name.json',
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      final finder = find.byType(Image);
      if (finder.evaluate().isEmpty) return null;
      final image = tester.widget<Image>(finder);
      expect(image.fit, BoxFit.cover);
      expect(tester.getSize(finder), const Size.square(64));
      return image.image;
    }

    expect(await row('missing', 1), isNull);
    expect(find.byIcon(Icons.folder_zip_outlined), findsOneWidget);
    for (final (name, width, height, density, expected) in [
      ('square', 2048, 2048, 2.0, const Size.square(128)),
      ('wide', 900, 300, 1.25, const Size(240, 80)),
      ('tall', 300, 900, 1.0, const Size(64, 192)),
      ('small', 48, 24, 2.0, const Size(48, 24)),
    ]) {
      final file = File('${dir.path}/$name.png');
      await tester.runAsync(() => writeCover(file, width, height));
      final provider = (await row(name, density))!;
      final actual = await decodedSize(tester);
      expect(actual, expected);
      expect(await row(name, density), provider);
      if (name == 'square') {
        final standard = (await row(name, 1))!;
        expect(standard, isNot(provider));
        expect(await decodedSize(tester), const Size.square(64));
      }
    }
  });
}
