import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tts_mod_vault/src/downloads/download_rules.dart';

void main() {
  test('excluded domains cover subdomains, but no other domains', () {
    const excluded = ['x.com', ' https://Imgur.com/ ', '*.example.org', 'pastebin'];
    for (final url in [
      'https://x.com/a',
      'http://img.x.com/a',
      'X.COM/a',
      'i.imgur.com/a.png',
      'https://example.org/a',
      'https://cdn.example.org:8080/a',
      'http://www.pastebin.com/raw/1',
      'www.pastebin.com/web/http://other.net/a',
    ]) {
      expect(isExcludedDomain(url, excluded), isTrue, reason: url);
    }
    for (final url in [
      'https://dropbox.com/a',
      'https://notimgur.com/a',
      'https://imgur.com.net/a',
      'https://other.net/x.com',
      '',
    ]) {
      expect(isExcludedDomain(url, excluded), isFalse, reason: url);
    }
    expect(isExcludedDomain('https://x.com/a', const ['', ' ']), isFalse);
  });

  test('web pages are found in any form, but no asset files', () {
    for (final page in [
      '<!DOCTYPE html>',
      '<!doctype html>',
      '\n\n <HTML lang="en">',
      '\u00ef\u00bb\u00bf<html\nlang="en">',
      '<head><title>Log in</title>',
    ]) {
      expect(isWebPage(page.codeUnits), isTrue, reason: page);
    }
    const comment = '<!-- Log in -->';
    expect(isWebPage(comment.codeUnits), isFalse);
    expect(isWebPage(comment.codeUnits, contentType: 'text/html; charset=utf-8'),
        isTrue);
    // Some servers call every file a web page.
    for (final asset in ['# Blender\nv 1 2 3', '\u0089PNG\r\n', 'UnityFS']) {
      expect(isWebPage(asset.codeUnits, contentType: 'text/html'), isFalse,
          reason: asset);
    }
  });

  test('only a clear answer makes a URL invalid', () {
    for (final code in [200, 206, 304]) {
      expect(urlStatusOf(code, isHtml: false), UrlStatus.live);
      expect(urlStatusOf(code, isHtml: true), UrlStatus.invalid);
    }
    for (final code in [400, 403, 404, 410]) {
      expect(urlStatusOf(code, isHtml: false), UrlStatus.invalid);
    }
    for (final code in [null, 408, 429, 500, 502, 503, 522]) {
      expect(urlStatusOf(code, isHtml: true), UrlStatus.unknown);
    }
  });

  test('lost connections are tried again, other failures are not', () {
    DioException failure(Object cause) =>
        DioException(requestOptions: RequestOptions(), error: cause);
    expect(
        isRetryableDownloadError(failure(
            const HttpException('Connection closed while receiving data'))),
        isTrue);
    expect(isRetryableDownloadError(failure(const HandshakeException())), isTrue);
    expect(isRetryableDownloadError(failure(const SocketException('reset'))),
        isTrue);
    expect(
        isRetryableDownloadError(
            failure(const RedirectException('Redirect limit exceeded', []))),
        isFalse);
    expect(
        isRetryableDownloadError(failure(const FileSystemException('disk full'))),
        isFalse);
  });
}
