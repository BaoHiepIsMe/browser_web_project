import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:uuid/uuid.dart';
import 'package:device_info_plus/device_info_plus.dart';

class DownloadService {
  static final DownloadService _instance = DownloadService._internal();
  factory DownloadService() => _instance;
  DownloadService._internal();

  final Map<String, CancelToken> _cancelTokens = {};
  final Dio _dio = Dio();
  final Uuid _uuid = Uuid();

  final Map<String, int> _pausedBytes = {}; // lưu số bytes đã tải khi pause
  final Map<String, String> _filePath = {};

  /// Request storage permission
  Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      final sdkInt = androidInfo.version.sdkInt;

      if (sdkInt <= 29) {
        final status = await Permission.storage.request();
        return status.isGranted;
      } else if (sdkInt >= 30 && sdkInt <= 32) {
        final status = await Permission.manageExternalStorage.request();
        return status.isGranted;
      } else if (sdkInt >= 33) {
        final status = await Permission.manageExternalStorage.request();
        return status.isGranted;
      }
    }
    return true;
  }

  /// Get the download directory path
  Future<String> getDownloadDirectory() async {
    if (Platform.isAndroid) {
      final dir = Directory('/storage/emulated/0/Download');
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
      return dir.path;
    } else if (Platform.isIOS) {
      final directory = await getApplicationDocumentsDirectory();
      final downloadDir = Directory('${directory.path}/Downloads');
      if (!await downloadDir.exists()) {
        await downloadDir.create(recursive: true);
      }
      return downloadDir.path;
    }

    final directory = await getApplicationDocumentsDirectory();
    final downloadDir = Directory('${directory.path}/Downloads');
    if (!await downloadDir.exists()) {
      await downloadDir.create(recursive: true);
    }
    return downloadDir.path;
  }

  /// Generate unique filename
  String generateFileName(String originalName, String url) {
    try {
      // Try to decode the filename if it's URL encoded
      String decodedName = originalName;
      try {
        decodedName = Uri.decodeComponent(originalName);
      } catch (e) {
        debugPrint('Failed to URI decode filename: $e');
        try {
          // Try to decode as UTF-8
          final bytes = originalName.codeUnits;
          decodedName = utf8.decode(bytes, allowMalformed: true);
        } catch (e) {
          debugPrint('Failed to UTF-8 decode filename: $e');
          // Keep original name if decoding fails
        }
      }

      final extension =
          decodedName.contains('.') ? '.${decodedName.split('.').last}' : '';
      final baseName =
          decodedName.contains('.')
              ? decodedName.substring(0, decodedName.lastIndexOf('.'))
              : decodedName;

      return '${baseName}_${_uuid.v4().substring(0, 8)}$extension';
    } catch (e) {
      debugPrint('Error generating filename: $e');
      // Fallback to a simple name with UUID
      return 'download_${_uuid.v4().substring(0, 8)}';
    }
  }

  /// Start or resume download
  Future<Map<String, dynamic>> downloadFile({
    required String source,
    required String fileName,
    required String downloadId,
    required Function(int progress, int received, int total) onProgress,
    required Function(int fileSize) onFileSize,
    required Function(int downloadedBytes) onDownloadedBytes,
    required Function(String error) onError,
  }) async {
    final completer = Completer<Map<String, dynamic>>();

    try {
      final hasPermission = await requestStoragePermission();
      if (!hasPermission) {
        throw Exception('Storage permission denied');
      }

      final downloadDir = await getDownloadDirectory();
      final uniqueFileName = generateFileName(fileName, source);
      final filePath = _filePath[downloadId] ?? '$downloadDir/$uniqueFileName';
      _filePath[downloadId] = filePath;
      final file = File(filePath);

      if (source.startsWith('data:')) {
        // Xử lý Base64
        final base64Data = source.split(',').last;
        final bytes = base64Decode(base64Data);
        await file.writeAsBytes(bytes);
        onProgress(100, bytes.length, bytes.length);
        onFileSize(bytes.length);
        onDownloadedBytes(bytes.length);

        completer.complete({
          'success': true,
          'filePath': filePath,
          'fileName': uniqueFileName,
          'originalSource': source,
        });
        return completer.future;
      }

      // === Xử lý URL như hiện tại ===
      String finalUrl = source;
      try {
        final headResponse = await _dio.head(
          source,
          options: Options(
            followRedirects: false,
            validateStatus: (s) => s! < 400,
          ),
        );
        if (headResponse.statusCode == 301 || headResponse.statusCode == 302) {
          finalUrl = headResponse.headers.value('location') ?? source;
        }
      } catch (e) {
        finalUrl = source;
      }

      int downloadedBytes = 0;
      if (await file.exists()) {
        downloadedBytes = await file.length();
      }

      final cancelToken = CancelToken();
      _cancelTokens[downloadId] = cancelToken;

      final response = await _dio.get<ResponseBody>(
        finalUrl,
        options: Options(
          responseType: ResponseType.stream,
          headers:
              downloadedBytes > 0 ? {"Range": "bytes=$downloadedBytes-"} : {},
        ),
        cancelToken: cancelToken,
      );

      final totalBytes =
          int.tryParse(
            response.headers.value(HttpHeaders.contentLengthHeader) ?? '',
          ) ??
          0;
      final realTotal = totalBytes + downloadedBytes;

      final raf = file.openSync(mode: FileMode.append);
      int received = downloadedBytes;
      onDownloadedBytes(downloadedBytes);

      response.data!.stream.listen(
        (chunk) {
          raf.writeFromSync(chunk);
          received += chunk.length;
          onDownloadedBytes(received);
          if (realTotal > 0) {
            final progress = ((received / realTotal) * 100).round();
            onProgress(progress, received, realTotal);
            onFileSize(realTotal);
          } else {
            onProgress(-1, received, realTotal);
            onFileSize(realTotal);
          }
        },
        onDone: () async {
          await raf.close();
          completer.complete({
            'success': true,
            'filePath': filePath,
            'fileName': uniqueFileName,
            'originalSource': finalUrl,
          });
        },
        onError: (e) async {
          await raf.close();
          if (e is DioException && CancelToken.isCancel(e)) {
            _pausedBytes[downloadId] = received;
            completer.complete({'success': false, 'paused': true});
          } else {
            onError(e.toString());
            completer.complete({'success': false, 'error': e.toString()});
          }
        },
        cancelOnError: true,
      );

      return await completer.future;
    } catch (e) {
      onError(e.toString());
      return {'success': false, 'error': e.toString()};
    }
  }

  /// Pause download

  Future<void> pauseDownload(String downloadId) async {
    debugPrint(
      "Pause called - id: $downloadId, token: ${_cancelTokens[downloadId]}",
    );

    if (_cancelTokens.containsKey(downloadId)) {
      _cancelTokens[downloadId]?.cancel("Paused");
      _cancelTokens.remove(downloadId);

      // ✅ Lưu lại trạng thái paused bytes
      final file = File(_filePath[downloadId]!);
      if (await file.exists()) {
        final pausedBytes = await file.length();
        _pausedBytes[downloadId] = pausedBytes;
        debugPrint("Download $downloadId paused at $pausedBytes bytes");
      }

      // ✅ Emit trạng thái paused ra ngoài Cubit/UI
      // Ví dụ nếu bạn dùng callback hoặc Cubit:
      // onPaused?.call(downloadId, _pausedBytes[downloadId] ?? 0);
    }
  }

  /// Cancel download (xóa file luôn)
  /// Cancel download
  /// [deleteFile] = true nếu muốn xóa file đang download
  Future<void> cancelDownload(
    String downloadId, {
    bool deleteFile = true,
  }) async {
    // 1. Hủy request đang chạy
    if (_cancelTokens.containsKey(downloadId)) {
      _cancelTokens[downloadId]?.cancel("Canceled");
      _cancelTokens.remove(downloadId);
      debugPrint("Download $downloadId canceled (request stopped)");
    }

    // 2. Xóa thông tin paused bytes
    _pausedBytes.remove(downloadId);

    // 3. Xóa file nếu cần
    if (deleteFile && _filePath.containsKey(downloadId)) {
      final file = File(_filePath[downloadId]!);
      if (await file.exists()) {
        await file.delete();
        debugPrint("Download $downloadId canceled (file deleted)");
      }
      _filePath.remove(downloadId);
    }
  }

  Future<int?> getFileSize(String url) async {
    try {
      final response = await _dio.head(url);
      final contentLength = response.headers.value('content-length');
      if (contentLength != null) {
        return int.tryParse(contentLength);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
