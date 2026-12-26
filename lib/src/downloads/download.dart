import 'dart:io' show File;
import 'dart:typed_data' show Uint8List;

import 'package:dio/dio.dart'
    show
        CancelToken,
        Dio,
        DioException,
        DioExceptionType,
        Options,
        Response,
        ResponseType;
import 'package:tts_mod_vault/src/workshop/workshop_install.dart'
    show InstallResult, InstallStatus, installWorkshopItem;
import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:hooks_riverpod/hooks_riverpod.dart' show AsyncValueExtensions, Ref;
import 'package:hooks_riverpod/legacy.dart' show StateNotifier;
import 'package:image/image.dart' as img;
import 'package:tts_mod_vault/src/bulk_actions/results/mod_update_result.dart'
    show DownloadModUpdatesResult, ModUpdateResult, ModUpdateStatus;
import 'package:tts_mod_vault/src/workshop/download_by_id_result.dart'
    show DownloadByIdResult, DownloadByIdSummary;
import 'package:tts_mod_vault/src/downloads/download_state.dart'
    show DownloadState;
import 'package:tts_mod_vault/src/downloads/validation/download_validation_result.dart'
    show DownloadValidationResult, DomainReachabilityResult;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/library/mod.dart'
    show Mod, ModTypeEnum;
import 'package:tts_mod_vault/src/assets/asset_providers.dart'
    show existingAssetListsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show libraryUrlsProvider, modsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show BulkActionsStatusEnum;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/assets/asset_extension.dart'
    show getExtensionByType;
import 'package:tts_mod_vault/src/assets/asset_name.dart'
    show getFileNameFromURL, newSteamUserContentUrl;

import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

enum DownloadStatus { completed, cancelled, busy }

/// The HTML probe also covers the MIME signatures used for asset extensions.
Future<Uint8List> readDownloadHeader(File file) async {
  final input = await file.open();
  try {
    return await input.read(100);
  } finally {
    await input.close();
  }
}

class DownloadOutcome {
  final DownloadStatus status;
  final Set<String> filenames;
  final Mod? mod;
  final DownloadValidationResult? validation;

  /// How many files could not be downloaded. The log has a line for each.
  final int failed;

  const DownloadOutcome(this.status,
      {this.filenames = const {}, this.mod, this.validation, this.failed = 0});
}

class DownloadNotifier extends StateNotifier<DownloadState> {
  final Ref ref;
  final Dio dio;

  // Active cancel tokens for in-flight downloads / URL checks
  final Set<CancelToken> _cancelTokens = {};
  bool _lastDomainCheckWasCancelled = false;
  final Map<String, ({bool isReachable, DateTime checkedAt})>
      _domainReachabilityCache = {};

  DownloadNotifier(this.ref, this.dio) : super(const DownloadState());

  CancelToken? _activeDownload;

  Future<void> cancelAllDownloads() async {
    if (_activeDownload == null && _cancelTokens.isEmpty) return;
    state = state.copyWith(cancelledDownloads: true);
    _activeDownload?.cancel('Download cancelled by user');
    for (final token in _cancelTokens.toList()) {
      token.cancel('URL check cancelled by user');
    }
  }

  Future<DownloadOutcome> downloadAllFiles(Mod mod,
          {bool deferSharedRefresh = false}) =>
      _runDownloads({
        for (final type in AssetTypeEnum.values)
          type: mod
              .getAssetsByType(type)
              .where((asset) => !asset.fileExists)
              .map((asset) => asset.url)
              .toList(),
      }, mod: mod, deferSharedRefresh: deferSharedRefresh);

  Future<DownloadOutcome> downloadFiles({
    required List<String> modAssetListUrls,
    required AssetTypeEnum type,
    Mod? mod,
  }) =>
      _runDownloads({type: modAssetListUrls}, mod: mod);

