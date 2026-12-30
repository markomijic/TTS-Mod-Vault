import 'dart:convert' show jsonDecode;
import 'dart:io' show File, Platform;

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/previews/bundled_pdfium.dart';

void main() {
  test('the app looks for PDFium where a macOS build puts it', () {
    // A test run gets the package's own file, lib<name>.dylib. An app gets
    // the same file as <name>.framework/<name>.
    final manifest = File('build/native_assets/macos/native_assets.json');
    final assets =
        (jsonDecode(manifest.readAsStringSync()) as Map)['native-assets']
            as Map;
    final frameworks = {
      for (final target in assets.values)
        p
            .basenameWithoutExtension(
              (target as Map)['package:pdfium_dart/libpdfium'][1] as String,
            )
            .replaceFirst(RegExp('^lib'), ''),
    };
    expect(frameworks, hasLength(1));
    final name = frameworks.single;

    const contents = '/Applications/TTS Mod Vault.app/Contents';
    expect(
      bundledPdfiumPath('$contents/MacOS/TTS Mod Vault'),
      '$contents/Frameworks/$name.framework/$name',
    );
  }, skip: Platform.isMacOS ? false : 'The framework only exists on macOS.');
}
