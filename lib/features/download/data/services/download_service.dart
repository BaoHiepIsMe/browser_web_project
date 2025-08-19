import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:uuid/uuid.dart';

class DownloadService {
  final Dio _dio = Dio();
  final Uuid _uuid = Uuid();

  /// Request storage permission and return true if granted
  Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      final status = await Permission.storage.request();
      return status.isGranted;
    }
    return true; // iOS doesn't need explicit storage permission
  }

  /// Get the download directory path
  Future<String> getDownloadDirectory() async {
    if (Platform.isAndroid) {
      final directory = await getExternalStorageDirectory();
      if (directory != null) {
        final downloadDir = Directory('${directory.path}/Downloads');
        if (!await downloadDir.exists()) {
          await downloadDir.create(recursive: true);
        }
        return downloadDir.path;
      }
    } else if (Platform.isIOS) {
      final directory = await getApplicationDocumentsDirectory();
      final downloadDir = Directory('${directory.path}/Downloads');
      if (!await downloadDir.exists()) {
        await downloadDir.create(recursive: true);
      }
      return downloadDir.path;
    }
    
    // Fallback to app documents directory
    final directory = await getApplicationDocumentsDirectory();
    final downloadDir = Directory('${directory.path}/Downloads');
    if (!await downloadDir.exists()) {
      await downloadDir.create(recursive: true);
    }
    return downloadDir.path;
  }

  /// Generate a unique filename to avoid conflicts
  String generateFileName(String originalName, String url) {
    final extension = originalName.contains('.') 
        ? '.${originalName.split('.').last}' 
        : '';
    final baseName = originalName.contains('.') 
        ? originalName.substring(0, originalName.lastIndexOf('.'))
        : originalName;
    
    return '${baseName}_${_uuid.v4().substring(0, 8)}$extension';
  }

  /// Download a file from URL and save it to the phone
  Future<Map<String, dynamic>> downloadFile({
    required String url,
    required String fileName,
    required Function(int progress) onProgress,
    required Function(String error) onError,
  }) async {
    try {
      // Request permission first
      final hasPermission = await requestStoragePermission();
      if (!hasPermission) {
        throw Exception('Storage permission denied');
      }

      // Get download directory
      final downloadDir = await getDownloadDirectory();
      final uniqueFileName = generateFileName(fileName, url);
      final filePath = '$downloadDir/$uniqueFileName';

      // Create file
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
      }

      // Download file with progress tracking
      await _dio.download(
        url,
        filePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            final progress = ((received / total) * 100).round();
            onProgress(progress);
          }
        },
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: true,
          validateStatus: (status) {
            return status != null && status < 500;
          },
        ),
      );

      // Verify file was downloaded
      if (await file.exists()) {
        final fileSize = await file.length();
        return {
          'success': true,
          'filePath': filePath,
          'fileName': uniqueFileName,
          'fileSize': fileSize,
          'originalUrl': url,
        };
      } else {
        throw Exception('File download failed - file not found');
      }
    } catch (e) {
      onError(e.toString());
      return {
        'success': false,
        'error': e.toString(),
      };
    }
  }

  /// Get file size from URL without downloading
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

  /// Cancel ongoing download
  void cancelDownload() {
    _dio.close();
  }
}
