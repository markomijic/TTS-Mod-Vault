# TTS Mod Vault

The Vault manages local Tabletop Simulator content, its dependencies and the archives used to recover it.

## Library

**Library entry** — A **Workshop mod**, **Save** or **Saved Object** identified by its kind and local JSON path. Two entries can have the same title or filename.
_Avoid_ using “Workshop mod” for all three kinds.

**Workshop mod** — A local copy of a Tabletop Simulator Workshop game, usually identified on Steam by a numeric Workshop ID.

**Save** — A local snapshot of a game in progress.

**Saved Object** — An object or group saved separately for reuse in a game.

**Ignored subfolder** — A folder excluded from library discovery by user choice. Its contents can still exist on disk.

## Assets

**Asset** — A resource such as an image, model, sound or PDF referenced by a **Library entry**.

**Asset reference** — A link to an **Asset** in a **Library entry**, whether or not a local copy exists.

**Shared asset** — An **Asset** referenced by more than one **Library entry**.

**Asset index** — The Vault's inventory of local asset files.

**Audio override** — A per-entry choice to show or hide audio assets independently of the global audio setting.

**Vault cache** — Rebuildable information about library content and backups.
_Avoid_ using “cache” alone when referring to downloaded Tabletop Simulator asset files.

## Log

**Log** — What happened since the app started: the start and the result of each action, and every failure. Its panel is below the library list and the backups.

**Unseen problem** — A warning or error that arrived while the **Log** panel was closed.

## Backups

**Backup** — A `.ttsmod` archive containing the entry definition and available files collected for it.

**Backup catalog** — The **Backups** known to the Vault. A scan covers the configured backup folder and its subfolders. It doesn't enter linked folders in there, but includes links to backup files. The backup folder itself can be a link. A newly created archive elsewhere can appear until the next scan.

**Backup verification** — The integrity check of a newly written **Backup** before it replaces the destination. An archive can pass verification even if missing or ambiguous **Asset references** were skipped.

**Backup match** — The **Backup** selected for a **Library entry** by filename and precedence rules. Several entries may match one archive.

**Backup status** — An indication of whether a **Backup match** exists and how its age and asset count compare with the local entry.

**Import** — The user operation of bringing the contents of a **Backup** into Tabletop Simulator.

**Restore** — The part of an **Import** that writes archive contents to their resolved local destinations.
