import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/downloads/transfer.dart';

void main() {
  const content = '0123456789abcdefghijklmnopqrstuvwxyz';
  late Directory root;
  late File file;
  late HttpServer server;
  late Dio dio;
  late CancelToken token;

  /// The Range header of each request, or null.
  late List<String?> ranges;
  late FutureOr<void> Function(HttpRequest request, int? from) answer;

  setUp(() async {
    pauseUnit = const Duration(milliseconds: 10);
    root = await Directory.systemTemp.createTemp('vault-transfer-');
    file = File(p.join(root.path, 'asset_temp'));
    ranges = [];
    token = CancelToken();
    dio = Dio();
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      final range = request.headers.value('range');
      ranges.add(range);
      await answer(
          request,
          range == null
              ? null
              : int.parse(range.substring('bytes='.length, range.length - 1)));
    });
    addTearDown(() async {
      dio.close(force: true);
      await server.close(force: true);
      await root.delete(recursive: true);
    });
  });

  /// Sends [body], or only its first [count] bytes before the connection breaks.
  Future<void> send(HttpRequest request, String body,
      {int? count,
      int status = 200,
      Map<String, String> headers = const {}}) async {
    final socket = await request.response.detachSocket(writeHeaders: false);
    socket.write([
      'HTTP/1.1 $status Answer',
      'content-length: ${body.length}',
      'connection: close',
      for (final header in headers.entries) '${header.key}: ${header.value}',
      '',
      body.substring(0, count),
    ].join('\r\n'));
    await socket.flush();
    await socket.close();
  }

  Future<void> rest(HttpRequest request, int from,
          {int? count, String of = content, String tag = '"1"'}) =>
      send(request, of.substring(from), count: count, status: 206, headers: {
        'etag': tag,
        'content-range': 'bytes $from-${of.length - 1}/${of.length}',
      });

  Future<void> download() => downloadToFile(
      dio, 'http://127.0.0.1:${server.port}/a', file,
      cancelToken: token);

  test('continues after each lost connection, however many there are',
      () async {
    final conditions = <String?>[];
    answer = (request, from) {
      conditions.add(request.headers.value('if-range'));
      return from == null
          ? send(request, content, count: 6, headers: {'etag': '"1"'})
          : rest(request, from, count: from < 30 ? 6 : null);
    };
    await download();
    expect(await file.readAsString(), content);
    expect(ranges, [
      null,
      for (final from in [6, 12, 18, 24, 30]) 'bytes=$from-'
    ]);
    expect(conditions.skip(1), everyElement('"1"'));
  });

  test('the date is enough to continue', () async {
    const date = 'Sat, 26 Dec 2026 10:00:00 GMT';
    answer = (request, from) => from == null
        ? send(request, content, count: 6, headers: {'last-modified': date})
        : send(request, content.substring(from), status: 206, headers: {
            'last-modified': date,
            'content-range': 'bytes $from-35/36',
          });
    await download();
    expect(await file.readAsString(), content);
    expect(ranges, [null, 'bytes=6-']);
  });

  test('gives up after a while without new data', () async {
    answer = (request, from) => from == null
        ? send(request, content, count: 6, headers: {'etag': '"1"'})
        : rest(request, from, count: 0);
    await expectLater(download(), throwsA(isA<DioException>()));
    expect(ranges, [null, ...List.filled(5, 'bytes=6-')]);
    expect(await file.exists(), isFalse);
  });

  test('a server that starts over each time does not go on forever', () async {
    // Each attempt gets further than the one before.
    answer = (request, _) => send(request, content,
        count: 5 + ranges.length, headers: {'etag': '"1"'});
    await expectLater(download(), throwsA(isA<DioException>()));
    expect(ranges, hasLength(4));
    expect(await file.exists(), isFalse);
  });

  test('without a tag or date it starts over', () async {
    answer = (request, _) =>
        send(request, content, count: ranges.length < 3 ? 20 : null);
    await download();
    expect(await file.readAsString(), content);
    expect(ranges, [null, null, null]);
  });

  test('a weak tag is not enough to continue', () async {
    answer = (request, _) => send(request, content,
        count: ranges.length < 2 ? 20 : null, headers: {'etag': 'W/"1"'});
    await download();
    expect(await file.readAsString(), content);
    expect(ranges, [null, null]);
  });

  group('a file that changed on the server is downloaded from the start', () {
    const other = 'ANOTHER FILE WITH OTHER CONTENT';

    test('with a new answer', () async {
      answer = (request, from) => from == null
          ? send(request, content, count: 20, headers: {'etag': '"1"'})
          : send(request, other, headers: {'etag': '"2"'});
      await download();
      expect(await file.readAsString(), other);
    });

    for (final (name, tag, total) in [
      ('another tag', '"2"', content),
      ('another size', '"1"', '${content}more'),
    ]) {
      test('with a part that has $name', () async {
        answer = (request, from) => from != null
            ? rest(request, from, of: total, tag: tag)
            : ranges.length == 1
                ? send(request, content, count: 20, headers: {'etag': '"1"'})
                : send(request, other, headers: {'etag': '"2"'});
        await download();
        expect(await file.readAsString(), other);
        expect(ranges, [null, 'bytes=20-', null]);
      });
    }

    for (final status in [416, 200]) {
      test('after an outage, with HTTP $status', () async {
        var starts = 0;
        answer = (request, from) async {
          if (ranges.length == 1) {
            return send(request, content, count: 20, headers: {'etag': '"1"'});
          }
          if (ranges.length < 5) {
            return (await request.response.detachSocket(writeHeaders: false))
                .destroy();
          }
          if (from != null && status == 416) {
            return send(request, '', status: 416);
          }
          // The connection can break here too.
          return send(request, other,
              count: starts++ == 0 ? 3 : null, headers: {'etag': '"2"'});
        };
        await download();
        expect(await file.readAsString(), other);
      });
    }

    test('with no such part', () async {
      answer = (request, from) => from != null
          ? send(request, '', status: 416)
          : ranges.length == 1
              ? send(request, content, count: 20, headers: {'etag': '"1"'})
              : send(request, 'short');
      await download();
      expect(await file.readAsString(), 'short');
    });
  });

  test('compressed files start over, and arrive unpacked', () async {
    final text = content * 50;
    answer = (request, from) async {
      final packed = gzip.encode(utf8.encode(text));
      final socket = await request.response.detachSocket(writeHeaders: false);
      socket.write('HTTP/1.1 200 OK\r\ncontent-length: ${packed.length}\r\n'
          'content-encoding: gzip\r\netag: "1"\r\nconnection: close\r\n\r\n');
      socket.add(ranges.length < 2 ? packed.sublist(0, 30) : packed);
      await socket.flush();
      await socket.close();
    };
    await download();
    expect(await file.readAsString(), text);
    expect(ranges, [null, null]);
  });

  test('missing files and other clear answers are not tried again', () async {
    answer = (request, _) => send(request, 'gone', status: 404);
    await expectLater(download(), throwsA(isA<DioException>()));
    expect(ranges, hasLength(1));
    expect(await file.exists(), isFalse);
  });

  test('a part without a tag needs the same size', () async {
    for (final (total, isSame) in [('36', true), ('*', false)]) {
      ranges.clear();
      answer = (request, from) => from != null
          ? send(request, content.substring(from),
              status: 206, headers: {'content-range': 'bytes $from-35/$total'})
          : send(request, content,
              count: ranges.length == 1 ? 6 : null, headers: {'etag': '"1"'});
      await download();
      expect(await file.readAsString(), content);
      expect(ranges, [null, 'bytes=6-', if (!isSame) null]);
    }
  });

  test('Cancel between two attempts counts as cancelled', () async {
    pauseUnit = const Duration(minutes: 1);
    answer = (request, _) => send(request, content, count: 6);
    final running = expectLater(
        download(),
        throwsA(isA<DioException>()
            .having((e) => e.type, 'type', DioExceptionType.cancel)));
    await Future<void>.delayed(const Duration(milliseconds: 200));
    token.cancel();
    await running;
    expect(ranges, hasLength(1));
    expect(await file.exists(), isFalse);
  });

  test('Cancel stops in the middle and removes the file', () async {
    final sent = Completer<void>();
    answer = (request, _) async {
      request.response.bufferOutput = false;
      request.response.contentLength = 10;
      request.response.write('01234');
      await request.response.flush();
      if (!sent.isCompleted) sent.complete();
    };
    final running = expectLater(
        download(),
        throwsA(isA<DioException>()
            .having((e) => e.type, 'type', DioExceptionType.cancel)));
    await sent.future;
    token.cancel();
    await running;
    expect(await file.exists(), isFalse);
    expect(ranges, hasLength(1));
  });

  test('also continues in memory', () async {
    answer = (request, from) => from == null
        ? send(request, content, count: 6, headers: {'etag': '"1"'})
        : rest(request, from);
    final fractions = <double>[];
    final bytes = await downloadToMemory(
        dio, 'http://127.0.0.1:${server.port}/a',
        cancelToken: token, onProgress: fractions.add);
    expect(utf8.decode(bytes), content);
    expect(fractions.last, 1);
    expect(fractions, orderedEquals([...fractions]..sort()));
  });
}
