import 'dart:io' show File;

/// Where a macOS build of the app keeps PDFium, for the app's [executable].
///
/// `pdfium_dart` picks the framework name, so it can change with an upgrade:
/// 0.4.2 renamed `pdfium.framework` to `pdfium_dart.framework`.
String bundledPdfiumPath(String executable) {
  // .../TTS Mod Vault.app/Contents/MacOS/<exe> -> .../Contents/Frameworks/...
  final contents = File(executable).parent.parent.path;
  return '$contents/Frameworks/pdfium_dart.framework/pdfium_dart';
}
