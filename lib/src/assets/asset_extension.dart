import 'package:mime/mime.dart' show lookupMimeType;
import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;

String getExtensionByType(
  AssetTypeEnum type, [
  String filePath = '',
  List<int>? bytes,
]) {
  switch (type) {
    case AssetTypeEnum.assetBundle:
      return '.unity3d';

    case AssetTypeEnum.audio:
      {
        final mimeType = lookupMimeType(filePath, headerBytes: bytes);

        switch (mimeType) {
          case 'audio/ogg':
          case 'audio/vorbis':
            return '.ogg';

          case 'audio/wav':
          case 'audio/vnd.wave':
            return '.wav';

          case 'video/ogg':
          case 'video/ogv':
            return '.ogv';

          case 'audio/mpeg':
          default:
            return '.mp3';
        }
      }

    case AssetTypeEnum.image:
      {
        final mimeType = lookupMimeType(filePath, headerBytes: bytes);

        switch (mimeType) {
          // Unsupported by TTS 14.0
          case 'image/gif':
            return '.gif';

          case 'image/bmp':
          case 'image/x-windows-bmp':
            return '.bmp';

          case 'image/svg+xml':
            return '.svg';

          case 'image/tiff':
            return '.tiff';

          case 'image/x-icon':
            return '.ico';

          case 'image/avif':
            return '.avif';

          // Supported by TTS 14.0
          case 'image/jpeg':
            return '.jpg';

          case 'image/webp':
            return '.webp';

          case 'image/png':
          default:
            return '.png';
        }
      }

    case AssetTypeEnum.model:
      return '.obj';

    case AssetTypeEnum.pdf:
      return '.PDF';
  }
}
