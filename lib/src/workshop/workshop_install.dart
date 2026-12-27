import 'dart:convert';
import 'dart:io';
import 'dart:isolate' show Isolate;
import 'dart:typed_data' show Uint8List;

import 'package:bson/bson.dart' show BsonBinary, BsonCodec;
import 'package:fixnum/fixnum.dart' show Int64;
import 'package:dio/dio.dart'
    show
        CancelToken,
        Dio,
        DioException,
        DioExceptionType,
        Headers,
        Options;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/downloads/transfer.dart'
    show downloadToMemory, withRetries;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/workshop/workshop_file.dart';
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

enum InstallStatus { installed, current, needsReindex, failed, cancelled }

class InstallResult {
  final InstallStatus status;
  final String? name;
  final String? error;
  const InstallResult(this.status, {this.name, this.error});
}

final _detailsUrl = Uri.parse(
  'https://api.steampowered.com/ISteamRemoteStorage/GetPublishedFileDetails/v1/',
);

/// A null local epoch means an explicit download or forced update.
/// [cancelToken] has no effect anymore once the JSON file is being replaced.
Future<InstallResult> installWorkshopItem({
  required Dio dio,
  required String id,
  required String directory,
  int? localEpoch,
  required Future<void> Function(String) savePreview,
  required Future<String?> Function(String) index,
  required void Function(double) progress,
  CancelToken? cancelToken,
}) async {
  final target = File(p.join(directory, '$id.json'));
  final token = cancelToken ?? CancelToken();
  try {
    if (!RegExp(r'^[0-9]+$').hasMatch(id)) {
      throw FormatException(appText.invalidWorkshopId);
    }
    progress(0.25);
    final response = await withRetries(
      () => dio.postUri<String>(
        _detailsUrl,
        cancelToken: token,
        data: {'itemcount': '1', 'publishedfileids[0]': id},
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          receiveTimeout: const Duration(seconds: 15),
          validateStatus: (status) => status != null && status < 500,
        ),
      ),
      cancelToken: token,
    ).onError<DioException>(
      (error, _) => throw HttpException(
          appText.workshopHttpError('${error.response!.statusCode}')),
      test: (error) => error.type == DioExceptionType.badResponse,
    );
    if (response.statusCode != 200) {
      throw HttpException(appText.workshopHttpError('${response.statusCode}'));
    }
    final data = jsonDecode(response.data ?? '');
    if (data
        case {'response': {'publishedfiledetails': [final Map details, ...]}}) {
      if (details['consumer_app_id'] != 286160 ||
          (details['publishedfileid'] ?? id).toString() != id ||
          (details['result'] ?? 1) != 1) {
        throw FormatException(appText.notATabletopMod);
      }
      final epoch = details['time_updated'];
      if (epoch is! int || epoch <= 0) {
        throw FormatException(appText.workshopUpdateTimeUnavailable);
      }
      // TTS Date and EpochTime may differ slightly.
      if (localEpoch != null && epoch - localEpoch <= 60) {
        return const InstallResult(InstallStatus.current);
      }
      progress(0.5);
      final fileUrl = details['file_url'];
      if (fileUrl is! String || fileUrl.isEmpty) {
        throw FormatException(appText.workshopFileUnavailable);
      }
      final bytes = await _download(
          dio, fileUrl, token, (fraction) => progress(0.5 + fraction / 4));
      final content =
          await _convertInWorker(bytes, epoch, details['title'] as String?);
      if (token.isCancelled) {
        return const InstallResult(InstallStatus.cancelled);
      }
      await _replaceInWorker(target, content);
      progress(0.75);
      if (details['preview_url'] case final String preview) {
        try {
          await savePreview(preview);
        } on Exception {
          // A thumbnail is optional. Still index the saved JSON.
        }
      }
    } else {
      throw FormatException(appText.notOnWorkshop);
    }
  } on DioException catch (error) {
    return error.type == DioExceptionType.cancel
        ? const InstallResult(InstallStatus.cancelled)
        : InstallResult(InstallStatus.failed, error: failureReason(error));
  } catch (error) {
    return InstallResult(InstallStatus.failed, error: failureReason(error));
  }
  try {
    final name = await index(target.path);
    if (name != null) return InstallResult(InstallStatus.installed, name: name);
  } catch (error) {
    return InstallResult(InstallStatus.needsReindex,
        error: appText.savedRefreshReason(failureReason(error)));
  }
  return InstallResult(InstallStatus.needsReindex,
      error: appText.savedRefreshToFinish);
}

Future<Uint8List> _download(Dio dio, String fileUrl, CancelToken cancelToken,
    void Function(double) onProgress) async {
  try {
    return await downloadToMemory(dio, fileUrl,
        cancelToken: cancelToken, onProgress: onProgress);
  } on DioException catch (error) {
    if (error.type != DioExceptionType.badResponse) rethrow;
    throw HttpException(appText.bsonDownloadFailed(fileUrl));
  }
}

// Large mods take seconds, in which the window couldn't react. These are
// functions of their own because a closure would also send the HTTP client.
Future<String> _convertInWorker(
        Uint8List bytes, int timeUpdated, String? title) =>
    Isolate.run(() => convertWorkshopData(bytes, timeUpdated, title));

Future<void> _replaceInWorker(File target, String content) =>
    Isolate.run(() => replaceWorkshopJson(target, content));

String convertWorkshopData(Uint8List bytes, int timeUpdated, String? title) {
  final decodedData = BsonCodec.deserialize(BsonBinary.from(bytes));
  decodedData.removeWhere((key, value) => value is BsonBinary);
  if (decodedData.isEmpty) throw FormatException(appText.emptyWorkshopData);
  if (title != null && title.isNotEmpty) decodedData['SaveName'] = title;
  // Keep the timestamp near the start for the library header reader.
  final entries = decodedData.entries;
  final ordered = <String, dynamic>{
    entries.first.key: entries.first.value,
    'EpochTime': timeUpdated,
    for (final entry in entries.skip(1))
      if (entry.key != 'EpochTime') entry.key: entry.value,
  };
  return JsonEncoder.withIndent('  ', (object) {
    if (object is Int64) return object.toString();
    // JSON has no numbers for these: NaN, Infinity and -Infinity.
    if (object is double && !object.isFinite) return '$object';
    return object;
  }).convert(ordered);
}
