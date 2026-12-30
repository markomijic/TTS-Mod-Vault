import 'package:file_picker/file_picker.dart';
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

const _windows = WindowsOptions(lockParentWindow: true);
const _linux = LinuxOptions(lockParentWindow: true);

Future<String?> pickFolder({String? initialDirectory}) async {
  final uri = await FilePicker.pickDirectory(
    initialDirectory: initialDirectory,
    windowsOptions: _windows,
    linuxOptions: _linux,
  );
  if (uri == null) return null;
  if (!uri.isScheme('file')) {
    throw UnsupportedError(appText.selectLocalFolder);
  }
  return uri.toFilePath();
}

Future<String?> pickImportFile(String extension) async {
  final file = await FilePicker.pickFile(
    type: FileType.custom,
    allowedExtensions: [extension],
    windowsOptions: _windows,
    linuxOptions: _linux,
  );
  final path = file?.path;
  return path == null || path.isEmpty ? null : path;
}

Future<List<String>> pickBackups({String? initialDirectory}) async {
  final files = await FilePicker.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['ttsmod'],
    initialDirectory: initialDirectory,
    windowsOptions: _windows,
    linuxOptions: _linux,
  );
  return files
      .map((file) => file.path)
      .whereType<String>()
      .where((path) => path.isNotEmpty)
      .toList();
}