  Future<DownloadOutcome> _runDownloads(Map<AssetTypeEnum, List<String>> groups,
      {Mod? mod, bool deferSharedRefresh = false}) async {
    if (_activeDownload != null ||
        state.isDownloading ||
        state.isCheckingUrls) {
      return const DownloadOutcome(DownloadStatus.busy);
    }
    final token = _activeDownload = CancelToken();
    final downloaded = <String>{};
    final log = ref.read(logProvider.notifier);
    var failed = 0;
    try {
      state = DownloadState(
          isDownloading: true, statusMessage: appText.startingDownload);
      // A bulk action has its own first and last line.
      final isBulk =
          ref.read(bulkActionsProvider).status != BulkActionsStatusEnum.idle;
      final title = mod?.saveName ?? appText.filesWord;
      if (!isBulk) log.info(appText.downloadStarted(title), mod: mod);
      for (final group in groups.entries) {
        if (token.isCancelled) break;
        final result =
            await _downloadGroup(group.value, group.key, token, mod);
        downloaded.addAll(result.filenames);
        failed += result.failed;
      }
      if (!isBulk) {
        final counts = appText.downloadedCounts(
          appText.fileCount(downloaded.length),
          failed > 0 ? appText.andFailed(failed) : '',
        );
        if (token.isCancelled) {
          log.warning(appText.modDownloadCancelled(title, counts), mod: mod);
        } else if (failed > 0) {
          log.warning(appText.modDownloadFinished(title, counts), mod: mod);
        } else {
          log.success(appText.modDownloadFinished(title, counts), mod: mod);
        }
      }
      Mod? updated;
      DownloadValidationResult? validation;
      if (mod != null) {
        final library = ref.read(modsProvider.notifier);
        updated = await library.updateSelectedMod(mod);
        if (!deferSharedRefresh && downloaded.isNotEmpty) {
          await library.refreshModsWithSharedAssets(downloaded,
              excludeEntryKey: mod.entryKey);
        }
        if (!token.isCancelled) {
          validation = await validateModAfterDownload(updated);
        }
      }
      return DownloadOutcome(
          token.isCancelled
              ? DownloadStatus.cancelled
              : DownloadStatus.completed,
          filenames: downloaded,
          mod: updated,
          validation: token.isCancelled ? null : validation,
          failed: failed);
    } finally {
      _activeDownload = null;
      state = const DownloadState();
    }
  }

  // MARK: DL URL
  Future<void> _downloadUrl(
    String url,
    String tempPath,
    CancelToken cancelToken, {
    void Function(double fraction)? onProgress,
  }) async {
    await dio.download(
      url,
      tempPath,
      cancelToken: cancelToken,
      options: Options(receiveTimeout: const Duration(seconds: 60)),
      onReceiveProgress: (received, total) {
        if (total <= 0) return;
        onProgress?.call(received / total);
      },
    );
  }

  // MARK: DL URL w/ retry
  /// Wraps [_downloadUrl] with exponential backoff for transient failures.
  /// Retries on connection/receive timeouts, connection errors, and 5xx.
  /// Does not retry on cancel or 4xx.
  Future<void> _downloadUrlWithRetry(
    String url,
    String tempPath,
    CancelToken cancelToken, {
    void Function(double fraction)? onProgress,
    int maxAttempts = 3,
  }) async {
    int attempt = 0;
    while (true) {
      attempt++;
      try {
        await _downloadUrl(url, tempPath, cancelToken, onProgress: onProgress);
        return;
      } on DioException catch (e) {
        if (attempt >= maxAttempts ||
            cancelToken.isCancelled ||
            !_isRetryableDioError(e)) {
          rethrow;
        }
        final delayMs = 500 * (1 << (attempt - 1)); // 500, 1000, 2000
        debugPrint(
          'Retrying download (attempt ${attempt + 1}/$maxAttempts) '
          'after ${delayMs}ms for $url: ${e.type}',
        );
        await Future.any<void>([
          Future.delayed(Duration(milliseconds: delayMs)),
          cancelToken.whenCancel.then<void>((_) {})
        ]);
        if (cancelToken.isCancelled) rethrow;
      }
    }
  }

