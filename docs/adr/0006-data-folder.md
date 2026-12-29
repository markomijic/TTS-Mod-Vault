# Keep the app's data in the system's hidden folder for apps

Versions before 2.2 kept settings, audio choices and caches in `TTS Mod Vault`
in the user's documents. That is a visible place, OneDrive or iCloud can take
its files away, and macOS asks for permission to read it. The app now uses
`TTS Mod Vault` in `%APPDATA%` on Windows, `~/Library/Application Support` on
macOS and `$XDG_DATA_HOME` or `~/.local/share` on Linux.

[The name is written out](../../lib/src/storage/usual_data_folder.dart). The
folders of `path_provider` take theirs from the company, product and bundle
names of the build, and those changed between 2.0 and 2.1.

[The first start](../../lib/src/storage/data_folder.dart) copies the Hive boxes,
flushes and compares them, and then gives them their names. `AppData` comes
last: once it's there, nothing is copied again. Until then no box may be opened,
because Hive would make an empty `AppData`. If the earlier folder can't be read,
or another version has it open, the app says so instead of starting empty. That
includes documents on a drive that isn't there. An empty mount point can't be told
apart from documents without earlier data.

The earlier folder stays as it was, for a return to 2.1. Changes made on either
side after the copy don't reach the other. The link cache of earlier versions
isn't copied, and clearing the Vault cache deletes it in the earlier folder.

Since 29 December 2026, one file of this version is there again: the
[URL cache](../../lib/src/library/loading/url_cache.dart), `modurlsv4.hive`. The user
chose the earlier place for it. It can take over 100 MB, and OneDrive or iCloud may sync it.
It has nothing that the library doesn't have, and the app works without it.
