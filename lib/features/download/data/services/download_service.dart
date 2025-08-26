import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:uuid/uuid.dart';
import 'package:device_info_plus/device_info_plus.dart';

class DownloadService {
  final Dio _dio = Dio();
  final Uuid _uuid = Uuid();

  /// Request storage permission and return true if granted
  Future<bool> requestStoragePermission() async {
  if (Platform.isAndroid) {
    final androidInfo = await DeviceInfoPlugin().androidInfo;
    final sdkInt = androidInfo.version.sdkInt;

    if (sdkInt <= 29) {
      // Android 10 trở xuống
      final status = await Permission.storage.request();
      return status.isGranted;
    } else if (sdkInt >= 30 && sdkInt <= 32) {
      // Android 11 - 12
      final status = await Permission.manageExternalStorage.request();
      return status.isGranted;
    } else if (sdkInt >= 33) {
      // Android 13 trở lên
      // Nếu bạn chỉ tải ảnh
      final status = await Permission.photos.request();
      return status.isGranted;

      // Nếu tải nhiều loại file (apk/pdf/zip...) thì đổi thành:
      // final status = await Permission.manageExternalStorage.request();
      // return status.isGranted;
    }
  }

  // iOS: không cần xin quyền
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

  // fallback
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
  required String source,
  required String fileName,
  required Function(int progress) onProgress,
  required Function(String error) onError,
}) async {
  try {
    // B1: xin quyền lưu
    final hasPermission = await requestStoragePermission();
    if (!hasPermission) {
      throw Exception('Storage permission denied');
    }

    // B2: xác định thư mục
    final downloadDir = await getDownloadDirectory();
    final uniqueFileName = generateFileName(fileName, source);
    final filePath = '$downloadDir/$uniqueFileName';
    final file = File(filePath);

    if (await file.exists()) {
      await file.delete();
    }

    // B3: nếu là Base64
    if (source.startsWith('data:image')) {
      // Tách header base64
      final regex = RegExp(r'data:image\/[a-zA-Z]+;base64,');
      final cleanedBase64 = source.replaceAll(regex, '');

      // Giải mã base64
      final bytes = base64Decode(cleanedBase64);

      // Ghi ra file
      await file.writeAsBytes(bytes);

      return {
        'success': true,
        'filePath': filePath,
        'fileName': uniqueFileName,
        'fileSize': bytes.length,
        'originalSource': 'base64',
      };
    } else {
      // B4: Nếu là link URL thì dùng Dio như cũ
      await _dio.download(
        source,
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

      if (await file.exists()) {
        final fileSize = await file.length();
        return {
          'success': true,
          'filePath': filePath,
          'fileName': uniqueFileName,
          'fileSize': fileSize,
          'originalSource': source,
        };
      } else {
        throw Exception('File download failed - file not found');
      }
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
