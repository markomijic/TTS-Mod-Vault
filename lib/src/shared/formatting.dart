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
