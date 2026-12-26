import 'package:intl/intl.dart' show DateFormat;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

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

/// Such as "512 B", "3.4 MB" and "12.0 GB".
String formatSize(int bytes) {
  if (bytes < 1024) return appText.sizeBytes(bytes);
  var size = bytes / 1024;
  for (final unit in [appText.unitKilobytes, appText.unitMegabytes]) {
    if (size < 1024) return '${size.toStringAsFixed(1)} $unit';
    size /= 1024;
  }
  return appText.sizeGigabytes(size.toStringAsFixed(1));
}
