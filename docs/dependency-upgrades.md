# Upgrading Flutter and desktop dependencies

## Keep each change reproducible

1. Follow [locked setup](../CONTRIBUTING.md). Record the commit, host,
   SDK versions and baseline [test results](testing.md). Run
   `flutter pub outdated`. Compare the locked, upgradable, resolvable and
   latest columns before editing constraints.
2. Change the SDK separately. Align [.fvmrc](../.fvmrc), the IDE,
   [manifest](../pubspec.yaml), [build instructions](../README.md) and
   packaging hosts. The Dart lower bound also selects the package language
   version. Review formatting churn separately. Flutter 3.50 changed SDK
   test dependencies even before any direct upgrade. For an intentional
   refresh run `flutter pub get` and inspect the [lockfile](../pubspec.lock).
3. Use `flutter pub upgrade` for compatible changes, then migrate breaking
   APIs in independently testable groups. Review the resolved platform
   implementations as well as direct dependencies. Avoid overriding shared
   constraints to reach a newer transitive release.
4. For each group run `flutter pub get --enforce-lockfile`, review generated
   changes and run [analysis and tests](testing.md). Recheck outdated packages,
   build affected targets and exercise the packaged apps. Record the exact
   resolution and distinguish compilation from launch and data compatibility.
   Refresh the [code map](graphify.md) for source changes.

## Compatibility decisions from the 3.50 migration

- **Material.** Use `package:material_ui/material_ui.dart` consistently in
  widgets, themes and tests. Mixing the old Flutter Material library with
  standalone types can break inherited widget lookups. Keep framework imports
  such as `flutter/widgets.dart` for framework-only code. After
  [localization generation](../CONTRIBUTING.md), check that
  [the generated delegates](../lib/src/localization/app_localizations.dart)
  import standalone Material. [App](../lib/src/app/app.dart) does not wire
  those delegates or supported locales into `MaterialApp`. Generating Dart
  files alone does not translate the UI.
- **Riverpod 2.6.1 → 3.5.0.** See [provider ownership and lifecycle](architecture.md).
  Replace old `valueOrNull` reads with `value`, retaining
  `unwrapPrevious().value` where filtering must discard previous data.
  Narrow `show` lists may need `AsyncValueExtensions` for `when` or `asData`
  and `ProviderListenableSelect` for `select`. The app compiled with a
  self-dependency that failed at runtime. Run the folder reload and cancellation
  tests before accepting a migration.
- **Windows plugin constraints.** Upgrade `file_picker` and `package_info_plus`
  together across the `win32` 5 → 6 boundary. Picker 10.3.10 and package info
  9.0.1 required 5.x. The upgraded picker delegates Windows calls to
  `windows_file_picker` (2.2.0 requires `^6.3.0`), while package info 10.2.2
  requires `^6.0.1`. Either old partner blocks the new pair.
  Use the [desktop adapter](../lib/src/shared/platform/desktop_picker.dart)
  instead of the old `FilePicker.platform` and `FilePickerResult` APIs.
  It keeps single-file cancellation distinct from an empty multi-selection.
- **Windowing.** `window_manager` 0.7.2 requires Flutter 3.50 and Dart 3.14.
  Its native API replaced the 0.5 singleton and screen retriever plugins.
  Keep the [startup sequence](architecture.md) when changing backends.
  Review tracked registrants and generated CMake lists after Flutter regenerates
  them. A removed registration can reflect a move to native assets. Verify
  the bundle and fix plugin configuration at the source.
- **Storage and archives.** The `hive_ce_flutter` 2.3.4 → 2.6.2 upgrade
  retained the existing box types. Exercise [Hive upgrades](testing.md) with
  older data. For `archive` changes verify the [deferred STORE entry contract](adr/0005-verified-backups.md)
  and [writer and restore checks](testing.md#backup-and-restore-regression-checklist).
  Check late CRC errors in streamed STORE and legacy Deflate payloads before
  accepting a decoder upgrade. Check the encoder version
  when comparing [historical benchmarks](performance.md).
- **Networking.** Controlled Dio cancellation tests cover the
  [download workflow](../lib/src/downloads/download.dart). Also check
  `http` paths separately, including image fetches, [Workshop binary decoding](../lib/src/workshop/workshop_install.dart)
  with `bson` and [release checks](../lib/src/app/updates/release_check.dart).
  Exercise invalid responses and interrupted replacements with fixtures.

## Evidence boundary

The Windows x64 upgrade at `87c76d6` passed analysis, 66 tests and a
release build. That run used `file_picker` 13.6.1 and preceded the
`2.2.0-dev` version change and feature reorganization. Commit `d57bec2`
subsequently locked 13.6.3 within the same constraint. The earlier run
does not establish interactive desktop behavior, Linux AppImage or macOS
DMG compatibility for the current checkout.
