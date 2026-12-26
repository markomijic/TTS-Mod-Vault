import 'package:intl/intl.dart' show DateFormat;

String? formatTimestamp(String? timestamp) {
  if (timestamp == null) return null;

  try {
    final dateTime = DateTime.fromMillisecondsSinceEpoch(
      int.parse(timestamp) * 1000,
    );
    return DateFormat("d MMMM y HH:mm").format(dateTime);
  } catch (e) {
    return null;
  }
}

/// Such as "1 file" and "2 files".
String countOf(int count, String noun) => '$count $noun${count == 1 ? '' : 's'}';

/// Such as "512 B", "3.4 MB" and "12.0 GB".
String formatSize(int bytes) {
  if (bytes < 1024) return '$bytes B';
  var size = bytes / 1024;
  for (final unit in ['KB', 'MB']) {
    if (size < 1024) return '${size.toStringAsFixed(1)} $unit';
    size /= 1024;
  }
  return '${size.toStringAsFixed(1)} GB';
}
