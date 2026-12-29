# Keep all of the app's data in the user's documents

Settings, audio choices, caches and logs are in `TTS Mod Vault` in the user's
documents, as in every release since 1.1. [The folder](../../lib/src/storage/usual_data_folder.dart)
is found at each start, before a box is opened.

From 25 to 29 December 2026, development versions of 2.2 used the system's hidden
folder for apps instead, and copied the data of earlier versions there. No release
did. The user chose the documents again, so an update from 2.1 needs no copy. 2.1
and 2.2 share settings and folders, but 2.2 takes over [audio choices](0001-entry-preferences.md)
only once. The code for the copy is gone. Someone who ran one
of those versions has to move the boxes themselves: `%APPDATA%\TTS Mod Vault` on
Windows, `~/Library/Application Support/TTS Mod Vault` on macOS, and `TTS Mod Vault`
in `$XDG_DATA_HOME` or `~/.local/share` on Linux.

What this accepts:

- The folder is visible, and macOS asks for permission to read the documents.
- OneDrive or iCloud may sync it. The
  [URL cache](../../lib/src/library/loading/url_cache.dart) can take over 100 MB, and
  a load waits while such a file is downloaded again. Older versions of macOS replace
  a file that is only in iCloud with a placeholder. The app then starts with empty
  settings, as 2.1 does.
- The documents can be on a drive that isn't there. The app then says so instead of
  starting with empty settings. It can't tell an empty mount point apart from
  documents without data.
- Boxes that earlier versions use have to stay readable for them. Data in another
  format needs a box with another name.
