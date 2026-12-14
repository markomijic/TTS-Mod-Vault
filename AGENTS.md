# Working on TTS Mod Vault

TTS Mod Vault manages Tabletop Simulator files on Windows, Linux and macOS.
Keep the desktop app in one Flutter package. A library may contain years of
user work, shared assets and irreplaceable archives.

## Start here

1. Read the task and inspect `git status -sb`, `git diff`, `git diff --cached`
   and recent commits for the affected paths. Other sessions may be active.
   Recheck before writing or committing. Keep unrelated work intact. If edits
   overlap, reconcile them with the current files before proceeding.
2. Find the owning feature and its tests. Read only the relevant guides below.
   Follow the requested scope. An investigation or plan alone calls for no edits.
3. For a bug, reproduce the observable failure first. For a refactor, capture
   behavior at the existing interface before changing the implementation.

| Question | Read |
| --- | --- |
| Where does this code belong? | [Feature map](docs/file-organization.md) |
| What does this term mean? | [Glossary](GLOSSARY.md) |
| Who owns state and when does it change? | [Architecture](docs/architecture.md) |
| What do users see and install? | [README](README.md) |
| How do I set up or build? | [Contributor guide](CONTRIBUTING.md) |
| What must survive an SDK or plugin upgrade? | [Dependency upgrades](docs/dependency-upgrades.md) and [macOS PDFium decision](docs/adr/0004-pdfium-loading.md) |
| How do I package a release? | [Linux AppImage](packaging/appimage/README.md) and [macOS DMG](packaging/macos/README.md) |
| Why do backups use STORE and readback? | [Format decision and previous writer](docs/adr/0003-streaming-backups.md) and [current verification contract](docs/adr/0005-verified-backups.md) |
| How do I verify a change safely? | [Testing](docs/testing.md) |
| How do I compare performance? | [Measurement guide](docs/performance.md) |
| Where is a symbol used? | [Graphify workflow](docs/graphify.md) and [code map](graphify-out/GRAPH_REPORT.md) |

## Protect user data

- Use temporary fixtures. Never point automated tests, destructive smoke
  tests or benchmarks at a real TTS installation or live Hive stores.
- Treat archive paths as untrusted. Preserve destination validation, conflict
  handling, staged writes and compatibility with older Windows archives.
  Keep the previous backup until the staged ZIP is closed and verified.
  Distinguish skipped bulk backups from cancellation and failure before
  changing [cleanup behavior](docs/architecture.md#create-and-match-a-backup).
- Check every affected entry when assets are shared. Keep references separate
  from local availability. A failed or partial scan cannot prove orphanhood.
- Preserve [entry identity and audio choices](docs/adr/0001-entry-preferences.md)
  through cache clearing, filtering and migration. Preserve
  [backup matching and restore ambiguity](docs/adr/0002-backup-matches.md).
- For a cancelled single download before backup, ask before continuing.
  Bulk cancellation stops subsequent work. Keep busy state until active work
  drains. Check [workflow details](docs/architecture.md) before changing this.

## Design and change scope

- Prefer deep modules with small interfaces. Keep rules, ordering, error
  handling and tests close together. If deleting a proposed wrapper removes
  complexity entirely, skip it. Introduce a seam where behavior actually varies.
- Keep file processing independent of widgets. Pass data to isolates, keep
  dialogs and navigation in Flutter, and leave Riverpod responsible for state
  and coordination. Preserve provider identity and lifecycle during moves.
- Check initialization, reactive subscriptions and command calls separately
  when tracing dependencies. Avoid architecture migrations for import cleanup.
- Keep generated files, SDK pins and dependencies out of unrelated changes.
  For schema or archive changes, verify existing user data and interrupted writes.
- These guidelines stand alone. If using [Matt Pocock's skills](https://github.com/mattpocock/skills),
  read the relevant installed instructions first. Use `codebase-design` for module
  design, `improve-codebase-architecture` for assessments, `domain-modeling`
  for terminology, `grill-with-docs` for unresolved decisions, `diagnosing-bugs`
  for failures, `tdd` for behavior changes and `code-review` for reviews.

## Finish

For Dart changes run these from the root after dependency setup.

```sh
dart analyze lib test
flutter test --no-pub
```

Run focused tests during development. Verify native changes on affected
platforms when available. For docs alone, check relative links, commands
against the source and the diff. State what was actually verified and any gaps.

## Documentation is part of the change

For every new feature, behavior change, removal or refactor, update affected
documentation in the same change without waiting for a separate request.
Check the README and in-app help for user-visible changes, the glossary for
new concepts, the feature map and architecture for ownership and workflows,
and setup, testing and performance guides for changed procedures.
Verify examples and relative links. Report which documents changed, or why
no update was needed. Avoid unrelated edits and speculative promises.

For code changes, refresh the [Graphify snapshot](docs/graphify.md) as part
of the same change. Run `python tool/graphify.py --check` and rebuild with
`python tool/graphify.py` when stale. Check for unrelated edits first.
For mixed worktrees, use `--staged` with the intended index when committing.
If you cannot isolate the change, report the pending refresh. The optional
local hook checks the staged snapshot on commit. Verify freshness even in
clones without the hook. Never publish raw graph caches or hand-edit outputs.

Keep terminology in the glossary. Record consequential, surprising trade-offs
in a short numbered `docs/adr/` decision. Keep session handoffs out of standing rules.
Review `git diff --check` and any staged diff. When asked to commit, stage
only the intended files and keep separately verified changes separable.
