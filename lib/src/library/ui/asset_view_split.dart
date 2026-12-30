import 'package:flutter_hooks/flutter_hooks.dart' show useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/library/asset_view_share.dart'
    show AssetViewShare, assetViewShareProvider;
import 'package:tts_mod_vault/src/shared/widgets/resize_handle.dart'
    show ResizeHandle;

/// Puts the asset view to the right of the cards, with a line to drag between
/// them.
class AssetViewSplit extends HookConsumerWidget {
  const AssetViewSplit({
    super.key,
    required this.cards,
    required this.assetView,
  });

  /// Enough for two columns in the grid.
  static const minCardsWidth = 520.0;

  /// Enough for the search field.
  static const minAssetViewWidth = 340.0;

  /// What the panel around the asset view takes of its width.
  static const inset = 22.0;

  final Widget cards;
  final Widget assetView;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final share = ref.watch(assetViewShareProvider);
    // Where the pointer wants it, which can be beyond the limits.
    final dragged = useState<double?>(null);

    return LayoutBuilder(
      builder: (context, constraints) {
        final room = constraints.maxWidth - ResizeHandle.thickness;
        final fitsBoth = room >= minCardsWidth + minAssetViewWidth + inset;
        double limit(double width) =>
            width.clamp(minAssetViewWidth + inset, room - minCardsWidth);
        final width = fitsBoth
            ? limit(dragged.value ?? room * share)
            : room * AssetViewShare.standard;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: cards),
            ResizeHandle(
              axis: Axis.horizontal,
              isEnabled: fitsBoth,
              onDrag: (change) {
                if (!fitsBoth) return;
                dragged.value = (dragged.value ?? width) - change;
              },
              onDone: () {
                final wanted = dragged.value;
                dragged.value = null;
                // The window can get too small during a drag.
                if (wanted == null || !fitsBoth) return;
                ref
                    .read(assetViewShareProvider.notifier)
                    .set(limit(wanted) / room);
              },
            ),
            SizedBox(
              width: width,
              child: Container(
                margin: const EdgeInsets.fromLTRB(0, 8, 8, 8),
                padding: const EdgeInsets.fromLTRB(12, 8, 2, 4),
                decoration: BoxDecoration(
                  color: VaultColors.panel,
                  borderRadius: BorderRadius.circular(VaultShapes.panelRadius),
                ),
                child: assetView,
              ),
            ),
          ],
        );
      },
    );
  }
}
