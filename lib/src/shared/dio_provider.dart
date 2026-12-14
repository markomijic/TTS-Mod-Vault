import 'package:dio/dio.dart' show BaseOptions, Dio;
import 'package:hooks_riverpod/hooks_riverpod.dart' show Provider;

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(connectTimeout: const Duration(seconds: 15)));
  ref.onDispose(() => dio.close(force: true));
  return dio;
});
