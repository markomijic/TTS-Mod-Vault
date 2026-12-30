import 'dart:async' show unawaited;
import 'dart:io' show File, FileMode, HttpException, RandomAccessFile;
import 'dart:typed_data' show BytesBuilder, Uint8List;

import 'package:dio/dio.dart'
    show
        CancelToken,
        Dio,
        DioException,
        Headers,
        Options,
        Response,
        ResponseBody,
        ResponseType;
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:tts_mod_vault/src/downloads/download_rules.dart'
    show isRetryableDownloadError;

typedef OnFraction = void Function(double fraction);

/// Downloads [url] to [file] as in [_transfer]. Leaves no file if it fails.
Future<Headers> downloadToFile(
  Dio dio,
  String url,
  File file, {
  required CancelToken cancelToken,
  OnFraction? onProgress,
}) async {
  RandomAccessFile? output;
  try {
    final headers = await _transfer(
      dio,
      url,
      restart: () async {
        await output?.close();
        output = null;
        await file.parent.create(recursive: true);
        output = await file.open(mode: FileMode.write);
      },
      write: (data) => output!.writeFrom(data),
      cancelToken: cancelToken,
      onProgress: onProgress,
    );
    await output!.close();
    return headers;
  } catch (_) {
    try {
      await output?.close();
      if (await file.exists()) await file.delete();
    } catch (_) {
      // The first error says more.
    }
    rethrow;
  }
}

/// Downloads [url] to memory as in [_transfer].
Future<Uint8List> downloadToMemory(
  Dio dio,
  String url, {
  required CancelToken cancelToken,
  OnFraction? onProgress,
}) async {
  final output = BytesBuilder(copy: false);
  await _transfer(
    dio,
    url,
    restart: () async => output.clear(),
    write: (data) async => output.add(data),
    cancelToken: cancelToken,
    onProgress: onProgress,
  );
  return output.takeBytes();
}

/// Seconds before each new attempt. After the last one, the failure is final.
const _pauses = [0.5, 1.0];

/// The same with a part to continue from, which can be hours of work. Enough
/// for a router to start again.
const _pausesWithPart = [1.0, 2.0, 5.0, 15.0, 30.0];

/// Shorter in tests.
@visibleForTesting
Duration pauseUnit = const Duration(seconds: 1);

/// Runs [action] again after timeouts, lost connections and server errors, with
/// [pauses] in between. They start from the first one again if the action
/// [gotFurther].
Future<T> withRetries<T>(
  Future<T> Function() action, {
  required CancelToken cancelToken,
  List<double> Function()? pauses,
  bool Function()? gotFurther,
}) async {
  for (var failures = 0;; failures++) {
    try {
      return await action();
    } on DioException catch (error) {
      if (cancelToken.isCancelled) throw cancelToken.cancelError!;
      if (!isRetryableDownloadError(error)) rethrow;
      if (gotFurther?.call() == true) failures = 0;
      final left = pauses?.call() ?? _pauses;
      if (failures >= left.length) rethrow;
      await Future.any<void>([
        Future.delayed(pauseUnit * left[failures]),
        cancelToken.whenCancel.then<void>((_) {}),
      ]);
      if (cancelToken.isCancelled) throw cancelToken.cancelError!;
    }
  }
}

