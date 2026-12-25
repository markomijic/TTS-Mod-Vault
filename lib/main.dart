import 'dart:io' show File, Platform;

import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart' show ProviderScope;
import 'package:pdfrx_engine/pdfrx_engine.dart' show Pdfrx, pdfrxInitialize;
import 'package:tts_mod_vault/src/app/app.dart' show App;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show dataFolderProvider;
import 'package:tts_mod_vault/src/storage/usual_data_folder.dart'
    show usualDataFolder;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  _configurePdfiumModulePath();
  await pdfrxInitialize();

  runApp(ProviderScope(
    overrides: [dataFolderProvider.overrideWith((ref) => usualDataFolder())],
    child: App(),
  ));
}

/// Points pdfrx at the pdfium dynamic library bundled with the app.
///
/// `pdfrx_engine` delivers pdfium as a Dart native asset, which on macOS ends
/// up as `Contents/Frameworks/pdfium.framework` inside the `.app`. The default
/// Dart `pdfrxInitialize()` never sets a module path, so on macOS pdfium_dart
/// falls back to `DynamicLibrary.process()` — it assumes pdfium is already
/// linked into the process. That assumption holds for JIT/debug (`flutter run`
/// preloads native-asset libraries) but not for AOT/release builds, where the
/// bundled framework is present but never loaded. The result is the downloaded
/// release dying at startup with `Failed to lookup symbol 'FPDF_InitLibrary'`.
///
/// Setting [Pdfrx.pdfiumModulePath] to the bundled framework forces
/// `DynamicLibrary.open()` on that exact path, which loads pdfium correctly in
/// both debug and release. The path is propagated to pdfrx's worker isolate.
void _configurePdfiumModulePath() {
  if (!Platform.isMacOS) return;

  // .../TTS Mod Vault.app/Contents/MacOS/<exe> -> .../Contents/Frameworks/...
  final macOsDir = File(Platform.resolvedExecutable).parent;
  final pdfium =
      '${macOsDir.parent.path}/Frameworks/pdfium.framework/pdfium';
  if (File(pdfium).existsSync()) {
    Pdfrx.pdfiumModulePath = pdfium;
  }
}
