import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_file_map.dart';
import 'package:tts_mod_vault/src/assets/asset_name.dart';
import 'package:tts_mod_vault/src/assets/asset_urls.dart';
import 'package:tts_mod_vault/src/assets/folder_listing.dart';

void main() {
  String? find(AssetFileMap files, String url) =>
      files.pathForUrl('x"$url"y', 2, 2 + url.length);

  // All in the folder of the first.
  AssetFileMap mapOf(List<String> paths) {
    final names = FolderNames(p.dirname(paths.first));
    for (final path in paths) {
      final name = utf8.encode(p.basename(path));
      names.add(name, 0, name.length);
    }
    return AssetFileMap.of(names);
  }

  test('finds the same files as a map of keys', () {
    final random = Random(1);
    const parts = [
      'http://cloud-3.steamusercontent.com/', oldCloudUrl, 'ugc', '1', '2',
      newSteamUserContentUrl, 'HTTPcloud3steamusercontentcom', 'A', 'a', '.',
      'httpssteamusercontentaakamaihdnet', '/', '-', 'é', 'É', '\u212a', 'k',
      '{', '🎲', '.png', ' ', '', //
    ];
    String text() =>
        // A name can't be empty.
        ['x', for (var i = random.nextInt(5); i >= 0; i--) parts[random.nextInt(parts.length)]].join();

    for (var round = 0; round < 200; round++) {
      final urls = [for (var i = 0; i < 60; i++) text()];
      final paths = [
        for (final url in urls.take(40))
          p.join('Im.ages',
              'x${random.nextBool() ? getFileNameFromURL(url.substring(1)) : url.substring(1).replaceAll('/', '')}${['', '.png', '.JPG'][random.nextInt(3)]}'),
      ];
      final expected = {
        for (final path in paths)
          assetStemKey(p.basenameWithoutExtension(path)): path,
      };
      var files = mapOf(paths);
      void check() {
        for (final url in urls) {
          expect(find(files, url), expected[assetUrlKey(url)], reason: url);
          expect(files.hasFileForUrl(url, 0, url.length),
              expected.containsKey(assetUrlKey(url)));
        }
        expect(Map.of(files), expected);
        expect(files.length, expected.length);
      }

      check();
      final added = {getFileNameFromURL(urls.last): 'new', urls.first: 'other'};
      files = files.withFiles(added);
      added.forEach((stem, path) => expected[assetStemKey(stem)] = path);
      check();
    }
  });

  test('a later file with the same name replaces the first', () {
    final a = p.join('Images', 'card.png'), b = p.join('Images', 'CARD.jpg');
    final files = mapOf([a, b]);
    expect(files['card'], b);
    expect(files, hasLength(1));
    expect(files.containsKey('other'), isFalse);
  });

  test('names longer than the buffer are found', () {
    final url = 'https://example.org/${'x' * 5000}';
    final path = p.join('Images', '${getFileNameFromURL(url)}.png');
    expect(find(mapOf([path]), url), path);
    expect(find(mapOf(['$path.png']), url), isNull);
  });

  test('cached URLs keep their keys, order and revision', () {
    final urls = {
      'https://example.org/é.png': 'FaceURL',
      'www.example.org': 'URL',
      'https://example.org/b': 'FaceURL',
      'https://example.org/c"5"': 'MeshURL',
      'https://example.org/d': 'URL',
      '': 'ImageURL',
    };
    final cached = CachedUrls.of('12:34:', urls);
    expect(cached.toMap().entries.map((e) => '$e'),
        urls.entries.map((e) => '$e'));
    expect(cached.revision, '12:34:');
    expect(cached.isFor('12:34:'), isTrue);
    expect(cached.isFor('12:34'), isFalse);
    expect(cached.isFor('12:34:5'), isFalse);
    expect(CachedUrls.of('1', {}).toMap(), isEmpty);
    expect(() => CachedUrls.of('1', {'a': 'U"RL'}), throwsArgumentError);
  });

  test('lists files and links to files, as Dart does', () async {
    final root = await Directory.systemTemp.createTemp('vault-files-');
    addTearDown(() => root.delete(recursive: true));
    String at(String name) => p.join(root.path, name);
    for (final name in ['httpsexampleorgA.png', '.hidden', 'žeton 🎲.JPG', 'x' * 200]) {
      await File(at(name)).create();
    }
    await Directory(at('folder.png')).create();
    await File(at('folder.png/inside.png')).create();
    if (!Platform.isWindows) {
      await Link(at('linked.png')).create(at('.hidden'));
      await Link(at('broken.png')).create(at('nothing'));
      await Link(at('elsewhere')).create(at('folder.png'));
    }
    final files = AssetFileMap.of(await listFileNames(root.path));
    final dart = AssetFileMap.of(await listFileNamesWithDart(root.path));
    expect(Map.of(files), Map.of(dart));
    expect(files, hasLength(Platform.isWindows ? 4 : 5));
    for (final path in files.values) {
      expect(File(path).existsSync(), isTrue, reason: path);
    }
    expect(files.pathForUrl('https://example.org/a', 0, 21),
        at('httpsexampleorgA.png'));
    expect(await listFileNames(at('nothing')), isA<FolderNames>());
    expect(AssetFileMap.of(await listFileNames(at('nothing'))), isEmpty);
  });
}
