# Keep audio choices independent of cache lifetime

Clearing cached metadata or excluding a folder should preserve the user's audio override. Store that choice with application preferences under the entry kind and canonical JSON path, since equal filename stems can identify unrelated entries. Bind legacy stem-only choices only when unique and protect newer choices on migration retries.

A move can change identity. Verify preference handling explicitly when changing rename, move or deletion behavior. See the [storage tests](../../test/storage/storage_audio_test.dart) and [identity tests](../../test/library/library_identity_test.dart).
