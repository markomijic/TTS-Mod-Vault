import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Keep Dio's request encoding, status checks and response decoding in tests.
class FixtureAdapter implements HttpClientAdapter {
  FixtureAdapter(this.respond);

  final ResponseBody Function(RequestOptions, Uint8List) respond;
  final requests = <RequestOptions>[];
  bool closed = false;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final body = BytesBuilder();
    if (requestStream != null) {
      await requestStream.forEach(body.add);
    }
    return respond(options, body.takeBytes());
  }

  @override
  void close({bool force = false}) {
    closed = true;
  }
}
