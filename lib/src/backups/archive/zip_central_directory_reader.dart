import 'dart:convert' show utf8;
import 'dart:io' show File, RandomAccessFile;
import 'dart:math' show min;
import 'dart:typed_data' show ByteData, Endian, Uint8List;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

/// [size] is that of the unpacked file, in bytes.
typedef ZipEntry = ({String name, int size});

/// Reads only the central directory from a ZIP file to extract filenames
/// without reading the entire file into memory or spawning external processes.
///
/// ZIP format reference: https://pkware.cachefly.net/webdocs/casestudies/APPNOTE.TXT
class ZipCentralDirectoryReader {
  static const int _eocdSignature = 0x06054b50;
  static const int _centralDirSignature = 0x02014b50;
  static const int _zip64EocdLocatorSignature = 0x07064b50;
  static const int _zip64EocdSignature = 0x06064b50;

  /// EOCD is 22 bytes minimum; max zip comment is 65535 bytes.
  static const int _eocdMinSize = 22;
  static const int _eocdMaxSearchSize = 22 + 65535;

  /// Returns the list of file entry names from the zip central directory.
  /// Does NOT read file data — only the structural metadata at the end of
  /// the file.
  static Future<List<String>> readFileNames(String zipPath) async {
    final directory = await _read(zipPath);
    return [for (final entry in directory?.entries ?? const []) entry.name];
  }

  /// Like [readFileNames] with the sizes. Throws a [FormatException] when the
  /// file isn't a ZIP or its list of files is damaged.
  static Future<List<ZipEntry>> readEntries(String zipPath) async {
    final directory = await _read(zipPath);
    if (directory == null) throw FormatException(appText.notAZipFile);
    if (directory.entries.length != directory.expected) {
      throw FormatException(appText.zipListDamaged);
    }
    return directory.entries;
  }

  /// Null when it isn't a ZIP.
  static Future<_Directory?> _read(String zipPath) async {
    final file = File(zipPath);
    final fileLength = await file.length();

    if (fileLength < _eocdMinSize) {
      return null; // Too small to be a valid zip
    }

    final raf = await file.open();
    try {
      return await _readDirectory(raf, fileLength);
    } finally {
      await raf.close();
    }
  }

  static Future<_Directory?> _readDirectory(
    RandomAccessFile raf,
    int fileLength,
  ) async {
    // Step 1: Find the End of Central Directory record
    final eocd = await _findEOCD(raf, fileLength);
    if (eocd == null) return null;

    int centralDirOffset = eocd.centralDirOffset;
    int centralDirSize = eocd.centralDirSize;
    int totalEntries = eocd.totalEntries;

    // Step 2: Handle ZIP64 if needed (values at their 32-bit max)
    if (centralDirOffset == 0xFFFFFFFF ||
        centralDirSize == 0xFFFFFFFF ||
        totalEntries == 0xFFFF) {
      final zip64 = await _readZip64EOCD(raf, eocd.eocdPosition);
      if (zip64 != null) {
        centralDirOffset = zip64.centralDirOffset;
        centralDirSize = zip64.centralDirSize;
        totalEntries = zip64.totalEntries;
      }
    }

    // Step 3: Read the entire central directory in one I/O operation
    await raf.setPosition(centralDirOffset);
    final centralDirBytes = await raf.read(centralDirSize);

    // Step 4: Parse central directory entries to extract names and sizes
    return (
      entries: _parseCentralDirectory(centralDirBytes),
      expected: totalEntries,
    );
  }

  static Future<_EOCDInfo?> _findEOCD(
    RandomAccessFile raf,
    int fileLength,
  ) async {
    // Search backwards from end of file for the EOCD signature.
    final searchSize =
        fileLength < _eocdMaxSearchSize ? fileLength : _eocdMaxSearchSize;

    final startPos = fileLength - searchSize;
    await raf.setPosition(startPos);
    final bytes = await raf.read(searchSize);
    final byteData = ByteData.sublistView(bytes);

    // Scan backwards for signature 0x06054b50
    for (int i = bytes.length - _eocdMinSize; i >= 0; i--) {
      if (byteData.getUint32(i, Endian.little) == _eocdSignature) {
        // Validate: comment length should match remaining bytes
        final commentLength = byteData.getUint16(i + 20, Endian.little);
        if (i + _eocdMinSize + commentLength == bytes.length) {
          return _EOCDInfo(
            totalEntries: byteData.getUint16(i + 10, Endian.little),
            centralDirSize: byteData.getUint32(i + 12, Endian.little),
            centralDirOffset: byteData.getUint32(i + 16, Endian.little),
            eocdPosition: startPos + i,
          );
        }
      }
    }
    return null;
  }

