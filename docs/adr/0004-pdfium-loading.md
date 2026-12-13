# Load the bundled PDFium framework explicitly on macOS

Set `Pdfrx.pdfiumModulePath` in [startup](../../lib/main.dart) before
`pdfrxInitialize()` when `Contents/Frameworks/pdfium.framework/pdfium`
exists. Resolve it from the executable so moving the app still works.
The worker receives the same path. We kept this override when moving
from `pdfrx_engine` 0.4.3 to 0.10.7.

Without an explicit path the macOS Flutter loader can search the current
process for PDFium symbols. Debug runs can preload the library. A downloaded
AOT release previously failed to find `FPDF_InitLibrary` even with the
framework present. Opening the bundled binary directly avoids that assumption.

This couples startup to the framework layout. Review the [DMG check](../../packaging/macos/build_dmg.sh)
with any native asset change. Before removing the workaround, cold-launch
the packaged release on another Mac and render a PDF. The [thumbnail test](../../test/assets/pdf_thumbnail_test.dart)
exercises the test loader and cannot establish release loading behavior.
