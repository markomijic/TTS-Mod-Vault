import 'dart:io' show HttpException, RedirectException, SocketException, TlsException;

import 'package:dio/dio.dart' show DioException, DioExceptionType;
import 'package:tts_mod_vault/src/assets/asset_name.dart'
    show newSteamUserContentUrl;

/// What a check says about a URL.
enum UrlStatus {
  live,

  /// The server answered that there is no such file.
  invalid,

  /// The server couldn't answer now, so the file may well exist.
  unknown,
}

UrlStatus urlStatusOf(int? statusCode, {required bool isHtml}) {
  if (statusCode == null ||
      statusCode >= 500 ||
      const {408, 425, 429}.contains(statusCode)) {
    return UrlStatus.unknown;
  }
  // Steam also answers with a web page and status 200 if a file is gone.
  return statusCode < 400 && !isHtml ? UrlStatus.live : UrlStatus.invalid;
}

/// Whether another attempt can help: timeouts, lost connections, also in the
/// middle of a file, and server errors.
bool isRetryableDownloadError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout ||
          DioExceptionType.receiveTimeout ||
          DioExceptionType.connectionError:
      return true;
    case DioExceptionType.badResponse:
      final code = error.response?.statusCode;
      return code != null && code >= 500 && code < 600;
    case DioExceptionType.unknown:
      final cause = error.error;
      return cause is! RedirectException &&
          (cause is HttpException ||
              cause is SocketException ||
              cause is TlsException);
    default:
      return false;
  }
}

/// Steam needs a / at the end, but some mods have links without it.
/// Null if [url] isn't such a link.
String? steamUrlWithSlash(String url) =>
    url.startsWith(newSteamUserContentUrl) && !url.endsWith('/')
        ? '$url/'
        : null;

/// Whether [url] is on one of the [excluded] domains or below it. An entry
/// without a dot, such as "imgur", stands for any domain with that part.
bool isExcludedDomain(String url, Iterable<String> excluded) {
  final host = _hostOf(url);
  if (host.isEmpty) return false;
  return excluded.map(_hostOf).any((domain) {
    if (domain.isEmpty) return false;
    if (!domain.contains('.')) return host.split('.').contains(domain);
    return host == domain || host.endsWith('.$domain');
  });
}

/// Also takes links without http:// and entries such as "*.example.com".
String _hostOf(String text) {
  var url = text.trim().toLowerCase();
  if (!url.startsWith(RegExp('[a-z][a-z0-9+.-]*://'))) url = 'https://$url';
  final host = Uri.tryParse(url)?.host ?? '';
  return host.replaceFirst(RegExp(r'^(\*|%2a)?\.'), '');
}

final _htmlTag = RegExp(r'<html[\s>]');

/// Whether a file that starts with [header] is a web page, such as an error or
/// a login page. [contentType] alone doesn't decide, because some servers send
/// it for every file.
bool isWebPage(List<int> header, {String? contentType}) {
  final hasByteOrderMark = header.length >= 3 &&
      header[0] == 0xef &&
      header[1] == 0xbb &&
      header[2] == 0xbf;
  final text = String.fromCharCodes(header, hasByteOrderMark ? 3 : 0)
      .trimLeft()
      .toLowerCase();
  if (text.contains('<!doctype') ||
      text.contains(_htmlTag) ||
      text.startsWith('<head') ||
      text.startsWith('<body')) {
    return true;
  }
  return (contentType ?? '').toLowerCase().contains('text/html') &&
      (text.isEmpty || text.startsWith('<'));
}
