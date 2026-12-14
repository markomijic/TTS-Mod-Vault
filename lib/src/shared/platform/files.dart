import 'dart:io' show Directory, Platform, Process;

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart' show LaunchMode, launchUrl;
import 'package:path/path.dart' as p;

String getFileNameFromPath(String path) {
  return p.basenameWithoutExtension(path);
}

Future<void> openInFileExplorer(String filePath) async {
  final normalizedPath = p.normalize(filePath);

  try {
    if (Platform.isWindows) {
      await Process.run('explorer.exe', ['/select,', normalizedPath]);
    } else if (Platform.isMacOS) {
      await Process.run('open', ['-R', normalizedPath]);
    } else if (Platform.isLinux) {
      final directory = Directory(p.dirname(normalizedPath));
      await Process.run('xdg-open', [directory.path]);
    }
  } catch (e) {
    debugPrint('Error opening file in explorer: $e');
  }
}

Future<void> openFile(String filePath) async {
  final normalizedPath = p.normalize(filePath);

  try {
    final uri = Uri.file(p.absolute(normalizedPath));
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not open file: $normalizedPath');
    }
  } catch (e) {
    debugPrint('openFile error: $e');
  }
}
