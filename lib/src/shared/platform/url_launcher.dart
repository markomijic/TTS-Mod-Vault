import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart'
    show LaunchMode, canLaunchUrl, launchUrl;

Future<bool> openUrl(String url) async {
  try {
    if (url.isEmpty) return false;

    // URLs without a scheme (e.g. "example.com/path") parse as relative URIs
    // which url_launcher cannot open. Default to https.
    final schemeUrl = url.startsWith('http://') || url.startsWith('https://')
        ? url
        : 'https://$url';

    final Uri uri = Uri.parse(schemeUrl);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
      return true;
    }
    return false;
  } catch (e) {
    debugPrint('openUrl error: $e');
    return false;
  }
}
