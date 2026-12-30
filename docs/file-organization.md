# Finding and placing code

Start with the feature that owns the behavior. Keep the Flutter application in
one package. Add a directory when it groups a real responsibility. A small
feature can stay flat.

| Area under `lib/src/` | Responsibility |
| --- | --- |
| `app/` | Startup, navigation, application shell, theme, help and release checks |
| `library/` | Mods, saves and saved objects, loading, selection, editing and filtering, and the page that also shows the backups |
| `assets/` | Asset names and types, local index, deletion, cleanup and previews |
| `backups/` | Catalog, its list and details, archive creation, inspection and restore |
| `downloads/` | Asset transfer, URL validation and download progress |
| `workshop/` | Steam Workshop installation and replacement of local files |
| `bulk_actions/` | Operations on multiple entries and their results |
| `settings/` | Preferences and directory configuration |
| `logging/` | Log of actions and failures, its files and the panel |
| `storage/` | Local persistence, its folder and migrations |
| `shared/` | Reused widgets, dialogs, formatting, desktop integration and the shared Dio client |
| `localization/` | All text that users see, its generated code and `appText` to get it |

The Mods and Backups grids share layout and reveal scrolling through
[LibraryGrid](../lib/src/library/ui/grid/library_grid.dart). Their cards share
[border and title styling](../lib/src/shared/widgets/grid_card_style.dart).
Each feature owns selection, pointer actions, badges and title rules. Only the
Mods grid pauses badge blur while scrolling. The log panel and the asset view share
[ResizeHandle](../lib/src/shared/widgets/resize_handle.dart), the space to drag. The views
of a mod, a backup and several of them share their
[title, search and menu](../lib/src/shared/widgets/asset_view_parts.dart). The colors and shapes
of the app are in [vault_style.dart](../lib/src/shared/widgets/vault_style.dart).

## Imports and ownership

- Keep widgets and presentation helpers in the owning feature's `ui/` directory.
  Promote a widget to `shared/widgets/` when several features use it and it
  has no feature-specific policy.
- Import the file that owns a declaration directly. Keep each entry point
  focused. Subdirectories signal implementation detail by convention. Dart
  library privacy still applies to names starting with an underscore.
- Keep Riverpod declarations near the behavior they expose. Cross-feature
  coordination belongs in the application shell. Preserve provider identity
  and lifecycle when moving a declaration.
- Keep file rules and worker code independent of widgets. Pass data to workers.
  Keep pickers, dialogs and navigation in Flutter callers.
- Use lower_snake_case filenames that name the concept. Use suffixes such as
  `_state`, `_providers` and `_dialog` when they distinguish related files.

## Verification

Place tests under `test/<feature>/` and exercise the interface callers use.
Keep fixtures local until several tests need the same data. Run
`dart analyze lib test` and `flutter test --no-pub` after each move following
[dependency setup](../CONTRIBUTING.md). Review the diff for unintended changes
to behavior, generated code and dependency versions. See the [testing guide](testing.md)
for fixtures and the [architecture guide](architecture.md) for state ownership.
