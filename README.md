# TTS Mod Vault

![Downloads](https://img.shields.io/github/downloads/markomijic/TTS-Mod-Vault/total?color=red&label=Total+downloads&style=for-the-badge)
![Latest Downloads](https://img.shields.io/github/downloads/markomijic/TTS-Mod-Vault/latest/total?color=blue&label=Latest+release+downloads&style=for-the-badge)
![Version](https://img.shields.io/github/v/release/markomijic/TTS-Mod-Vault?label=Latest+release&style=for-the-badge)

A cross-platform mod backup and download tool for Tabletop Simulator on Windows, Linux, and macOS. Download assets, create backups, manage URLs, and keep your mods, saves, and saved objects safe.

## Alternative to TTS Mod Backup

TTS Mod Vault is an actively maintained alternative to [TTS Mod Backup](https://www.nexusmods.com/tabletopsimulator/mods/263), which is no longer updated. TTS Mod Vault imports .ttsmod files created by either tool, runs on all major platforms (not just Windows), and includes additional features like images viewing, backup browsing and more.

## Download

- [GitHub Releases](https://github.com/markomijic/TTS-Mod-Vault/releases)
- [NexusMods](https://www.nexusmods.com/tabletopsimulator/mods/426)

## Features

### Backup, Download & Update

- **Download** – Download all assets to the local cache used by Tabletop Simulator
- **Backup** – Verify each new .ttsmod archive before replacing an existing backup. Check warnings for missing or ambiguous assets that were skipped.
- **Backups** – Browse all your backup files next to your mods and saves, see what's inside each, and import or delete several at once
- **Import Backups** – Import .ttsmod files created by TTS Mod Vault or TTS Mod Backup
- **JSON Import** – Import mod JSON files directly
- **Backup state** – See which mods have a backup file and whether it is out of date or up to date
- **Download Workshop Mods by ID** – Download either with single or multiple IDs
- **Mod updates from Steam Workshop** – Check for and apply mod updates

### Bulk Actions

- Download, backup, update mods, delete assets, update URLs
- **Multi-select** – Select multiple mods for bulk actions

If you enable asset deletion after a bulk backup, it only applies to entries that got a new backup in that run. If an existing backup is kept, all local files of that entry stay. If two entries would get the same backup file name in one bulk backup, only the first is backed up. The log names both, and nothing is deleted for the second. Later bulk backups also leave a backup alone if it could belong to another entry with the same backup file name. A single backup asks first. Leave deletion off to keep local assets.

### URL Management

- **Automatic URL handling** – Handles files using old URL format (`http://cloud-3.steamusercontent.com/` → `https://steamusercontent-a.akamaihd.net/`)
- **Replace URL** – Replace a asset URL with a new one
- **Update URLs** – Replace prefixes or entire URLs, either for a single item or as a bulk action
- **Update URL presets** – Save and reuse URL replacement presets in Settings
- **Check for shared asset URLs** – Detect assets shared across mods
- **Check for invalid asset URLs** – Find broken or invalid asset links

### Sort, Filter & Browse

- Show mods, saves and backups as a grid or a list, in three sizes, with **View** above them
- Sort by A-Z, newest, missing assets, or recently updated
- Filter by folders, backup state, asset status, and asset type
- Filter mods by backup asset count mismatch
- **Search assets** – Search through assets of a selected mod
- **View Images** – View all downloaded images of a specific mod in one place
- **Adjustable layout** – Drag the line next to the asset view to change its width. Your choice is kept between starts
- **Open Files** – Open Audio, Images, and PDF files directly

### Mod & Asset Management

- **Mod and asset file deletion** – Delete mod and asset files directly from the app
- **Per-mod audio asset handling** – Configure audio handling on a per-mod basis

### Cache & Cleanup

- Remove unused cached files that aren't part of your installed mods, saves, or saved objects
- **Link caching** – Later starts only read mods that are new or changed. The cache is with the app's other data in `TTS Mod Vault` in your documents and can take over 100 MB with thousands of mods. **Clear Vault cache** empties it
- **Backup information caching** – Faster loading times with cached backup data

### Log

- See when each action started, how it ended and every file that failed, in a panel below the list
- Filter by text or level, copy the details of a failure and go to its mod
- New warnings and errors are counted until you open the panel, so nothing is missed while you're away
- The last five runs are kept in log files of up to 1 MB each. They contain mod names, URLs and folder paths. Check them before you share one

### Settings & Configuration

- Separately set paths for your Mods folder and Saves folder
- Custom Asset URL font size
- Exclude audio, subfolders, and domains

## Installation

### Windows

Download the latest `.zip` from [GitHub Releases](https://github.com/markomijic/TTS-Mod-Vault/releases), extract it, and run the `.exe` file.

### Linux

Download the Linux package from [GitHub Releases](https://github.com/markomijic/TTS-Mod-Vault/releases). Extract the ZIP if provided. For an AppImage, mark it executable and run it. For a folder containing the executable, keep `data/` and `lib/` alongside it.

### macOS (Apple Silicon)

Requires macOS 12 or newer.

Download the macOS ZIP from [GitHub Releases](https://github.com/markomijic/TTS-Mod-Vault/releases), extract it, open the enclosed `.dmg`, and drag TTS Mod Vault to your Applications folder.

#### "Apple could not verify… free of malware" / the app won't open

TTS Mod Vault is an open-source app that is **not** signed with a paid Apple Developer ID, so macOS quarantines it after download and Gatekeeper blocks it. You may see a message like _"'TTS Mod Vault' Not Opened — Apple could not verify…"_, or the icon may bounce and then quit with no window.

After dragging the app to **Applications**, open the **Terminal** app and run this command to remove the quarantine flag, then launch the app normally:

```sh
xattr -dr com.apple.quarantine "/Applications/TTS Mod Vault.app"
```

This only needs to be done once (and again after each update). The app is otherwise fully functional — this step is purely Apple's Gatekeeper check for apps distributed outside the App Store without a paid developer certificate.

## Screenshots

![Mod options](https://staticdelivery.nexusmods.com/mods/461/images/426/426-1754210010-1826631811.png)
![Asset options](https://staticdelivery.nexusmods.com/mods/461/images/426/426-1754210030-494217467.png)
![Backup](https://staticdelivery.nexusmods.com/mods/461/images/426/426-1754210208-2068770182.png)
![Download all](https://staticdelivery.nexusmods.com/mods/461/images/426/426-1754210165-484744119.png)
![List](https://staticdelivery.nexusmods.com/mods/461/images/426/426-1754210080-95374435.png)
![Filters](https://staticdelivery.nexusmods.com/mods/461/images/426/426-1754210284-1979467777.png)
![View images](https://i.imgur.com/JoUQd4K.jpeg)
![Replace URL](https://i.imgur.com/Wbd33S1.jpeg)

## Building from Source

Built with Flutter 3.50.3 (Dart 3.14.3). [Install Flutter](https://docs.flutter.dev/get-started/install)
and follow the [developer guide](CONTRIBUTING.md) to set up, run and package the desktop app.

For code changes, start with the [feature map](docs/file-organization.md),
[architecture](docs/architecture.md) and [glossary](GLOSSARY.md).
See [testing](docs/testing.md) and [performance](docs/performance.md) for verification.
