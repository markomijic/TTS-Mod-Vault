import 'package:flutter/painting.dart' show FileImage;
import 'package:path/path.dart' as p;

final _changes = <String, int>{};

/// Call this after replacing the cover at [path]. Flutter keeps decoded images
/// by path, so the old one would stay visible.
void coverChanged(String path) =>
    _changes.update(p.normalize(path), (count) => count + 1, ifAbsent: () => 1);

/// The cover of an entry. Different from the one before [coverChanged].
class CoverImage extends FileImage {
  CoverImage(super.file) : _change = _changes[p.normalize(file.path)] ?? 0;

  final int _change;

  @override
  bool operator ==(Object other) =>
      other is CoverImage && super == other && _change == other._change;

  @override
  int get hashCode => Object.hash(super.hashCode, _change);
}
