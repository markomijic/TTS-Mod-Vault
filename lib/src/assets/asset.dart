import 'package:tts_mod_vault/src/assets/asset_type.dart';

class Asset {
  final String url;
  final bool fileExists;
  final AssetTypeEnum type;
  final String? filePath;

  Asset({
    required this.url,
    required this.fileExists,
    required this.type,
    this.filePath,
  });
}
