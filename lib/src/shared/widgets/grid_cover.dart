import 'dart:io' show File;

import 'package:flutter/widgets.dart';
import 'package:tts_mod_vault/src/shared/widgets/cover_image.dart'
    show CoverImage;

class GridCover extends StatelessWidget {
  const GridCover(this.path, {super.key});

  final String path;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.devicePixelRatioOf(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        // Allow a 2:1 crop without losing detail. Round up in 64-pixel
        // increments so small window resizes reuse decoded thumbnails.
        final side = constraints.biggest.longestSide * scale;
        final limit = (side * 2 / 64).ceil().clamp(1, 64) * 64;
        return Image(
          image: ResizeImage(
            CoverImage(File(path)),
            width: limit,
            height: limit,
            policy: ResizeImagePolicy.fit,
          ),
          fit: BoxFit.cover,
        );
      },
    );
  }
}
