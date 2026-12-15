import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';

// Windows pseudo-handle for this process. IO_COUNTERS contains six uint64s.
List<int> counters() {
  if (!Platform.isWindows) return [];
  final dll = DynamicLibrary.open('kernel32.dll');
  final p = calloc<Uint64>(6);
  final h = Pointer<Void>.fromAddress(-1);
  try {
    final times = dll
        .lookupFunction<
          Int32 Function(
            Pointer<Void>,
            Pointer<Uint64>,
            Pointer<Uint64>,
            Pointer<Uint64>,
            Pointer<Uint64>,
          ),
          int Function(
            Pointer<Void>,
            Pointer<Uint64>,
            Pointer<Uint64>,
            Pointer<Uint64>,
            Pointer<Uint64>,
          )
        >('GetProcessTimes');
    final io = dll
        .lookupFunction<
          Int32 Function(Pointer<Void>, Pointer<Uint64>),
          int Function(Pointer<Void>, Pointer<Uint64>)
        >('GetProcessIoCounters');
    if (times(h, p, p + 1, p + 2, p + 3) == 0) throw StateError('times');
    final cpu = p[2] + p[3];
    if (io(h, p) == 0) throw StateError('io');
    return [cpu, p[0], p[1], p[3], p[4]];
  } finally {
    calloc.free(p);
  }
}
