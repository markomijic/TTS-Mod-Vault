import 'package:flutter_test/flutter_test.dart';
import 'package:tts_mod_vault/src/assets/asset_extension.dart';
import 'package:tts_mod_vault/src/assets/asset_type.dart';

void main() {
  String extension(AssetTypeEnum type, String start) =>
      getExtensionByType(type, 'file_temp', start.codeUnits);

  test('sound keeps its own extension', () {
    const audio = AssetTypeEnum.audio;
    expect(extension(audio, 'RIFF\x10\x00\x00\x00WAVEfmt '), '.wav');
    expect(extension(audio, 'OggS\x00\x02${'\x00' * 22}\x01vorbis'), '.ogg');
    expect(extension(audio, 'OggS\x00\x02${'\x00' * 22}\x80theora'), '.ogv');
    expect(extension(audio, 'ID3\x03'), '.mp3');
    expect(extension(audio, '\xff\xfb\x90'), '.mp3');
    expect(extension(audio, 'something else'), '.mp3');
  });

  test('videos among the images keep their own extension', () {
    const image = AssetTypeEnum.image;
    for (final brand in ['isom', 'iso5', 'mp42', 'avc1', 'MSNV']) {
      expect(extension(image, '\x00\x00\x00\x20ftyp$brand'), '.mp4');
    }
    expect(extension(image, '\x00\x00\x00\x20ftypM4V '), '.m4v');
    expect(extension(image, '\x00\x00\x00\x14ftypqt  '), '.mov');
    expect(extension(image, '\x1a\x45\xdf\xa3\x01'), '.webm');
  });

  test('other files are named as before', () {
    const image = AssetTypeEnum.image;
    expect(extension(image, '\x89PNG\r\n\x1a\n'), '.png');
    expect(extension(image, '\xff\xd8\xff'), '.jpg');
    expect(extension(image, 'GIF89a'), '.gif');
    expect(extension(image, 'RIFF\x10\x00\x00\x00WEBPVP8 '), '.webp');
    // The game can't show BMP under any name.
    expect(extension(image, 'BM\x36\x00'), '.png');
    expect(extension(image, '\x00\x00\x00\x20ftypheic'), '.png');
    expect(extension(image, ''), '.png');
    expect(extension(AssetTypeEnum.model, 'RIFF\x10\x00\x00\x00WAVE'), '.obj');
    expect(extension(AssetTypeEnum.pdf, '%PDF'), '.PDF');
    expect(extension(AssetTypeEnum.assetBundle, 'UnityFS'), '.unity3d');
  });
}