  static Future<_Zip64EOCDInfo?> _readZip64EOCD(
    RandomAccessFile raf,
    int eocdPosition,
  ) async {
    // ZIP64 EOCD Locator is 20 bytes, immediately before the EOCD
    if (eocdPosition < 20) return null;

    await raf.setPosition(eocdPosition - 20);
    final locatorBytes = await raf.read(20);
    final locatorData = ByteData.sublistView(locatorBytes);

    if (locatorData.getUint32(0, Endian.little) != _zip64EocdLocatorSignature) {
      return null;
    }

    final zip64EocdOffset = locatorData.getUint64(8, Endian.little);

    // Read ZIP64 EOCD record (56 bytes minimum)
    await raf.setPosition(zip64EocdOffset);
    final eocd64Bytes = await raf.read(56);
    final eocd64Data = ByteData.sublistView(eocd64Bytes);

    if (eocd64Data.getUint32(0, Endian.little) != _zip64EocdSignature) {
      return null;
    }

    return _Zip64EOCDInfo(
      totalEntries: eocd64Data.getUint64(32, Endian.little),
      centralDirSize: eocd64Data.getUint64(40, Endian.little),
      centralDirOffset: eocd64Data.getUint64(48, Endian.little),
    );
  }

  static List<ZipEntry> _parseCentralDirectory(Uint8List bytes) {
    final entries = <ZipEntry>[];
    int offset = 0;
    final byteData = ByteData.sublistView(bytes);

    while (offset + 46 <= bytes.length) {
      // Verify central directory entry signature
      if (byteData.getUint32(offset, Endian.little) != _centralDirSignature) {
        break;
      }

      final fileNameLength = byteData.getUint16(offset + 28, Endian.little);
      final extraFieldLength = byteData.getUint16(offset + 30, Endian.little);
      final commentLength = byteData.getUint16(offset + 32, Endian.little);

      // Extract filename
      if (offset + 46 + fileNameLength <= bytes.length) {
        final nameBytes =
            bytes.sublist(offset + 46, offset + 46 + fileNameLength);
        final extraStart = offset + 46 + fileNameLength;
        entries.add((
          // Normalize backslashes to forward slashes
          name: _decodeName(nameBytes).replaceAll('\\', '/'),
          size: _unpackedSize(
            byteData,
            byteData.getUint32(offset + 24, Endian.little),
            extraStart,
            min(extraStart + extraFieldLength, bytes.length),
          ),
        ));
      }

      // Move to next entry
      offset += 46 + fileNameLength + extraFieldLength + commentLength;
    }

    return entries;
  }

  static String _decodeName(Uint8List bytes) {
    try {
      return utf8.decode(bytes);
    } on FormatException {
      return String.fromCharCodes(bytes);
    }
  }

  /// ZIP64 keeps a size of 4 GB or more as the first value of its extra field.
  static int _unpackedSize(ByteData data, int size, int start, int end) {
    if (size != 0xFFFFFFFF) return size;
    var field = start;
    while (field + 4 <= end) {
      final id = data.getUint16(field, Endian.little);
      final length = data.getUint16(field + 2, Endian.little);
      if (id == 0x0001 && length >= 8 && field + 12 <= end) {
        return data.getUint64(field + 4, Endian.little);
      }
      field += 4 + length;
    }
    return size;
  }
}

typedef _Directory = ({List<ZipEntry> entries, int expected});

class _EOCDInfo {
  final int totalEntries;
  final int centralDirSize;
  final int centralDirOffset;
  final int eocdPosition;

  _EOCDInfo({
    required this.totalEntries,
    required this.centralDirSize,
    required this.centralDirOffset,
    required this.eocdPosition,
  });
}

class _Zip64EOCDInfo {
  final int totalEntries;
  final int centralDirSize;
  final int centralDirOffset;

  _Zip64EOCDInfo({
    required this.totalEntries,
    required this.centralDirSize,
    required this.centralDirOffset,
  });
}
