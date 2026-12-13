# Stream stored ZIP entries with precomputed checksums

Use ZIP STORE (method 0) for every new `.ttsmod` entry. The goal is to preserve
mod files. On the [benchmark fixture](../performance.md), compressing media
cost most of the original write time and even selective compression saved
little space. Keep older Deflate archives readable.

The [writer](../../lib/src/backups/creation/backup_writer.dart) reads each
source twice. Workers return CRC-32 values keyed by input index. One writer
streams the original bytes in order while workers checksum the next batch.
This avoids holding batches of file contents in memory at the cost of extra
reads and a window for source changes. Size and modification time checks
around the second read cannot detect all changes with identical metadata.

Keep `CompressionType.none` and the supplied CRC together. With `archive`
4.7.1, `_StoredStream.isCompressed` selects the prepared entry path even
for STORE. Recheck this contract, stream consumption and [archive contents](../testing.md)
when upgrading the encoder.
