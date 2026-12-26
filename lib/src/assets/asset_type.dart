enum AssetTypeEnum {
  assetBundle('AssetBundles', [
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

  final String label;
  final List<String> subtypes;

  /// For one file, at the start of a sentence.
  String get fileLabel => switch (this) {
        assetBundle => 'Asset bundle',
        audio => 'Audio file',
        image => 'Image',
        model => 'Model',
        pdf => 'PDF',
      };

  const AssetTypeEnum(this.label, this.subtypes);
}
