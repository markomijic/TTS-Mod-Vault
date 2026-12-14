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
    show modsProvider;
import 'package:tts_mod_vault/src/logging/log_providers.dart' show logProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;
import 'package:tts_mod_vault/src/assets/asset_extension.dart'
    show getExtensionByType;
import 'package:tts_mod_vault/src/assets/asset_name.dart'
    show getFileNameFromURL, newSteamUserContentUrl;

import 'package:path/path.dart' as p;

enum DownloadStatus { completed, cancelled, busy }

class DownloadOutcome {
  final DownloadStatus status;
  final Set<String> filenames;
  final Mod? mod;
  final DownloadValidationResult? validation;

  const DownloadOutcome(this.status,
      {this.filenames = const {}, this.mod, this.validation});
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
    try {
      state = const DownloadState(
          isDownloading: true, statusMessage: 'Starting download');
      if (mod != null) {
        ref
            .read(logProvider.notifier)
            .addInfo('Starting download for: ${mod.saveName}');
      }
      for (final group in groups.entries) {
        if (token.isCancelled) break;
        downloaded.addAll(await _downloadGroup(group.value, group.key, token));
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
        final log = ref.read(logProvider.notifier);
        if (token.isCancelled) {
          log.addWarning('Download cancelled: ${mod.saveName}');
        } else {
          log.addSuccess('Download completed: ${mod.saveName}');
        }
      }
      return DownloadOutcome(
          token.isCancelled
              ? DownloadStatus.cancelled
              : DownloadStatus.completed,
          filenames: downloaded,
          mod: updated,
          validation: token.isCancelled ? null : validation);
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
  Future<List<String>> _downloadGroup(List<String> modAssetListUrls,
      AssetTypeEnum type, CancelToken cancelToken) async {
    if (modAssetListUrls.isEmpty || cancelToken.isCancelled) return [];

    final urls = modAssetListUrls.where((url) {
      final fileName = getFileNameFromURL(url);
      return !ref
          .read(existingAssetListsProvider.notifier)
          .doesAssetFileExist(fileName, type);
    }).toList();

    // Track successful downloads
    final List<(String, String)> successfulDownloads = [];

    try {
      state = state.copyWith(
        isDownloading: true,
        progress: 0.01,
        statusMessage: 'Downloading ${type.label}',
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
          statusMessage: 'Downloading ${type.label} $completed/${urls.length}',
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
          final bytes = await tempFile.readAsBytes();
          final firstContent = String.fromCharCodes(bytes.take(100).toList());
          bool isErrorPage = false;

          // Check for HTML error pages
          if (firstContent.contains('<html>') ||
              firstContent.contains('<!DOCTYPE')) {
            debugPrint("File is a HTML error page");
            isErrorPage = true;
          }

          if (cancelToken.isCancelled || isErrorPage) {
            if (await tempFile.exists()) {
              await tempFile.delete();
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
            debugPrint('Error occurred while downloading files: $e');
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
      debugPrint('downloadAllFiles error: $e');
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

    return successfulDownloads.map((e) => e.$1).toList();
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
        statusMessage: 'Checked 0/${entries.length} domains',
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
            statusMessage: 'Checked $completed/${entries.length} domains',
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
    final allCachedUrls = ref.read(storageProvider).getAllModUrls();
    final urls = allCachedUrls.entries
        .where((entry) => includedEntryKeys.contains(entry.key))
        .expand((entry) => entry.value?.keys ?? <String>[]);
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
        statusMessage: 'Checked 0/${urls.length} resources',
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
            statusMessage: 'Checked $completed/${urls.length} resources',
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

    final allAssets = mod.getAllAssets();
    final domainResults = await checkDomainsForUrls(
      allAssets.map((asset) => asset.url),
      forceRefresh: forceDomainRefresh,
    );
    if (_lastDomainCheckWasCancelled) {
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
        statusMessage: 'Checked 0/${assetsToCheck.length} URLs',
      );

      // Worker-pool (same pattern as downloadFiles): each worker pulls the next
      // asset by atomic index increment (safe because Dart is single-threaded).
      // A finished worker immediately picks the next URL, so a single slow /
      // timing-out URL no longer stalls a whole batch like Future.wait did.
      int nextIndex = 0;
      int completed = 0;

      void publishProgress() {
        state = state.copyWith(
          statusMessage: 'Checked $completed/${assetsToCheck.length} URLs',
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
      return const DownloadModUpdatesResult(
        results: [],
        successCount: 0,
        failCount: 0,
        skippedCount: 0,
        summaryMessage: 'No mods selected',
      );
    }

    try {
      state = state.copyWith(
        isDownloading: true,
        progress: 0.01,
        statusMessage:
            mods.length == 1 ? 'Updating ${mods[0].saveName}' : 'Updating mods',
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
        if (result.error != null) errors.add('[$id] ${result.error}');
        results.add(ModUpdateResult(
            modId: id,
            modName: mod.saveName,
            status: status,
            errorMessage: result.error));
        state = state.copyWith(
            progress: (i + 1) / mods.length,
            statusMessage: 'Updating mods ${i + 1}/${mods.length}');
      }
      String summary = 'Updated $updated of ${mods.length - current} mods';
      if (current > 0) summary += ' ($current already up to date)';
      if (current == mods.length) {
        summary = mods.length == 1
            ? 'Mod is already up to date'
            : 'All mods are already up to date';
      } else if (updated == 1 && mods.length == 1) {
        summary = 'Updated ${mods.first.saveName}';
      }
      if (errors.isNotEmpty) {
        ref
            .read(logProvider.notifier)
            .addWarning('$summary (${errors.length} failed)');
        summary += '\n\nFailed:\n${errors.join('\n')}';
      } else if (updated > 0) {
        ref.read(logProvider.notifier).addSuccess(summary);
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
      return 'No mod IDs provided';
    }

    try {
      state = state.copyWith(
        // isDownloading: true, // Commented out to not show download progress bar in selected mod view
        progress: 0.01,
        statusMessage: 'Downloading mods',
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

        // Update progress after completing current mod
        state = state.copyWith(
          statusMessage: 'Downloading mods ${i + 1}/${modIds.length}',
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

      if (modIds.length == 1) {
        if (summary.successCount > 0) {
          ref.read(logProvider.notifier).addSuccess(message);
        } else {
          ref.read(logProvider.notifier).addError(message);
        }
      } else {
        if (summary.failCount > 0) {
          ref.read(logProvider.notifier).addWarning(
                'Downloaded ${summary.successCount} of ${summary.totalCount} mods successfully (${summary.failCount} failed)',
              );
        } else {
          ref.read(logProvider.notifier).addSuccess(
                'Downloaded ${summary.successCount} of ${summary.totalCount} mods successfully',
              );
        }
      }

      return message;
    } catch (e) {
      state = state.copyWith(
        isDownloading: false,
        progress: 0.0,
        statusMessage: null,
      );
      ref.read(logProvider.notifier).addError('Download mods by ID error: $e');
      return 'Error: $e';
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

      // Decode the image
      final originalImage = img.decodeImage(bytes);
      if (originalImage == null) {
        debugPrint('Failed to decode image');
        return;
      }

      // First save the original at maximum quality
      final tempPath = '$targetDirectory/${modId}_temp.png';
      final tempFile = File(tempPath);
      await tempFile.writeAsBytes(img.encodePng(originalImage, level: 0));

      // Read back the uncompressed image
      final uncompressedBytes = await tempFile.readAsBytes();
      final uncompressedImage = img.decodeImage(uncompressedBytes);
      if (uncompressedImage == null) {
        debugPrint('Failed to decode uncompressed image');
        return;
      }

      // Now resize from the uncompressed version
      final resizedImage = img.copyResizeCropSquare(
        uncompressedImage,
        size: 256,
        interpolation: img.Interpolation.cubic,
      );

      // Save the final resized image with minimal compression
      final finalPath = '$targetDirectory/$modId.png';
      final finalFile = File(finalPath);

      await finalFile.writeAsBytes(
        img.encodePng(
          resizedImage,
          level: 0, // Keep using no compression for best quality
        ),
      );

      // Clean up temp file
      await tempFile.delete();

      debugPrint('Image saved to: $finalPath');
    } catch (e) {
      debugPrint('Error processing image: $e');
    }
  }
}
