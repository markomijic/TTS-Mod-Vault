import 'dart:io' show FileSystemException, HttpException;

import 'package:dio/dio.dart' show DioException, DioExceptionType;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

/// Why something failed, in a few words for the log.
String failureReason(Object error) {
  switch (error) {
    case DioException(:final response?):
      final code = response.statusCode;
      final meaning = switch (code) {
        401 || 403 => appText.accessDenied,
        404 || 410 => appText.notFound,
        429 => appText.tooManyRequests,
        final code? when code >= 500 => appText.serverError,
        _ => response.statusMessage ?? '',
      };
      return meaning.isEmpty
          ? appText.httpCode('$code')
          : appText.httpCodeMeaning('$code', meaning);
    case DioException(:final type, error: final cause):
      return switch (type) {
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout =>
          appText.serverTooSlow,
        DioExceptionType.connectionError => appText.serverUnreachable,
        DioExceptionType.badCertificate => appText.theServerIsNotTrusted,
        DioExceptionType.cancel => appText.statusCancelled,
        _ => cause == null ? appText.theDownloadFailed : failureReason(cause),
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
