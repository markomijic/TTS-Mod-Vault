import 'dart:io' show Directory, Platform, Process;

import 'package:material_ui/material_ui.dart';
import 'package:open_filex/open_filex.dart' show OpenFilex;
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
    await OpenFilex.open(normalizedPath);
  } catch (e) {
    debugPrint('openFile error: $e');
  }
}
