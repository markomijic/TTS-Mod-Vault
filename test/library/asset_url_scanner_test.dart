import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:tts_mod_vault/src/library/loading/asset_url_scanner.dart';
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart';

void main() {
  void compare(String text) {
    final bytes = utf8.encode(text);
    final complete =
        text.trimLeft().startsWith('{') && text.trimRight().endsWith('}');
    if (!complete) {
      expect(() => extractUrlsFromJsonBytes(bytes), throwsFormatException,
          reason: jsonEncode(text));
      return;
    }
    // As lists, because the order of assets counts too.
    expect(
      extractUrlsFromJsonBytes(bytes).entries.map((e) => '$e').toList(),
      extractUrlsFromJsonString(text).entries.map((e) => '$e').toList(),
      reason: jsonEncode(text),
    );
  }

  test('finds the same URLs as the pattern', () {
    final random = Random(7);
    const parts = [
      '"', r'\"', r'\\\"', r'\', ':', ' ', '\n', '\t', '\u00a0', '\ufeff', ',',
      '{', '}', 'URL', 'FaceURL', 'MeshURL', 'ImageURL', 'Item1', 'PDFUrl',
      'CurrentAudioURL', 'Nickname', 'faceurl', '"URL":"', r'\"FaceURL\": \"',
      '"MeshURL" : "', '"Item1":"', 'https://a.org/1', 'http://', 'https://',
      'http://cloud-3.steamusercontent.com/ugc/1/', 'www.b.org/x', 'file:///c',
      r'https:\/\/a.org\/3', r'\u0026', r'\/', r'\u12', //
      '{en}https://a.org/2{fr}https://b.org/3', r'\r\n', 'é', '🎲', 'x', //
    ];
    for (var i = 0; i < 60000; i++) {
      final body = [
        for (var n = random.nextInt(14); n >= 0; n--)
          parts[random.nextInt(parts.length)],
      ].join();
      compare(random.nextInt(20) == 0 ? body : '{$body}');
    }
  });

  test('ordinary definitions take the fast path', () {
    final bytes = utf8.encode(jsonEncode({
      'SaveName': 'Žeton 🎲',
      'FaceURL': 'https://example.org/a.png',
      'LuaScript': jsonEncode({'MeshURL': 'https://example.org/b'}),
    }));
    expect(scanAssetUrls(bytes), {
      'https://example.org/a.png': 'FaceURL',
      'https://example.org/b': 'MeshURL',
    });
    expect(scanAssetUrls(utf8.encode('{"FaceURL":"https://example.org/é"}')),
        isNull);
  });

  test('escapes that JSON allows are decoded', () {
    final urls = extractUrlsFromJsonBytes(utf8.encode(
        r'{"FaceURL":"https:\/\/a.org\/1?a=1\u0026b=2","URL":"https://b.org/2"}'));
    expect(urls, {
      'https://a.org/1?a=1&b=2': 'FaceURL',
      'https://b.org/2': 'URL',
    });
  });

  test('rejects incomplete definitions and text that is not UTF-8', () {
    for (final text in ['', ' ', '{', '{"FaceURL":"https://a.org/1"', '[]']) {
      compare(text);
    }
    for (final around in ['', ' ' * 40]) {
      final invalid = Uint8List.fromList([
        ...utf8.encode('{"Name":"$around'),
        0xff,
        ...utf8.encode('$around"}'),
      ]);
      expect(() => extractUrlsFromJsonBytes(invalid), throwsFormatException);
    }
  });
}
