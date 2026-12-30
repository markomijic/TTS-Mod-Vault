import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_actions_progress_bar.dart'
    show BulkActionsProgressBar;

/// The buttons above a list, the list and the progress of a bulk action. The
/// list keeps its own distance on the right, for its scrollbar.
class LibraryColumn extends StatelessWidget {
  const LibraryColumn({super.key, required this.toolbar, required this.child});

  final List<Widget> toolbar;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // A very small window scrolls the buttons, so the list keeps some room.
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: box.maxHeight * 0.75),
            child: ScrollConfiguration(
              // Without the scrollbar that desktop platforms add.
              behavior: ScrollConfiguration.of(context)
                  .copyWith(scrollbars: false),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(top: 8, right: 4),
                  child: Wrap(spacing: 8, runSpacing: 8, children: toolbar),
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: child,
            ),
          ),
          const BulkActionsProgressBar(),
        ],
      ),
    );
  }
}