/// Continues where a lost connection stopped, if the server can do that and
/// still has the same file. Otherwise starts over. There is no limit for the
/// total time, and failures only count while no new data arrives.
Future<Headers> _transfer(
  Dio dio,
  String url, {
  required Future<void> Function() restart,
  required Future<void> Function(List<int> data) write,
  required CancelToken cancelToken,
  OnFraction? onProgress,
}) async {
  var received = 0;
  var furthest = 0;
  int? total;
  _Version? version;
  // Set once the server doesn't continue. From then on each failure counts, or
  // the file could start over again and again.
  var canContinue = true;
  // Then the attempts begin again, once. An outage before that can have used
  // more than there are without a part.
  var isNewStart = false;

  bool hasPart() => canContinue && version != null && received > 0;

  Future<Headers> attempt() async {
    // Ends the connection when the attempt ends early for any reason.
    final attemptToken = CancelToken();
    if (cancelToken.isCancelled) throw cancelToken.cancelError!;
    unawaited(cancelToken.whenCancel
        .then((_) => attemptToken.cancel('Download cancelled by user')));
    var finished = false;
    try {
      final wanted = hasPart() ? version : null;
      final response = await _request(dio, url, attemptToken,
          from: received, version: wanted);
      if (wanted != null) {
        if (_continues(response, wanted, received, total)) {
          total ??= _Range.of(response)!.total;
        } else {
          canContinue = false;
          isNewStart = true;
        }
      }
      if (wanted == null || !canContinue) {
        if (wanted != null && response.statusCode != 200) {
          // Not the file, so ask again without a range.
          received = 0;
          version = null;
          throw DioException(
            requestOptions: response.requestOptions,
            error: const HttpException('The server sent another part'),
          );
        }
        await restart();
        received = 0;
        total = _isEncoded(response.headers)
            ? null
            : int.tryParse(_first(response.headers, 'content-length') ?? '');
        version = _Version.of(response.headers);
      }

      // Lost connections arrive here without the request. Errors while writing
      // stay as they are, because another attempt wouldn't help.
      final stream = response.data!.stream.handleError(
        (Object error) => throw DioException(
            requestOptions: response.requestOptions, error: error),
        test: (error) => error is! DioException,
      );
      await for (final data in stream) {
        await write(data);
        received += data.length;
        final all = total;
        if (all != null && all > 0) onProgress?.call(received / all);
      }
      if (total != null && received != total) {
        throw DioException(
          requestOptions: response.requestOptions,
          error: const HttpException('The file is not complete'),
        );
      }
      finished = true;
      return response.headers;
    } finally {
      if (!finished && !attemptToken.isCancelled) attemptToken.cancel();
    }
  }

  return withRetries(
    attempt,
    cancelToken: cancelToken,
    pauses: () => hasPart() ? _pausesWithPart : _pauses,
    gotFurther: () {
      final isFurther = isNewStart || hasPart() && received > furthest;
      isNewStart = false;
      if (received > furthest) furthest = received;
      return isFurther;
    },
  );
}

Future<Response<ResponseBody>> _request(
  Dio dio,
  String url,
  CancelToken cancelToken, {
  required int from,
  _Version? version,
}) =>
    dio.get<ResponseBody>(
      url,
      cancelToken: cancelToken,
      options: Options(
        responseType: ResponseType.stream,
        // The longest pause between two parts, not a limit for the whole file.
        receiveTimeout: const Duration(seconds: 60),
        headers: version == null
            ? null
            : {
                'Range': 'bytes=$from-',
                'If-Range': version.validator,
                // The parts have to fit together.
                'Accept-Encoding': 'identity',
              },
        validateStatus: (status) =>
            status != null &&
            (status >= 200 && status < 300 || version != null && status == 416),
      ),
    );

/// Whether [response] is the rest of the same file from [from] on.
bool _continues(
    Response<ResponseBody> response, _Version version, int from, int? total) {
  final range = _Range.of(response);
  final now = _Version.of(response.headers);
  return response.statusCode == 206 &&
      range != null &&
      range.start == from &&
      (total == null || range.total == null || range.total == total) &&
      // The answer has to repeat the validator. If it doesn't, the size counts.
      (now == null ? total != null && range.total == total
          : now.validator == version.validator) &&
      !_isEncoded(response.headers);
}

String? _first(Headers headers, String name) => headers[name]?.firstOrNull;

bool _isEncoded(Headers headers) =>
    !const {null, '', 'identity'}.contains(_first(headers, 'content-encoding'));

/// Tells versions of a file on the server apart.
class _Version {
  const _Version(this.validator);

  final String validator;

  /// Null if a later answer couldn't be compared, or if it has other bytes than
  /// the file because it was compressed.
  static _Version? of(Headers headers) {
    if (_isEncoded(headers)) return null;
    final tag = _first(headers, 'etag');
    // A weak tag doesn't promise the same bytes.
    if (tag != null && tag.startsWith('"')) return _Version(tag);
    final modified = _first(headers, 'last-modified');
    return modified == null ? null : _Version(modified);
  }
}

class _Range {
  const _Range(this.start, this.total);

  final int start;
  final int? total;

  static final _pattern = RegExp(r'^bytes (\d+)-\d+/(\d+|\*)$');

  static _Range? of(Response<ResponseBody> response) {
    final match =
        _pattern.firstMatch(_first(response.headers, 'content-range') ?? '');
    return match == null
        ? null
        : _Range(int.parse(match[1]!), int.tryParse(match[2]!));
  }
}
