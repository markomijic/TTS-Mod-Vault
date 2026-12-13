# Verify every new backup before replacement

Keep [ZIP STORE](0003-streaming-backups.md) and supersede the separate
checksum pass. A same-size edit with a preserved modification time between
reads reproduced a CRC mismatch. The [writer](../../lib/src/backups/creation/backup_writer.dart)
now uses deferred STORE so the checksum covers the bytes actually written.
With `archive` 4.7.1, ordinary file streams can trigger a preliminary read.
Keep the data descriptor [regression test](../../test/backups/backup_writer_test.dart)
when changing the content adapter or upgrading the encoder.

Reopen the closed temporary archive and verify its structure and every
payload before replacement. Accept the [extra read](../performance.md) to
catch damage while the previous backup is still available. A failure prevents
publication and cleanup of source assets. Verification cannot guarantee a
point-in-time snapshot, physical durability or protection against later edits.
