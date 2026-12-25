# Load the bundled PDFium framework explicitly on macOS

Set `Pdfrx.pdfiumModulePath` before `pdfrxInitialize()` when `Contents/Frameworks/pdfium_dart.framework/pdfium_dart`
exists. [bundled_pdfium.dart](../../lib/src/assets/previews/bundled_pdfium.dart)
does both. Resolve it from the executable so moving the app still works.
The worker receives the same path. We kept this override when moving
from `pdfrx_engine` 0.4.3 to 0.10.7.

Without an explicit path the macOS Flutter loader can search the current
process for PDFium symbols. Debug runs can preload the library. A downloaded
AOT release previously failed to find `FPDF_InitLibrary` even with the
framework present. Opening the bundled binary directly avoids that assumption.

Do this for the first PDF preview, not before `runApp`. There, any error left an
empty window without a message. Now the app opens, and PDFs show their file
name instead of a preview. The setup runs once, also when it fails, so previews
stay off until the next start.

This couples previews to the framework layout. `pdfium_dart` 0.4.2 renamed
`pdfium.framework` to `pdfium_dart.framework`. The app then skipped the
override and stopped at an empty window with the same `FPDF_InitLibrary`
error. The [path test](../../test/assets/bundled_pdfium_test.dart) compares
the app's path with the name the package gives its library on macOS, so run
the tests on a Mac after upgrading `pdfrx_engine` or `pdfium_dart`.
Review the [DMG check](../../packaging/macos/build_dmg.sh)
with any native asset change. Before removing the workaround, cold-launch
the packaged release on another Mac and render a PDF. The [thumbnail test](../../test/assets/pdf_thumbnail_test.dart)
exercises the test loader and cannot establish release loading behavior.
