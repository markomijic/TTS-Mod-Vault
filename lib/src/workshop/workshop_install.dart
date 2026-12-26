import 'dart:convert';
import 'dart:io';
import 'dart:typed_data' show Uint8List;

import 'package:bson/bson.dart' show BsonBinary, BsonCodec;
import 'package:fixnum/fixnum.dart' show Int64;
import 'package:dio/dio.dart' show Dio, Headers, Options, ResponseType;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/workshop/workshop_file.dart';

enum InstallStatus { installed, current, needsReindex, failed }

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
Future<InstallResult> installWorkshopItem({
  required Dio dio,
  required String id,
  required String directory,
  int? localEpoch,
  required Future<void> Function(String) savePreview,
  required Future<String?> Function(String) index,
  required void Function(double) progress,
}) async {
  final target = File(p.join(directory, '$id.json'));
  try {
    if (!RegExp(r'^[0-9]+$').hasMatch(id)) {
      throw const FormatException('Invalid Workshop ID');
    }
    progress(0.25);
    final response = await dio.postUri<String>(
      _detailsUrl,
      data: {'itemcount': '1', 'publishedfileids[0]': id},
      options: Options(
        contentType: Headers.formUrlEncodedContentType,
        receiveTimeout: const Duration(seconds: 15),
        validateStatus: (_) => true,
      ),
    );
    if (response.statusCode != 200) {
      throw HttpException('Workshop returned HTTP ${response.statusCode}');
    }
    final data = jsonDecode(response.data ?? '');
    if (data
        case {'response': {'publishedfiledetails': [final Map details, ...]}}) {
      if (details['consumer_app_id'] != 286160 ||
          (details['publishedfileid'] ?? id).toString() != id ||
          (details['result'] ?? 1) != 1) {
        throw const FormatException('Not an available Tabletop Simulator mod');
      }
      final epoch = details['time_updated'];
      if (epoch is! int || epoch <= 0) {
        throw const FormatException('Workshop update time unavailable');
      }
      // TTS Date and EpochTime may differ slightly.
      if (localEpoch != null && epoch - localEpoch <= 60) {
        return const InstallResult(InstallStatus.current);
      }
      progress(0.5);
      final fileUrl = details['file_url'];
      if (fileUrl is! String || fileUrl.isEmpty) {
        throw const FormatException('Workshop file unavailable');
      }
      final content =
          await _convert(dio, fileUrl, epoch, details['title'] as String?);
      await replaceWorkshopJson(target, content);
      progress(0.75);
      if (details['preview_url'] case final String preview) {
        try {
          await savePreview(preview);
        } on Exception {
          // A thumbnail is optional. Still index the saved JSON.
        }
      }
    } else {
      throw const FormatException('Mod is not available on the Workshop');
    }
  } catch (error) {
    return InstallResult(InstallStatus.failed, error: failureReason(error));
  }
  try {
    final name = await index(target.path);
    if (name != null) return InstallResult(InstallStatus.installed, name: name);
  } catch (error) {
    return InstallResult(InstallStatus.needsReindex,
        error: 'JSON saved. Refresh the library: ${failureReason(error)}');
  }
  return const InstallResult(InstallStatus.needsReindex,
      error: 'JSON saved. Refresh the library to finish indexing.');
}

Future<String> _convert(
    Dio dio, String fileUrl, int timeUpdated, String? title) async {
  final response = await dio.get<Uint8List>(
    fileUrl,
    options: Options(
      responseType: ResponseType.bytes,
      receiveTimeout: const Duration(seconds: 60),
      validateStatus: (_) => true,
    ),
  );
  final bytes = response.data;
  if (response.statusCode != 200 || bytes == null) {
    throw HttpException('Failed to download BSON from $fileUrl');
  }
  final decodedData = BsonCodec.deserialize(BsonBinary.from(bytes));
  decodedData.removeWhere((key, value) => value is BsonBinary);
  if (decodedData.isEmpty) throw const FormatException('Empty Workshop data');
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
    if (object is double && object.isInfinite) return 'Infinity';
    return object;
  }).convert(ordered);
}