  bool _isRetryableDioError(DioException e) {
    if (e.type == DioExceptionType.cancel) return false;
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.connectionError) {
      return true;
    }
    final code = e.response?.statusCode;
    return code != null && code >= 500 && code < 600;
  }

  // MARK: DL FILES
  Future<({List<String> filenames, int failed})> _downloadGroup(
      List<String> modAssetListUrls,
      AssetTypeEnum type,
      CancelToken cancelToken,
      Mod? mod) async {
    if (modAssetListUrls.isEmpty || cancelToken.isCancelled) {
      return (filenames: const <String>[], failed: 0);
    }

    final urls = modAssetListUrls.where((url) {
      final fileName = getFileNameFromURL(url);
      return !ref
          .read(existingAssetListsProvider.notifier)
          .doesAssetFileExist(fileName, type);
    }).toList();

    // Track successful downloads
    final List<(String, String)> successfulDownloads = [];

    var failed = 0;
    void logFailure(String url, String reason) {
      failed++;
      ref
          .read(logProvider.notifier)
          .error(
            appText.assetNotDownloaded(
              mod == null ? '' : '${mod.saveName}: ',
              type.fileLabel,
              reason,
            ),
            details: {appText.detailUrl: url, appText.detailReason: reason},
            mod: mod,
          );
    }

    try {
      state = state.copyWith(
        isDownloading: true,
        progress: 0.01,
        statusMessage: appText.downloadingType(type.label),
      );

      final ignoredDomains = ref.read(settingsProvider).ignoredDomains;
      final int workerCount = ref.read(settingsProvider).concurrentDownloads;

      // Worker-pool state: file-count progress + per-active-job byte fraction
      int completed = 0;
      final progressByJob = <int, double>{};

      void publishProgress() {
        if (cancelToken.isCancelled || _activeDownload != cancelToken) return;
        final fractional = progressByJob.values.fold<double>(
          0,
          (acc, v) => acc + v,
        );
        final p = ((completed + fractional) / urls.length).clamp(0.0, 1.0);
        state = state.copyWith(
          statusMessage: appText.downloadingTypeProgress(
            type.label,
            completed,
            urls.length,
          ),
          progress: p,
        );
      }

      Future<void> processOne(int jobId, String originalUrl) async {
        String? tempPath;
        String urlForLog = originalUrl;

        try {
          // Skip if URL domain is in ignored list
          if (ignoredDomains.isNotEmpty) {
            final uri = Uri.tryParse(originalUrl);
            if (uri != null &&
                ignoredDomains.any((d) => uri.host.contains(d))) {
              return;
            }
          }

          // Set filename and path
          final fileName = getFileNameFromURL(originalUrl);
          final directory =
              ref.read(directoriesProvider.notifier).getDirectoryByType(type);
          final url =
              await resolveUrlWithScheme(originalUrl, cancelToken: cancelToken);
          if (cancelToken.isCancelled) return;
          urlForLog = url;
          tempPath = p.join(directory, '${fileName}_temp');

          void onProgress(double fraction) {
            progressByJob[jobId] = fraction;
            publishProgress();
          }

          try {
            await _downloadUrlWithRetry(
              url,
              tempPath,
              cancelToken,
              onProgress: onProgress,
            );
          } on DioException catch (e) {
            // Check is Steam CDN url missing a trailing '/'
            if (e.response?.statusCode == 404 &&
                url.startsWith(newSteamUserContentUrl) &&
                !url.endsWith('/')) {
              await _downloadUrlWithRetry(
                '$url/',
                tempPath,
                cancelToken,
                onProgress: onProgress,
              );
            } else {
              rethrow;
            }
          }

          final tempFile = File(tempPath);
          final bytes = await readDownloadHeader(tempFile);
          final firstContent = String.fromCharCodes(bytes);
          bool isErrorPage = false;

          // Check for HTML error pages
          if (firstContent.contains('<html>') ||
              firstContent.contains('<!DOCTYPE')) {
            isErrorPage = true;
          }

          if (cancelToken.isCancelled || isErrorPage) {
            if (await tempFile.exists()) {
              await tempFile.delete();
            }
            if (isErrorPage && !cancelToken.isCancelled) {
              logFailure(url, appText.serverSentWebPage);
            }
          } else {
            final finalPath = p.join(
              directory,
              fileName + getExtensionByType(type, tempPath, bytes),
            );
            await tempFile.rename(finalPath);

            // Track successful download
            successfulDownloads.add((fileName, finalPath));
          }
        } catch (e) {
          if (tempPath != null) {
            try {
              if (await File(tempPath).exists()) {
                await File(tempPath).delete();
              }
            } catch (e) {
              debugPrint('Error deleting file after download error $e');
            }
          }

          // Handle cancellation specifically
          if (e is DioException && e.type == DioExceptionType.cancel) {
            debugPrint('Download cancelled for $urlForLog');
          } else {
            logFailure(urlForLog, failureReason(e));
          }
        } finally {
          progressByJob.remove(jobId);
          completed++;
          publishProgress();
        }
      }

      // Hand-rolled worker pool: each worker pulls the next URL by atomic
      // index increment (safe because Dart is single-threaded). A finished
      // worker immediately picks the next URL — no head-of-line blocking
      // from a slow file like the previous fixed-batch Future.wait did.
      int nextIndex = 0;
      final workers = List.generate(workerCount, (_) async {
        while (true) {
          if (cancelToken.isCancelled) return;
          if (nextIndex >= urls.length) return;
          final myIndex = nextIndex++;
          await processOne(myIndex, urls[myIndex]);
        }
      });

      await Future.wait(workers);
    } catch (e) {
      failed++;
      ref
          .read(logProvider.notifier)
          .error(
            appText.assetNotDownloaded(
              mod == null ? '' : '${mod.saveName}: ',
              type.label,
              failureReason(e),
            ),
            mod: mod,
          );
    } finally {
      // Add successful downloads to existing assets list
      if (successfulDownloads.isNotEmpty) {
        final existingAssetsNotifier = ref.read(
          existingAssetListsProvider.notifier,
        );
        for (final (filename, filepath) in successfulDownloads) {
          existingAssetsNotifier.addExistingAsset(type, filename, filepath);
        }
      }
    }

    return (
      filenames: successfulDownloads.map((e) => e.$1).toList(),
      failed: failed,
    );
  }

  // MARK: Resolve URL
  Future<String> resolveUrlWithScheme(
    String url, {
    CancelToken? cancelToken,
  }) async {
    // If URL already starts with http/https, return it directly
    if (url.startsWith('http://') || url.startsWith('https://')) {
      return url;
    }

    final httpsUrl = 'https://$url';
    final httpUrl = 'http://$url';

    if (await _checkUrl(httpsUrl, cancelToken: cancelToken)) {
      return httpsUrl;
    } else if (cancelToken?.isCancelled != true &&
        await _checkUrl(httpUrl, cancelToken: cancelToken)) {
      return httpUrl;
    } else {
      return url; // Could not resolve; return original
    }
  }

  // MARK: Check URL
  /// Core URL checking logic (no scheme resolution to avoid circular dependency)
  /// Returns true if the URL returns a valid response (200-399 status code)
  /// First tries HEAD request, then falls back to GET if HEAD fails (some servers don't support HEAD)
  Future<bool> _checkUrl(String url, {CancelToken? cancelToken}) async {
    // Steam/Akamai serves dead UGC assets as an HTML error page. Depending on
    // the edge node this can come back with a 200 status (not just 404), so a
    // status-only check would wrongly mark it live. A real asset never has an
    // HTML content type, so treat text/html as a dead asset.
    bool isHtmlErrorPage(Response response) {
      final contentType =
          response.headers.value('content-type')?.toLowerCase() ?? '';
      return contentType.contains('text/html');
    }

    try {
      // Try HEAD request first (faster, doesn't download content)
      try {
        final headResponse = await dio.request(
          url,
          cancelToken: cancelToken,
          options: Options(
            method: 'HEAD',
            validateStatus: (status) => status != null && status < 500,
            followRedirects: true,
            maxRedirects: 5,
            sendTimeout: const Duration(seconds: 15),
            receiveTimeout: const Duration(seconds: 15),
          ),
        );

        // Consider 2xx and 3xx as live, unless it's an HTML error page
        if (headResponse.statusCode != null &&
            headResponse.statusCode! < 400 &&
            !isHtmlErrorPage(headResponse)) {
          return true;
        }
      } catch (headError) {
        if (headError is DioException &&
            headError.type == DioExceptionType.cancel) {
          rethrow;
        }
        debugPrint('HEAD request failed for $url, trying GET: $headError');
      }

      // Fallback to GET request with range header (only download first byte to check if URL works)
      final getResponse = await dio.request(
        url,
        cancelToken: cancelToken,
        options: Options(
          method: 'GET',
          headers: {
            'Range': 'bytes=0-0', // Only request first byte
          },
          validateStatus: (status) => status != null && status < 500,
          followRedirects: true,
          maxRedirects: 5,
          sendTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        ),
      );

      // Consider 2xx (200-299) and partial content (206) as live
      // Also accept 3xx redirects, unless it's an HTML error page
      return getResponse.statusCode != null &&
          (getResponse.statusCode! < 400 || getResponse.statusCode == 206) &&
          !isHtmlErrorPage(getResponse);
    } catch (e) {
      return false;
    }
  }

  // MARK: Is URL Live
  /// Checks if a URL is live (not invalid/404)
  /// Returns true if the URL returns a valid response (200-399 status code)
  /// First tries HEAD request, then falls back to GET if HEAD fails (some servers don't support HEAD)
  Future<bool> isUrlLive(String url, {CancelToken? cancelToken}) async {
    try {
      // Resolve URL with scheme if needed
      final resolvedUrl = await resolveUrlWithScheme(
        url,
        cancelToken: cancelToken,
      );
      return await _checkUrl(resolvedUrl, cancelToken: cancelToken);
    } catch (e) {
      debugPrint('Error checking URL $url: $e');
      return false;
    }
  }

  Uri? _parseHttpUri(String url) {
    final trimmed = url.trim();
    if (trimmed.isEmpty) return null;

    final parsed = Uri.tryParse(trimmed);
    if (parsed != null &&
        (parsed.scheme == 'http' || parsed.scheme == 'https') &&
        parsed.host.isNotEmpty) {
      return parsed;
    }
    if (parsed?.hasScheme == true) return null;

    final withHttps = Uri.tryParse('https://$trimmed');
    if (withHttps != null && withHttps.host.isNotEmpty) return withHttps;
    return null;
  }

  Future<bool> _domainCandidateResponds(
    String url,
    CancelToken cancelToken,
  ) async {
    Future<bool> request(String method) async {
      try {
        await dio.request(
          url,
          cancelToken: cancelToken,
          options: Options(
            method: method,
            headers: method == 'GET' ? {'Range': 'bytes=0-0'} : null,
            validateStatus: (_) => true,
            followRedirects: false,
            sendTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        );
        return true;
      } on DioException catch (e) {
        if (e.type == DioExceptionType.cancel) rethrow;
        // Any HTTP response proves that the domain is reachable, regardless
        // of status code (including 403, 404 and 5xx).
        return e.response != null;
      } catch (_) {
        return false;
      }
    }

    if (await request('HEAD')) return true;
    return request('GET');
  }

  Future<bool> _isDomainReachable(
    Uri representative,
    CancelToken cancelToken,
  ) async {
    final schemes = <String>{representative.scheme, 'https', 'http'};
    final candidates = <String>[
      for (final scheme in schemes)
        Uri(
          scheme: scheme,
          host: representative.host,
          port: representative.hasPort ? representative.port : null,
          path: '/',
        ).toString(),
      representative.toString(),
    ];

    for (final candidate in candidates) {
      if (await _domainCandidateResponds(candidate, cancelToken)) return true;
    }
    return false;
  }

  Future<List<DomainReachabilityResult>> checkDomainsForUrls(
    Iterable<String> urls, {
    bool forceRefresh = false,
  }) async {
    _lastDomainCheckWasCancelled = false;
    final representatives = <String, Uri>{};
    for (final url in urls) {
      final parsed = _parseHttpUri(url);
      if (parsed != null) {
        representatives.putIfAbsent(parsed.host.toLowerCase(), () => parsed);
      }
    }

    if (representatives.isEmpty) return [];

    final results = <DomainReachabilityResult>[];
    final now = DateTime.now();
    final entries = representatives.entries.where((entry) {
      final cached = _domainReachabilityCache[entry.key];
      if (!forceRefresh &&
          cached != null &&
          now.difference(cached.checkedAt) < const Duration(minutes: 1)) {
        results.add(
          DomainReachabilityResult(
            domain: entry.key,
            isReachable: cached.isReachable,
          ),
        );
        return false;
      }
      return true;
    }).toList();

    if (entries.isEmpty) {
      results.sort((a, b) => a.domain.compareTo(b.domain));
      return results;
    }

    final configuredWorkers = ref.read(settingsProvider).concurrentDownloads;
    final workerCount =
        configuredWorkers < entries.length ? configuredWorkers : entries.length;
    final checkToken = CancelToken();
    _cancelTokens.add(checkToken);

    try {
      state = state.copyWith(
        isCheckingUrls: true,
        cancelledDownloads: false,
        progress: 0.0,
        statusMessage: appText.checkedDomainsNone(entries.length),
      );

      var nextIndex = 0;
      var completed = 0;
      final workers = List.generate(workerCount, (_) async {
        while (!checkToken.isCancelled && nextIndex < entries.length) {
          final entry = entries[nextIndex++];
          bool reachable;
          try {
            reachable = await _isDomainReachable(entry.value, checkToken);
          } on DioException catch (e) {
            if (e.type == DioExceptionType.cancel) return;
            reachable = false;
          }
          if (checkToken.isCancelled) return;

          results.add(
            DomainReachabilityResult(domain: entry.key, isReachable: reachable),
          );
          _domainReachabilityCache[entry.key] = (
            isReachable: reachable,
            checkedAt: DateTime.now(),
          );
          completed++;
          state = state.copyWith(
            progress: completed / entries.length,
            statusMessage: appText.checkedDomains(completed, entries.length),
          );
        }
      });
      await Future.wait(workers);
    } finally {
      _lastDomainCheckWasCancelled = checkToken.isCancelled;
      _cancelTokens.remove(checkToken);
      state = state.copyWith(
        isCheckingUrls: false,
        progress: 0.0,
        statusMessage: null,
        cancelledDownloads: false,
      );
    }

    results.sort((a, b) => a.domain.compareTo(b.domain));
    return results;
  }

  Future<List<DomainReachabilityResult>> checkAllModAndSaveDomains() async {
    final modsValue = ref.read(modsProvider);
    if (!modsValue.hasValue) return [];
    final modsState = modsValue.value!;

    final includedEntryKeys = {
      ...modsState.mods,
      ...modsState.saves,
    }.map((mod) => mod.entryKey).toSet();
    final urls = ref.read(libraryUrlsProvider).all.entries
        .where((entry) => includedEntryKeys.contains(entry.key))
        .expand((entry) => entry.value.toMap().keys);
    return checkDomainsForUrls(urls, forceRefresh: true);
  }

  Future<DownloadValidationResult> validateModAfterDownload(Mod mod) async {
    if (mod.modType == ModTypeEnum.savedObject) {
      return DownloadValidationResult(modName: mod.saveName);
    }

    final missingAssets =
        mod.getAllAssets().where((asset) => !asset.fileExists).toList();
    if (missingAssets.isEmpty) {
      await ref.read(modsProvider.notifier).updateModInvalidUrls(mod, []);
      return DownloadValidationResult(modName: mod.saveName);
    }

    final domainResults = await checkDomainsForUrls(
      missingAssets.map((asset) => asset.url),
    );
    if (_lastDomainCheckWasCancelled) {
      return DownloadValidationResult(modName: mod.saveName);
    }
    final unreachableDomains = domainResults
        .where((result) => !result.isReachable)
        .map((result) => result.domain)
        .toList();

    final unreachableDomainSet = unreachableDomains.toSet();
    final urls = missingAssets
        .map((asset) => asset.url)
        .where((url) {
          final domain = _parseHttpUri(url)?.host.toLowerCase();
          return domain == null || !unreachableDomainSet.contains(domain);
        })
        .toSet()
        .toList();

    // Do not classify URLs on inaccessible domains. Continue checking URLs on
    // reachable domains so one blocked host does not hide unrelated invalid
    // resources.
    if (urls.isEmpty) {
      return DownloadValidationResult(
        modName: mod.saveName,
        unreachableDomains: unreachableDomains,
      );
    }

    final invalidUrls = <String>[];
    final configuredWorkers = ref.read(settingsProvider).concurrentDownloads;
    final workerCount =
        configuredWorkers < urls.length ? configuredWorkers : urls.length;
    final checkToken = CancelToken();
    _cancelTokens.add(checkToken);

    try {
      state = state.copyWith(
        isCheckingUrls: true,
        cancelledDownloads: false,
        progress: 0.0,
        statusMessage: appText.checkedResourcesNone(urls.length),
      );

      var nextIndex = 0;
      var completed = 0;
      final workers = List.generate(workerCount, (_) async {
        while (!checkToken.isCancelled && nextIndex < urls.length) {
          final url = urls[nextIndex++];
          if (!await isUrlLive(url, cancelToken: checkToken)) {
            invalidUrls.add(url);
          }
          if (checkToken.isCancelled) return;

          completed++;
          state = state.copyWith(
            progress: completed / urls.length,
            statusMessage: appText.checkedResources(completed, urls.length),
          );
        }
      });
      await Future.wait(workers);
    } finally {
      _cancelTokens.remove(checkToken);
      state = state.copyWith(
        isCheckingUrls: false,
        progress: 0.0,
        statusMessage: null,
        cancelledDownloads: false,
      );
    }

    if (checkToken.isCancelled) {
      return DownloadValidationResult(modName: mod.saveName);
    }

    if (unreachableDomains.isEmpty) {
      await ref
          .read(modsProvider.notifier)
          .updateModInvalidUrls(mod, invalidUrls);
    }

    return DownloadValidationResult(
      modName: mod.saveName,
      unreachableDomains: unreachableDomains,
      invalidUrls: invalidUrls,
    );
  }

  // MARK: Check all URLs
  /// Checks all of [mod]'s asset URLs and stores the invalid ones on the mod.
  /// Returns the invalid URLs found and whether the check was cancelled. When
  /// cancelled, the (partial) results are returned but NOT persisted on the mod.
  Future<
      ({
        List<String> invalidUrls,
        List<String> unreachableDomains,
        bool cancelled,
      })> checkModUrlsLive(Mod mod, {bool forceDomainRefresh = true}) async {
    final invalidUrls = <String>[];
    final log = ref.read(logProvider.notifier);
    final isBulk =
        ref.read(bulkActionsProvider).status != BulkActionsStatusEnum.idle;
    void logCancelled() {
      if (!isBulk) {
        log.warning(appText.urlCheckOfEntryCancelled(mod.saveName), mod: mod);
      }
    }

    if (!isBulk) log.info(appText.urlCheckStarted(mod.saveName), mod: mod);

    final allAssets = mod.getAllAssets();
    final domainResults = await checkDomainsForUrls(
      allAssets.map((asset) => asset.url),
      forceRefresh: forceDomainRefresh,
    );
    if (_lastDomainCheckWasCancelled) {
      logCancelled();
      return (
        invalidUrls: invalidUrls,
        unreachableDomains: const <String>[],
        cancelled: true,
      );
    }

    final unreachableDomains = domainResults
        .where((result) => !result.isReachable)
        .map((result) => result.domain)
        .toList();
    final unreachableDomainSet = unreachableDomains.toSet();
    final assetsToCheck = allAssets.where((asset) {
      final domain = _parseHttpUri(asset.url)?.host.toLowerCase();
      return domain == null || !unreachableDomainSet.contains(domain);
    }).toList();

    final int workerCount = ref.read(settingsProvider).concurrentDownloads;
    final checkToken = CancelToken();
    _cancelTokens.add(checkToken);

    try {
      state = state.copyWith(
        isCheckingUrls: true,
        // Clear any stale cancel flag so the in-view bar doesn't flash
        // "Cancelling" at the start of a fresh check.
        cancelledDownloads: false,
        progress: 0.0,
        statusMessage: appText.checkedUrlsNone(assetsToCheck.length),
      );

      // Worker-pool (same pattern as downloadFiles): each worker pulls the next
      // asset by atomic index increment (safe because Dart is single-threaded).
      // A finished worker immediately picks the next URL, so a single slow /
      // timing-out URL no longer stalls a whole batch like Future.wait did.
      int nextIndex = 0;
      int completed = 0;

      void publishProgress() {
        state = state.copyWith(
          statusMessage: appText.checkedUrls(completed, assetsToCheck.length),
          progress: assetsToCheck.isEmpty
              ? 1.0
              : (completed / assetsToCheck.length).clamp(0.0, 1.0),
        );
      }

      final workers = List.generate(workerCount, (_) async {
        while (true) {
          if (checkToken.isCancelled) return;
          if (nextIndex >= assetsToCheck.length) return;
          final myIndex = nextIndex++;

          final asset = assetsToCheck[myIndex];
          final isLive = await isUrlLive(asset.url, cancelToken: checkToken);
          if (checkToken.isCancelled) return;
          if (!isLive) invalidUrls.add(asset.url);

          completed++;
          publishProgress();
        }
      });

      await Future.wait(workers);
    } finally {
      _cancelTokens.remove(checkToken);
      state = state.copyWith(
        isDownloading: false,
        isCheckingUrls: false,
        progress: 0.0,
        statusMessage: null,
        cancelledDownloads: false,
      );
    }
    if (checkToken.isCancelled) {
      logCancelled();
      // Return partial results without persisting them on the mod.
      return (
        invalidUrls: invalidUrls,
        unreachableDomains: unreachableDomains,
        cancelled: true,
      );
    }

    if (unreachableDomains.isEmpty) {
      await ref
          .read(modsProvider.notifier)
          .updateModInvalidUrls(mod, invalidUrls);
    }
    if (invalidUrls.isNotEmpty || unreachableDomains.isNotEmpty) {
      log.warning(
        '${mod.saveName}: ${[
          if (invalidUrls.isNotEmpty)
            appText.invalidUrlCount(invalidUrls.length),
          if (unreachableDomains.isNotEmpty)
            appText.unreachableDomainCount(unreachableDomains.length),
        ].join(', ')}',
        details: {
          if (invalidUrls.isNotEmpty)
            appText.detailInvalid: invalidUrls.join('\n'),
          if (unreachableDomains.isNotEmpty)
            appText.detailUnreachable: unreachableDomains.join('\n'),
        },
        mod: mod,
      );
    } else if (!isBulk) {
      log.success(appText.urlCheckOfEntryFinished(mod.saveName),
          mod: mod);
    }
    return (
      invalidUrls: invalidUrls,
      unreachableDomains: unreachableDomains,
      cancelled: false,
    );
  }

  // MARK: DL MOD Updates
  Future<DownloadModUpdatesResult> downloadModUpdates({
    required List<Mod> mods,
    bool forceUpdate = false,
  }) async {
    if (mods.isEmpty) {
      return DownloadModUpdatesResult(
        results: [],
        successCount: 0,
        failCount: 0,
        skippedCount: 0,
        summaryMessage: appText.noModsSelected,
      );
    }
    if (ref.read(bulkActionsProvider).status == BulkActionsStatusEnum.idle) {
      ref
          .read(logProvider.notifier)
          .info(
            appText.modUpdateStarted(
              mods.length == 1
                  ? mods.first.saveName
                  : appText.modCount(mods.length),
            ),
            mod: mods.length == 1 ? mods.first : null,
          );
    }

    try {
      state = state.copyWith(
        isDownloading: true,
        progress: 0.01,
        statusMessage: mods.length == 1
            ? appText.updatingMod(mods[0].saveName)
            : appText.updatingMods,
      );

      final results = <ModUpdateResult>[];
      final errors = <String>[];
      int updated = 0;
      int current = 0;
      for (var i = 0; i < mods.length; i++) {
        final mod = mods[i];
        final id = mod.jsonFileName;
        final result = await _downloadSingleMod(
          modId: id,
          targetDirectory: p.dirname(mod.jsonFilePath),
          currentIndex: i,
          totalCount: mods.length,
          localEpoch:
              forceUpdate ? null : int.tryParse(mod.dateTimeStamp ?? '') ?? 0,
        );
        final status = switch (result.status) {
          InstallStatus.installed => ModUpdateStatus.updated,
          InstallStatus.current => ModUpdateStatus.upToDate,
          InstallStatus.needsReindex ||
          InstallStatus.failed =>
            ModUpdateStatus.failed,
        };
        if (status == ModUpdateStatus.updated) updated++;
        if (status == ModUpdateStatus.upToDate) current++;
        if (result.error != null) {
          errors.add('[$id] ${result.error}');
          final log = ref.read(logProvider.notifier);
          if (result.status == InstallStatus.needsReindex) {
            log.warning(appText.updatedNotInLibrary(mod.saveName),
                details: {appText.detailReason: result.error!}, mod: mod);
          } else {
            log.error(appText.modNotUpdated(mod.saveName, '${result.error}'),
                mod: mod);
          }
        }
        results.add(ModUpdateResult(
            modId: id,
            modName: mod.saveName,
            status: status,
            errorMessage: result.error));
        state = state.copyWith(
            progress: (i + 1) / mods.length,
            statusMessage: appText.updatingModsProgress(i + 1, mods.length));
      }
      String summary = appText.updatedModsOf(updated, mods.length - current);
      if (current > 0) summary += appText.andUpToDate(current);
      if (current == mods.length) {
        summary = mods.length == 1
            ? appText.oneModUpToDate
            : appText.allModsUpToDate;
      } else if (updated == 1 && mods.length == 1) {
        summary = appText.updatedMod(mods.first.saveName);
      }
      // Each failure has a line already, and a bulk action adds its own result.
      if (errors.isNotEmpty) {
        summary += appText.andFailedList(errors.join('\n'));
      } else if (ref.read(bulkActionsProvider).status ==
          BulkActionsStatusEnum.idle) {
        ref.read(logProvider.notifier).success(
            current == 1 && mods.length == 1
                ? appText.modUpToDate(mods.first.saveName)
                : summary,
            mod: mods.length == 1 ? mods.first : null);
      }
      return DownloadModUpdatesResult(
          results: results,
          successCount: updated,
          failCount: errors.length,
          skippedCount: current,
          summaryMessage: summary);
    } finally {
      state = state.copyWith(
          isDownloading: false, progress: 0, statusMessage: null);
    }
  }

  // MARK: DL MODS by IDs
  Future<String> downloadModsByIds({
    required List<String> modIds,
    required String targetDirectory,
  }) async {
    if (modIds.isEmpty) {
      return appText.noModIdsProvided;
    }

    final log = ref.read(logProvider.notifier);
    log.info(appText.workshopDownloadStarted(appText.modCount(modIds.length)));
    try {
      state = state.copyWith(
        // isDownloading: true, // Commented out to not show download progress bar in selected mod view
        progress: 0.01,
        statusMessage: appText.downloadingMods,
      );

      final downloadResults = <DownloadByIdResult>[];

      for (int i = 0; i < modIds.length; i++) {
        final modId = modIds[i].trim();
        if (modId.isEmpty) continue;

        final result = await _downloadSingleMod(
          modId: modId,
          targetDirectory: targetDirectory,
          currentIndex: i,
          totalCount: modIds.length,
        );
        downloadResults.add(DownloadByIdResult(
          modId: modId,
          modName: result.name,
          success: result.status == InstallStatus.installed,
          errorMessage: result.error,
        ));
        if (result.status != InstallStatus.installed) {
          log.error(
            appText.workshopMod(modId, result.error ?? appText.notDownloaded),
          );
        }

        // Update progress after completing current mod
        state = state.copyWith(
          statusMessage: appText.downloadingModsProgress(i + 1, modIds.length),
          progress: ((i + 1) / modIds.length).clamp(0.0, 1.0),
        );
      }

      state = state.copyWith(
        isDownloading: false,
        progress: 0.0,
        statusMessage: null,
      );

      final summary = DownloadByIdSummary(downloadResults);
      final message = summary.toDisplayString();

      final result = appText.workshopDownloadFinished(
        summary.successCount,
        appText.modCount(summary.totalCount),
      );
      if (summary.failCount > 0) {
        log.warning(result);
      } else {
        log.success(result);
      }

      return message;
    } catch (e) {
      state = state.copyWith(
        isDownloading: false,
        progress: 0.0,
        statusMessage: null,
      );
      log.error(appText.workshopDownloadFailed(failureReason(e)));
      return appText.errorReason(e);
    }
  }

  // MARK: DL MOD
  Future<InstallResult> _downloadSingleMod({
    required String modId,
    required String targetDirectory,
    required int currentIndex,
    required int totalCount,
    int? localEpoch,
  }) =>
      installWorkshopItem(
        dio: dio,
        id: modId,
        directory: targetDirectory,
        localEpoch: localEpoch,
        progress: (fraction) {
          state =
              state.copyWith(progress: (currentIndex + fraction) / totalCount);
        },
        savePreview: (url) => _downloadAndResizeImage(
            imageUrl: url, modId: modId, targetDirectory: targetDirectory),
        index: (path) async {
          final mod = await ref
              .read(modsProvider.notifier)
              .indexSingleMod(path, ModTypeEnum.mod);
          return mod?.saveName;
        },
      );

  // MARK: DL Image
  Future<void> _downloadAndResizeImage({
    required String imageUrl,
    required String modId,
    required String targetDirectory,
  }) async {
    try {
      final response = await dio.get<Uint8List>(
        imageUrl,
        options: Options(
          responseType: ResponseType.bytes,
          receiveTimeout: const Duration(seconds: 60),
          validateStatus: (_) => true,
        ),
      );
      final bytes = response.data;
      if (response.statusCode != 200 || bytes == null) {
        debugPrint('Failed to download image');
        return;
      }

      final originalImage = img.decodeImage(bytes);
      if (originalImage == null) {
        debugPrint('Failed to decode image');
        return;
      }

      final resizedImage = img.copyResizeCropSquare(
        originalImage,
        size: 256,
        interpolation: img.Interpolation.cubic,
      );
      final finalPath = p.join(targetDirectory, '$modId.png');
      await File(finalPath).writeAsBytes(img.encodePng(resizedImage, level: 0));
      debugPrint('Image saved to: $finalPath');
    } catch (e) {
      debugPrint('Error processing image: $e');
    }
  }
}
