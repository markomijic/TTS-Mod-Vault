import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive_io.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/backups/creation/backup_target.dart'
    show isPathTaken;
import 'package:tts_mod_vault/src/backups/backup_state.dart'
    show BackupIsolateData, BackupProgressMessage, BackupStatusEnum;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

typedef _Job = ({String path, String name, FileStat stat});

/// The name of the file at [path] in a backup, or null outside of both folders.
String? nameInBackup(
  String path, {
  required String savesPath,
  required String savesParentPath,
  required String modsParentPath,
}) {
  final base = p.isWithin(savesPath, path) ? savesParentPath : modsParentPath;
  if (!p.isWithin(base, path)) return null;
  return p.posix.joinAll(p.split(p.relative(path, from: base)));
}

_Job _planEntry(BackupIsolateData data, String path) {
  final stat = File(path).statSync();
  if (stat.type != FileSystemEntityType.file) {
    throw FileSystemException(appText.missingBackupSource, path);
  }
  final name = nameInBackup(
    path,
    savesPath: data.savesPath,
    savesParentPath: data.savesParentPath,
    modsParentPath: data.modsParentPath,
  );
  if (name == null) {
    throw FileSystemException(appText.sourceOutsideBackupRoot, path);
  }
  return (path: path, name: name, stat: stat);
}

// archive 4.7.1 precomputes the CRC for ordinary file streams. This content
// type selects deferred STORE so the CRC covers exactly the chunks written.
class _DeferredContent extends FileContent {
  _DeferredContent(this.input);

  final InputFileStream input;

  @override
  int get length => input.length;

  @override
  InputStream getStream({bool decompress = true}) => input;

  @override
  void write(OutputStream output) => output.writeStream(input);

  @override
  Future<void> close() => input.close();

  @override
  void closeSync() => input.closeSync();
}

void _writeStream(ZipFileEncoder encoder, _Job job) {
  void checkSource() {
    final now = File(job.path).statSync();
    if (now.type != FileSystemEntityType.file ||
        now.size != job.stat.size ||
        now.modified != job.stat.modified) {
      throw StateError(appText.fileChanged(job.path));
    }
  }

  checkSource();
  final input = InputFileStream(job.path);
  try {
    encoder.addArchiveFile(
      ArchiveFile.file(job.name, job.stat.size, _DeferredContent(input))
        ..compression = CompressionType.none
        ..mode = job.stat.mode
        ..lastModTime = job.stat.modified.millisecondsSinceEpoch ~/ 1000,
    );
  } finally {
    input.closeSync();
  }
  checkSource();
}

void _verify(File archive, List<_Job> plan, void Function(int) onProgress) {
  final input = InputFileStream(archive.path);
  try {
    final decoder = ZipDecoder();
    final entries = decoder.decodeStream(input, throwOnError: true);
    // The decoder can collapse duplicate names. Check the directory too.
    if (entries.length != plan.length ||
        decoder.directory.fileHeaders.length != plan.length) {
      throw FormatException(appText.unexpectedBackupEntryCount);
    }
    final buffer = Uint8List(1024 * 1024);
    for (final (index, entry) in entries.indexed) {
      final expected = plan[index];
      if (!entry.isFile ||
          entry.name != expected.name ||
          entry.size != expected.stat.size ||
          entry.compression != CompressionType.none) {
        throw FormatException(appText.unexpectedBackupEntryFor(expected.name));
      }

      // STORE payloads can be checked directly without materializing a file.
      final content = entry.rawContent!.getStream(decompress: false);
      if (content.length != entry.size) {
        throw FormatException(appText.incorrectSizeFor(entry.name));
      }
      var remaining = entry.size;
      var crc = 0;
      while (remaining > 0) {
        final count = remaining < buffer.length ? remaining : buffer.length;
        final n = content.readInto(buffer, 0, count);
        if (n <= 0) throw FormatException(appText.shortReadFor(entry.name));
        crc = getCrc32(Uint8List.sublistView(buffer, 0, n), crc);
        remaining -= n;
      }
      if (crc != entry.crc32) {
        throw FormatException(appText.checksumMismatchFor(entry.name));
      }
      onProgress(index + 1);
    }
  } finally {
    input.closeSync();
  }
}

/// Run outside the UI isolate. Keep the existing backup in place until the
/// entire replacement, including the ZIP central directory, has been closed and verified.
Future<void> writeBackup(BackupIsolateData data) async {
  final plan = [for (final path in data.filePaths) _planEntry(data, path)];
  final target = File(data.targetBackupFilePath);
  Future<void> checkTarget() async {
    if (!await isPathTaken(target.path)) return;
    if (!data.replaceExisting) {
      throw FileSystemException(appText.aFileAlreadyExists, target.path);
    }
    final expected = data.replaceOnly;
    if (expected == null) return;
    final now = await target.stat();
    if (now.modified != expected.modified || now.size != expected.size) {
      throw FileSystemException(appText.theExistingBackupChanged, target.path);
    }
  }

  await checkTarget();
  await target.parent.create(recursive: true);
  final staging = await target.parent.createTemp('.ttsmod-');
  final temp = File(p.join(staging.path, 'backup.partial'));
  try {
    final handle = FileHandle(temp.path, mode: FileAccess.write);
    try {
      final encoder = ZipFileEncoder()
        ..createWithStream(OutputFileStream.withFileHandle(handle));
      for (final (index, job) in plan.indexed) {
        _writeStream(encoder, job);
        data.sendPort.send(
          BackupProgressMessage(
            BackupStatusEnum.backingUp,
            index + 1,
            plan.length,
          ),
        );
      }
      await encoder.close();
    } finally {
      // On write failure, close the handle without retrying a failed flush.
      if (handle.isOpen) await handle.close();
    }
    void reportVerified(int count) => data.sendPort.send(
      BackupProgressMessage(BackupStatusEnum.verifying, count, plan.length),
    );

    reportVerified(0);
    _verify(temp, plan, reportVerified);
    // It can have appeared or changed while the backup was written.
    await checkTarget();
    await temp.rename(target.path);
  } finally {
    try {
      if (await temp.exists()) await temp.delete();
      await staging.delete();
    } on FileSystemException {
      // A cleanup error must not mask a write failure or a completed rename.
    }
  }
}
