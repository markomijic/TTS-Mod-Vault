import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:archive/archive_io.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/state/backup/backup_state.dart'
    show BackupIsolateData, BackupProgressMessage;

const _batchBytes = 256 * 1024 * 1024;
const _batchFiles = 96;

typedef _Job = ({int index, String path, String name, FileStat stat});

// Workers return just the CRC. The writer streams each file
// separately, keeping whole-file buffers out of the isolate result.
Future<Map<int, int>> _checksums(List<_Job> jobs) => Isolate.run(() {
  final result = <int, int>{};
  final buffer = Uint8List(512 * 1024);
  for (final job in jobs) {
    final file = File(job.path).openSync();
    try {
      var crc = 0;
      var remaining = job.stat.size;
      while (remaining > 0) {
        final n = file.readIntoSync(buffer, 0,
            remaining < buffer.length ? remaining : buffer.length);
        if (n == 0) throw StateError('Short read: ${job.path}');
        crc = getCrc32(Uint8List.sublistView(buffer, 0, n), crc);
        remaining -= n;
      }
      result[job.index] = crc;
    } finally {
      file.closeSync();
    }
  }
  return result;
});

// The ZIP writer consumes these whole-file streams synchronously. Reuse
// one buffer instead of allocating a new Uint8List on every chunk.
class _BufferedOutput extends OutputFileStream {
  _BufferedOutput(FileHandle handle) : super.withFileHandle(handle);
  final _scratch = Uint8List(1024 * 1024);

  @override
  void writeStream(InputStream stream) {
    if (stream is! InputFileStream ||
        stream.position != 0 ||
        stream.length != stream.file.file.length) {
      super.writeStream(stream);
      return;
    }
    final handle = stream.file.file;
    handle.position = 0;
    while (stream.length > 0) {
      final n = handle.readInto(_scratch,
          stream.length < _scratch.length ? stream.length : _scratch.length);
      if (n <= 0) throw StateError('Short read while writing archive');
      writeBytes(_scratch, length: n);
      stream.skip(n);
    }
  }
}

class _StoredStream extends ArchiveFile {
  _StoredStream(_Job job, InputFileStream input, int crc)
      : super.stream(job.name, input) {
    crc32 = crc;
    compression = CompressionType.none;
    mode = job.stat.mode;
    lastModTime = job.stat.modified.millisecondsSinceEpoch ~/ 1000;
  }

  // Use archive 4.0.9's prepared-entry path with a precomputed CRC.
  @override
  bool get isCompressed => true;
}

void _writeStream(ZipFileEncoder encoder, _Job job, int crc) {
  void checkSource() {
    final now = File(job.path).statSync();
    if (now.type != FileSystemEntityType.file ||
        now.size != job.stat.size ||
        now.modified != job.stat.modified) {
      throw StateError('File changed: ${job.path}');
    }
  }
  checkSource();
  final input = InputFileStream(job.path);
  try {
    encoder.addArchiveFile(_StoredStream(job, input, crc));
  } finally {
    input.closeSync();
  }
  checkSource();
}

/// Use at most half the logical processors (rounded up), one worker per
/// 16 MiB of input, and never more workers than files.
int _workerCount(int files, int bytes) {
  const taskSize = 16 * 1024 * 1024;
  final cpuLimit = ((Platform.numberOfProcessors + 1) ~/ 2).clamp(1, 12);
  final workLimit = ((bytes + taskSize - 1) ~/ taskSize).clamp(1, files);
  return workLimit.clamp(1, cpuLimit);
}

List<_Job> _nextBatch(BackupIsolateData data, int start) {
  final jobs = <_Job>[];
  var bytes = 0;
  for (var i = start;
      i < data.filePaths.length && jobs.length < _batchFiles;
      i++) {
    final path = data.filePaths[i];
    final stat = File(path).statSync();
    if (stat.type != FileSystemEntityType.file) {
      throw FileSystemException('Missing backup source', path);
    }
    // A single oversized file streams on its own.
    if (jobs.isNotEmpty && bytes + stat.size > _batchBytes) break;
    final base = p.isWithin(data.savesPath, path)
        ? data.savesParentPath
        : data.modsParentPath;
    if (!p.isWithin(base, path)) {
      throw FileSystemException('Source outside backup root', path);
    }
    final name = p.posix.joinAll(p.split(p.relative(path, from: base)));
    jobs.add((index: i, path: path, name: name, stat: stat));
    bytes += stat.size;
  }
  return jobs;
}

Future<List<Map<int, int>>> _startChecksums(List<_Job> jobs) {
  final bytes = jobs.fold<int>(0, (sum, job) => sum + job.stat.size);
  final workers = _workerCount(jobs.length, bytes);
  final groups = List.generate(workers, (_) => <_Job>[]);
  final loads = List.filled(workers, 0);
  // Balance large files first without changing the order in the ZIP.
  final largestFirst = [...jobs]
    ..sort((a, b) => b.stat.size.compareTo(a.stat.size));
  for (final job in largestFirst) {
    var target = 0;
    for (var i = 1; i < workers; i++) {
      if (loads[i] < loads[target]) target = i;
    }
    groups[target].add(job);
    loads[target] += job.stat.size;
  }
  return Future.wait(groups.where((g) => g.isNotEmpty).map(_checksums));
}

Future<void> _writeBatches(ZipFileEncoder encoder, BackupIsolateData data) async {
  final total = data.filePaths.length;
  var written = 0;
  var pending = <_Job>[];
  final checksums = <int, int>{};

  void writePending() {
    for (final job in pending) {
      _writeStream(encoder, job, checksums[job.index]!);
      data.sendPort.send(BackupProgressMessage(++written, total));
    }
    checksums.clear();
  }

  // Only metadata and checksums are queued. Write the previous batch while
  // workers read the next one, then drain the last batch before closing.
  var scheduled = 0;
  while (scheduled < total) {
    final jobs = _nextBatch(data, scheduled);
    scheduled += jobs.length;
    final next = _startChecksums(jobs);
    try {
      writePending();
    } catch (error, stack) {
      try {
        await next;
      } catch (_) {
        // Preserve the original write failure while draining the workers.
      }
      Error.throwWithStackTrace(error, stack);
    }
    for (final group in await next) {
      checksums.addAll(group);
    }
    pending = jobs;
  }
  writePending();
}

/// Run outside the UI isolate. Keep the existing backup in place until the
/// entire replacement, including the ZIP central directory, has been closed.
Future<void> writeBackup(BackupIsolateData data) async {
  final target = File(data.targetBackupFilePath);
  await target.parent.create(recursive: true);
  final staging = await target.parent.createTemp('.ttsmod-');
  final temp = File(p.join(staging.path, 'backup.partial'));
  try {
    final handle = FileHandle(temp.path, mode: FileAccess.write);
    try {
      final encoder = ZipFileEncoder()..createWithStream(_BufferedOutput(handle));
      await _writeBatches(encoder, data);
      await encoder.close();
    } finally {
      // On write failure, close the handle without retrying a failed flush.
      if (handle.isOpen) await handle.close();
    }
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
