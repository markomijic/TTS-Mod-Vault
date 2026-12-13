# Stream stored ZIP entries with precomputed checksums

[Verified streaming](0005-verified-backups.md) supersedes the two-pass
checksum strategy below. The STORE decision still applies.

Use ZIP STORE (method 0) for every new `.ttsmod` entry. The goal is to preserve
mod files. On the [benchmark fixture](../performance.md), compressing media
cost most of the original write time and even selective compression saved
little space. Keep older Deflate archives readable.

The previous writer read each source twice. Workers returned CRC-32 values
keyed by input index. One writer streamed the original bytes in order while
workers checksummed the next batch. This avoided holding batches of file
contents in memory at the cost of extra reads and a window for source changes.
Size and modification time checks could miss edits with identical metadata.

With `archive` 4.7.1 the previous writer used `_StoredStream.isCompressed`
to select the prepared entry path for STORE and supply a precomputed CRC.
