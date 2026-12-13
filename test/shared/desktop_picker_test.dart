import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/shared/platform/desktop_picker.dart';

class _FolderPicker extends FilePickerPlatform {
  Uri? selection;
  String? initialFolder;

  @override
  Future<Uri?> pickDirectory({
    String? dialogTitle,
    String? initialDirectory,
    AndroidOptions androidOptions = const AndroidOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    initialFolder = initialDirectory;
    expect(windowsOptions.lockParentWindow, isTrue);
    expect(linuxOptions.lockParentWindow, isTrue);
    return selection;
  }
}

void main() {
  late _FolderPicker picker;

  setUp(() {
    final previous = FilePickerPlatform.instance;
    addTearDown(() => FilePickerPlatform.instance = previous);
    picker = _FolderPicker();
    FilePickerPlatform.instance = picker;
  });

  test(
    'folder selection preserves spaces, Unicode and literal URI symbols',
    () async {
      final folder = p.join(Directory.systemTemp.path, 'Žuti #1 100%');
      picker.selection = Uri.file(folder);
      expect(await pickFolder(initialDirectory: folder), folder);
      expect(picker.initialFolder, folder);
    },
  );

  test('cancelling the folder picker leaves the path unset', () async {
    expect(await pickFolder(), isNull);
  });

  test('non-file URIs cannot become local backup paths', () async {
    picker.selection = Uri.parse('content://example/folder');
    await expectLater(pickFolder(), throwsUnsupportedError);
  });
}
