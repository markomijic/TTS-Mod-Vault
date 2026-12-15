import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tts_mod_vault/src/assets/asset_type.dart';
import 'package:tts_mod_vault/src/downloads/download_providers.dart';
import 'package:tts_mod_vault/src/settings/settings_providers.dart';

import 'counters.dart';

void main() {
  test('intercepted 16 MiB image download', () async {
    final root = Directory.systemTemp.createTempSync('vault-transfer-');
    final images = Directory('${root.path}/Mods/Images')
      ..createSync(recursive: true);
    final container = ProviderContainer();
    addTearDown(() {
      container.dispose();
      root.deleteSync(recursive: true);
    });
    await container
        .read(directoriesProvider.notifier)
        .isModsDirectoryValid(root.path);
    final download = container.read(downloadProvider.notifier);
    final data = Uint8List(16 << 20)
      ..setAll(0, [255, 216, 255])
      ..last = 42;
    download.dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.resolve(
            Response(
              requestOptions: options,
              statusCode: 200,
              data: ResponseBody.fromBytes(data, 200),
            ),
          );
        },
      ),
    );
    for (int t = 0; t <= 10; t++) {
      final before = counters();
      final w = Stopwatch()..start();
      final result = await download.downloadFiles(
        modAssetListUrls: ['https://example.invalid/$t.png'],
        type: AssetTypeEnum.image,
      );
      w.stop();
      final after = counters();
      expect(result.filenames, hasLength(1));
      final file = images.listSync().single as File;
      expect(file.path, endsWith('.jpg'));
      expect(file.lengthSync(), data.length);
      file.deleteSync();
      // ignore: avoid_print
      print(
        'TRANSFER $t ${w.elapsedMicroseconds} ${[for (int i = 0; i < before.length; i++) after[i] - before[i]]}',
      );
    }
  });
}
