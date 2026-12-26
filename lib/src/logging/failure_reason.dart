import 'dart:io' show FileSystemException, HttpException;

import 'package:dio/dio.dart' show DioException, DioExceptionType;

/// Why something failed, in a few words for the log.
String failureReason(Object error) {
  switch (error) {
    case DioException(:final response?):
      final code = response.statusCode;
      final meaning = switch (code) {
        401 || 403 => 'access denied',
        404 || 410 => 'not found',
        429 => 'too many requests',
        final code? when code >= 500 => 'server error',
        _ => response.statusMessage ?? '',
      };
      return meaning.isEmpty ? 'HTTP $code' : 'HTTP $code, $meaning';
    case DioException(:final type, error: final cause):
      return switch (type) {
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout =>
          'the server took too long to answer',
        DioExceptionType.connectionError => 'could not connect to the server',
        DioExceptionType.badCertificate => 'the server is not trusted',
        DioExceptionType.cancel => 'cancelled',
        _ => cause == null ? 'the download failed' : failureReason(cause),
      };
    case FileSystemException(:final message, :final osError, :final path):
      final reason = osError?.message ?? '';
      return [
        reason.isEmpty ? message : reason,
        if (path != null && path.isNotEmpty) '($path)',
      ].join(' ');
    case HttpException(:final message) || FormatException(:final message):
      return message;
    default:
      return '$error'.replaceFirst(RegExp(r'^(Exception|Bad state): '), '');
  }
}
