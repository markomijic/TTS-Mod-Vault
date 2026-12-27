import 'package:mime/mime.dart' show lookupMimeType;
import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;

/// Sound and video that `lookupMimeType` doesn't know, or not by this start.
/// Tabletop Simulator uses these endings for them in its own cache.
String? _mediaExtension(AssetTypeEnum type, List<int> bytes) {
  final start = String.fromCharCodes(bytes);
  if (type == AssetTypeEnum.audio) {
    if (start.startsWith('RIFF') && start.startsWith('WAVE', 8)) return '.wav';
    if (start.startsWith('OggS')) {
      return start.contains('theora') ? '.ogv' : '.ogg';
    }
    return null;
  }
  // An image can also be a video.
  if (start.startsWith('\x1a\x45\xdf\xa3')) return '.webm';
  if (start.length < 12 || !start.startsWith('ftyp', 4)) return null;
  final brand = start.substring(8, 12);
  if (brand == 'qt  ') return '.mov';
  if (brand.startsWith('M4V')) return '.m4v';
  const videos = ['iso', 'mp4', 'avc', 'dash', 'MSNV', '3gp'];
  return videos.any(brand.startsWith) ? '.mp4' : null;
}

String getExtensionByType(
  AssetTypeEnum type, [
  String filePath = '',
  List<int>? bytes,
]) {
  if (bytes != null &&
      (type == AssetTypeEnum.audio || type == AssetTypeEnum.image)) {
    final media = _mediaExtension(type, bytes);
    if (media != null) return media;
  }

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
