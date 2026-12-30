import 'dart:ui' show ImageFilter;

import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, ProviderListenableSelect, WidgetRef;
import 'package:tts_mod_vault/src/library/view_size.dart'
    show ViewSize, viewSizesProvider;
import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';

BoxDecoration gridCardDecoration({
  required bool selected,
  required bool hovered,
}) => BoxDecoration(
  borderRadius: BorderRadius.circular(VaultShapes.cardRadius),
  border: Border.all(
    width: 4,
    color: selected
        ? VaultColors.selectedLine
        : hovered
        ? Colors.white70
        : Colors.transparent,
  ),
);

class GridCardTitle extends ConsumerWidget {
  final String title;
  final int? maxLines;

  const GridCardTitle(this.title, {super.key, this.maxLines});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = ref.watch(viewSizesProvider.select((sizes) => sizes.grid));
    final lines = switch (size) {
      ViewSize.small => 3,
      ViewSize.medium => 4,
      ViewSize.large => maxLines,
    };
    return Align(
      alignment: Alignment.bottomCenter,
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(4),
            color: Colors.black.withAlpha(140),
            child: Text(
              title,
              maxLines: lines,
              overflow: lines == null ? null : TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: size == ViewSize.small ? 12 : null,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
