import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tts_mod_vault/src/app/updates/release_check.dart';
import 'package:tts_mod_vault/src/shared/dio_provider.dart';

import '../support/fixture_adapter.dart';

void main() {
  test('disposing the provider container closes the shared Dio client', () {
    final scope = ProviderContainer();
    final client = scope.read(dioProvider);
    final adapter = FixtureAdapter(
      (_, _) => throw StateError('Unexpected request'),
    );
    client.httpClientAdapter = adapter;
    expect(client.options.connectTimeout, const Duration(seconds: 15));
    expect(adapter.closed, isFalse);
    scope.dispose();
    expect(adapter.closed, isTrue);
  });

  late Dio dio;

  setUp(() {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    dio = container.read(dioProvider);
  });

  for (final (installed, tag, newer) in [
    ('2.2.0-dev', 'v2.2.0', true),
    ('2.2.0-dev', 'v2.1.0', false),
    ('2.2.0-dev.2', 'v2.2.0-dev.10', true),
    ('2.2.0-dev.10', 'v2.2.0-dev.2', false),
    ('2.2.0-beta', 'v2.2.0-rc.1', true),
    ('2.2.0', 'v2.2.0-dev', false),
    ('2.2.0', '2.2.1', true),
    ('2.2.0', 'v2.2.0', false),
    ('2.2.0+1', 'v2.2.0+2', false),
    ('2.2.0-dev+1', 'v2.2.0+2', true),
    ('2.2.0', 'v3.0', false),
    ('2.2.0', 'v3.0.0+', false),
    ('2.2.0', 'v03.0.0', false),
    ('2.2.0', 'v3.0.0-01', false),
    ('2.2.0', 'v3.0.0-dev.01+001', false),
    ('2.2.0', 'v3.0.0-01dev+001', true),
    ('2.2.0', 'v3.0.0+001', true),
    ('02.2.0', 'v3.0.0', false),
    ('unknown', 'v3.0.0', false),
  ]) {
    test('installed $installed, release tag $tag', () async {
      dio.httpClientAdapter = FixtureAdapter(
        (_, _) => ResponseBody.fromString(jsonEncode({'tag_name': tag}), 200),
      );
      final result = await checkForUpdatesOnGitHub(
        dio: dio,
        installed: installed,
      );
      expect(result, newer ? tag : '');
      if (newer) {
        expect(
          getGitHubReleaseUrl(result),
          'https://github.com/markomijic/TTS-Mod-Vault/releases/tag/$tag',
        );
      }
    });
  }

  test('a page of the network instead of an answer is a failure', () async {
    for (final page in ['<html>Log in</html>', '[]', '']) {
      dio.httpClientAdapter =
          FixtureAdapter((_, _) => ResponseBody.fromString(page, 200));
      await expectLater(
        checkForUpdatesOnGitHub(dio: dio, installed: '2.2.0'),
        throwsFormatException,
      );
    }
  });

  test('failed GitHub requests are failures and not tried again', () async {
    for (final status in [403, 503, 0]) {
      final adapter = FixtureAdapter((options, _) {
        if (status == 0) {
          throw DioException.receiveTimeout(
            requestOptions: options,
            timeout: const Duration(seconds: 15),
          );
        }
        return ResponseBody.fromString('{"tag_name":"v9.0.0"}', status);
      });
      dio.httpClientAdapter = adapter;
      await expectLater(
        checkForUpdatesOnGitHub(dio: dio, installed: '2.2.0'),
        throwsA(isA<DioException>()),
      );
      final request = adapter.requests.single;
      expect(request.method, 'GET');
      expect(
        request.uri.toString(),
        'https://api.github.com/repos/markomijic/TTS-Mod-Vault/releases/latest',
      );
      expect(request.receiveTimeout, const Duration(seconds: 15));
    }
  });
}
