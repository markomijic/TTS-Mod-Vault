import 'dart:io' show File, Platform;

import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:pdfrx_engine/pdfrx_engine.dart' show Pdfrx, pdfrxInitialize;

/// Where a macOS build of the app keeps PDFium, for the app's [executable].
///
/// `pdfium_dart` picks the framework name, so it can change with an upgrade:
/// 0.4.2 renamed `pdfium.framework` to `pdfium_dart.framework`.
String bundledPdfiumPath(String executable) {
  // .../TTS Mod Vault.app/Contents/MacOS/<exe> -> .../Contents/Frameworks/...
  final contents = File(executable).parent.parent.path;
  return '$contents/Frameworks/pdfium_dart.framework/pdfium_dart';
}

/// Prepares pdfrx, with the pdfium dynamic library bundled with the app.
///
/// `pdfrx_engine` delivers pdfium as a Dart native asset, which on macOS ends
/// up as a framework in `Contents/Frameworks` inside the `.app`. The default
/// Dart `pdfrxInitialize()` never sets a module path, so on macOS pdfium_dart
/// falls back to `DynamicLibrary.process()` — it assumes pdfium is already
/// linked into the process. That assumption holds for JIT/debug (`flutter run`
/// preloads native-asset libraries) but not for AOT/release builds, where the
/// bundled framework is present but never loaded. The result was the downloaded
/// release dying at startup with `Failed to lookup symbol 'FPDF_InitLibrary'`.
///
/// Setting [Pdfrx.pdfiumModulePath] to the bundled framework forces
/// `DynamicLibrary.open()` on that exact path, which loads pdfium correctly in
/// both debug and release. The path is propagated to pdfrx's worker isolate.
Future<void> setUpPdfium() async {
  try {
    if (Platform.isMacOS) {
      final pdfium = bundledPdfiumPath(Platform.resolvedExecutable);
      if (File(pdfium).existsSync()) {
        Pdfrx.pdfiumModulePath = pdfium;
      }
    }
    await pdfrxInitialize();
  } catch (error) {
    // The only trace of it. A PDF that can't be read looks the same.
    debugPrint('No PDF previews: $error');
    rethrow;
  }
}
