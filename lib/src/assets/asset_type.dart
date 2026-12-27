import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

enum AssetTypeEnum {
  assetBundle('Assetbundles', [
    'AssetbundleSecondaryURL',
    'AssetbundleURL',
  ]),

  audio('Audio', [
    'CurrentAudioURL',
    'Item1',
  ]),

  image('Images', [
    'BackURL',
    'DiffuseURL',
    'FaceURL',
    'ImageSecondaryURL',
    'ImageURL',
    'LutURL',
    'NormalURL',
    'SkyURL',
    'TableURL',
    'URL',
  ]),

  model('Models', [
    'ColliderURL',
    'MeshURL',
  ]),

  pdf('PDF', [
    'PDFUrl',
  ]);

  /// The name of its folder in Mods, and in backups. Linux needs the same case as
  /// the game uses.
  final String folderName;
  final List<String> subtypes;

  String get label => switch (this) {
        assetBundle => appText.assetbundles,
        audio => appText.audio,
        image => appText.images,
        model => appText.models,
        pdf => appText.pdf,
      };

  /// For one file, at the start of a sentence.
  String get fileLabel => switch (this) {
        assetBundle => appText.assetBundle,
        audio => appText.audioFile,
        image => appText.image,
        model => appText.model,
        pdf => appText.pdf,
      };

  const AssetTypeEnum(this.folderName, this.subtypes);
}
