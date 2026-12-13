# Developing TTS Mod Vault

Start with the [feature map](docs/file-organization.md), [glossary](GLOSSARY.md)
and [architecture](docs/architecture.md). [AGENTS.md](AGENTS.md) summarizes
the working conventions for coding assistants.
The [Graphify guide](docs/graphify.md) covers symbol navigation, installing
the local pre-commit hook and refreshing the shared code map.

## Set up the desktop app

1. Install Git and the Flutter SDK pinned by [.fvmrc](.fvmrc). Dart comes
   with Flutter. Use that SDK for both commands, including in the IDE.
   With FVM, run `fvm install` at the root and prefix Flutter and Dart
   commands with `fvm`.
2. Install the native tools for the target OS. On Windows use Visual Studio
   with Desktop development with C++, CMake tools and a Windows SDK.
   On Linux see the [build packages](packaging/appimage/README.md).
   On Apple Silicon install Xcode and follow the [macOS prerequisites](packaging/macos/README.md).
3. From the repository root check the selected tools and fetch the locked dependencies.

```sh
flutter --version
dart --version
flutter doctor -v
flutter pub get
flutter devices
```

Fix issues for the desktop target you plan to use. Check `git status -sb`
after setup. Investigate unexpected lockfile changes before including them.
[pubspec.yaml](pubspec.yaml) defines compatible SDK ranges and
[pubspec.lock](pubspec.lock) records the app's dependency resolution.

## Run and build

Use the row for your host. For manual data changes use an isolated test
profile and disposable TTS folders. A debug launch can read the usual
application preferences and previously configured paths.

| Host | Run | Release build |
| --- | --- | --- |
| Windows | `flutter run -d windows` | `flutter build windows --release` |
| Linux | `flutter run -d linux` | `flutter build linux --release` |
| macOS | `flutter run -d macos` | `flutter build macos --release` |

On Windows keep the entire release bundle including DLLs and `data/` with
`tts_mod_vault.exe`. See the [runner configuration](windows/CMakeLists.txt).
For distribution follow the [AppImage](packaging/appimage/README.md) or
[DMG](packaging/macos/README.md) guide on the appropriate host. Smoke-test
the packaged app outside the IDE. Confirm window controls, the version in
the title, file pickers and PDF previews. Native libraries can behave differently
after packaging, particularly PDFium on macOS.

## Make a change

- Start from the caller and nearest feature test. Keep unrelated formatting,
  dependency upgrades and generated changes separate. Follow existing Dart
  style and the [analyzer configuration](analysis_options.yaml).
- Change translations in [app_en.arb](lib/src/localization/app_en.arb).
  Run `flutter gen-l10n` using [l10n.yaml](l10n.yaml) and review the tracked
  generated output. Keep manual logic out of generated files.
- For SDK upgrades review the pin, constraints, lockfile, README and native
  runners together. Inspect `flutter pub outdated` before choosing upgrades.
  Check the existing standalone `material_ui` imports, Riverpod legacy
  providers, desktop plugins and native assets against the resolved versions.
- Run the [test checks](docs/testing.md). Give reviewers the user-visible
  change, checks run, platforms exercised and any remaining risk. Include
  [measurements](docs/performance.md) for speed or memory claims.

## Documentation ownership

Update the feature map when moving responsibilities, the architecture guide
when ownership or ordering changes, and the glossary when language changes.
Use [decision records](docs/adr/) for consequential trade-offs a future
developer might otherwise reverse. Keep machine-specific paths, user data,
local tool permissions and transient benchmark output outside the repository.
