import 'dart:math' show max;

import 'package:hooks_riverpod/hooks_riverpod.dart'
    show Notifier, NotifierProvider;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

enum ViewSize {
  small,
  medium,
  large;

  /// Until the user chooses one.
  static const standard = medium;

  String get label => switch (this) {
    small => appText.sizeSmall,
    medium => appText.sizeMedium,
    large => appText.sizeLarge,
  };

  /// The space between the cards of a grid.
  double get gridSpacing => switch (this) {
    small => 12,
    medium => 16,
    large => 20,
  };

  /// As many columns as fit without getting narrower than the size allows.
  int columns(double width) => switch (this) {
    small => max(1, width ~/ 150),
    medium => max(1, width ~/ 180),
    large => width > 500 ? width ~/ 220 : 1,
  };

  /// The side of the cover in a list.
  double get listCover => switch (this) {
    small => 40,
    medium => 52,
    large => 64,
  };
}

/// The sizes of the cards in the grids and of the items in the lists. The
/// entries and the backups share them. They are kept between starts.
final viewSizesProvider =
    NotifierProvider<ViewSizes, ({ViewSize grid, ViewSize list})>(
      ViewSizes.new,
    );

class ViewSizes extends Notifier<({ViewSize grid, ViewSize list})> {
  @override
  ({ViewSize grid, ViewSize list}) build() {
    final saved = ref.watch(storageProvider).getViewSizes();
    ViewSize size(String? name) =>
        ViewSize.values.asNameMap()[name] ?? ViewSize.standard;
    return (grid: size(saved?.grid), list: size(saved?.list));
  }

  Future<void> set({ViewSize? grid, ViewSize? list}) {
    state = (grid: grid ?? state.grid, list: list ?? state.list);
    return ref.read(storageProvider).saveViewSizes((
      grid: state.grid.name,
      list: state.list.name,
    ));
  }
}
