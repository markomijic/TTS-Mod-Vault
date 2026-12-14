import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tts_mod_vault/src/app/updates/release_check.dart';

void main() {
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
      final result = await http.runWithClient(
        () => checkForUpdatesOnGitHub(installed: installed),
        () => MockClient(
          (_) async => http.Response(jsonEncode({'tag_name': tag}), 200),
        ),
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
}
