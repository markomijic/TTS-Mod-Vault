# Separate backup matching from restore destination selection

Existing archives use filename conventions that allow several entries to match one file. Keep deterministic matches for browsing and status, but supply a matching JSON destination only for an unambiguous association. Picking the first matching entry could overwrite a different game during import.

See the [catalog tests](../../test/backups/backup_catalog_test.dart) and [restore tests](../../test/backups/restore_test.dart).
