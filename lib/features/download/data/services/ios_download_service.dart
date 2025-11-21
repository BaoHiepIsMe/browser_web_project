import 'dart:io';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

class IOSDownloadService {
  static const _channel = MethodChannel('ios_download_channel');
  final Dio _dio = Dio();

  /// Save image to iOS Photos Library
  Future<bool> saveImageToPhotos(String imageUrl, String fileName) async {
    try {
      debugPrint('🍎 iOS: Saving image to Photos Library: $fileName');
      
      // Download image data
      final response = await _dio.get(
        imageUrl,
        options: Options(responseType: ResponseType.bytes),
      );
      
      final Uint8List imageBytes = Uint8List.fromList(response.data);
      
      // Save to Photos using iOS native method
      final result = await _channel.invokeMethod('saveImageToPhotos', {
        'imageData': imageBytes,
        'fileName': fileName,
      });
      
      debugPrint('🍎 iOS: Save to Photos result: $result');
      return result == true;
    } catch (e) {
      debugPrint('❌ iOS: Error saving to Photos: $e');
      return false;
    }
  }

  /// Save file to iOS Files app (Downloads directory)
  Future<bool> saveFileToDocuments(String fileUrl, String fileName) async {
    try {
      debugPrint('🍎 iOS: Saving file to Downloads: $fileName');
      
      // Sanitize filename
      fileName = _sanitizeFileName(fileName);
      
      // Get iOS Downloads directory
      final directory = await getApplicationDocumentsDirectory();
      final downloadsDir = Directory('${directory.path}/Downloads');
      
      // Create Downloads directory if it doesn't exist
      if (!await downloadsDir.exists()) {
        await downloadsDir.create(recursive: true);
        debugPrint('🍎 iOS: Created Downloads directory');
      }
      
      final filePath = '${downloadsDir.path}/$fileName';
      
      debugPrint('🍎 iOS: Download path: $filePath');
      
      // Download file
      final response = await _dio.download(fileUrl, filePath);
      
      if (response.statusCode == 200) {
        debugPrint('🍎 iOS: Download completed, registering with Files app...');
        
        // Show iOS share sheet to let user choose where to save
        final result = await _channel.invokeMethod('showFileShareSheet', {
          'filePath': filePath,
          'fileName': fileName,
        });
        
        debugPrint('🍎 iOS: Share sheet result: $result');
        
        return true;
      }
      
      return false;
    } catch (e) {
      debugPrint('❌ iOS: Error saving to Documents: $e');
      return false;
    }
  }

  /// Sanitize filename for iOS compatibility
  String _sanitizeFileName(String fileName) {
    // Replace invalid characters with underscores
    String sanitized = fileName.replaceAll(RegExp(r'[<>:"/\\|?*]'), '_');
    
    // Handle Unicode characters properly by encoding to ASCII-safe name
    try {
      // Remove any non-ASCII characters that might cause issues
      sanitized = sanitized.replaceAll(RegExp(r'[^\x00-\x7F]'), '_');
    } catch (e) {
      // If sanitization fails, create a safe filename
      final extension = fileName.split('.').last;
      sanitized = 'file_${DateTime.now().millisecondsSinceEpoch}.$extension';
      debugPrint('Filename sanitization failed, using: $sanitized');
    }
    
    // Limit filename length
    if (sanitized.length > 100) {
      final parts = sanitized.split('.');
      if (parts.length > 1) {
        final extension = parts.last;
        final nameWithoutExt = parts.sublist(0, parts.length - 1).join('.');
        sanitized = '${nameWithoutExt.substring(0, 95)}.$extension';
      } else {
        sanitized = sanitized.substring(0, 100);
      }
    }
    
    return sanitized;
  }

  /// Show iOS native share sheet for file
  Future<bool> shareFile(String filePath) async {
    try {
      final result = await _channel.invokeMethod('shareFile', {
        'filePath': filePath,
      });
      
      return result == true;
    } catch (e) {
      debugPrint('❌ iOS: Error sharing file: $e');
      return false;
    }
  }

  /// Check iOS photo library permission
  Future<bool> checkPhotosPermission() async {
    try {
      final result = await _channel.invokeMethod('checkPhotosPermission');
      return result == true;
    } catch (e) {
      debugPrint('❌ iOS: Error checking Photos permission: $e');
      return false;
    }
  }

  /// Request iOS photo library permission
  Future<bool> requestPhotosPermission() async {
    try {
      final result = await _channel.invokeMethod('requestPhotosPermission');
      return result == true;
    } catch (e) {
      debugPrint('❌ iOS: Error requesting Photos permission: $e');
      return false;
    }
  }

  /// Check if file is an image based on extension
  bool _isImageFile(String fileName) {
    final extension = fileName.toLowerCase().split('.').last;
    return ['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp', 'heic', 'heif'].contains(extension);
  }

  /// Download any type of file with iOS-specific options
  Future<bool> downloadFile(String fileUrl, String fileName) async {
    try {
      // If it's an image, offer both Photos and Files options
      if (_isImageFile(fileName)) {
        return await _downloadImageWithOptions(fileUrl, fileName);
      } else {
        // For non-image files, save to Files app
        return await saveFileToDocuments(fileUrl, fileName);
      }
    } catch (e) {
      print('Error downloading file: $e');
      return false;
    }
  }

  /// Download image with user choice (Photos vs Files)
  Future<bool> _downloadImageWithOptions(String imageUrl, String fileName) async {
    try {
      // Create temp file path
      final tempDir = Directory.systemTemp;
      final filePath = '${tempDir.path}/$fileName';

      // Download file first
      final response = await _dio.download(imageUrl, filePath);
      
      if (response.statusCode != 200) {
        return false;
      }

      // Show iOS native action sheet to choose Photos or Files
      final result = await _channel.invokeMethod<String>('showImageDownloadOptions', {
        'filePath': filePath,
        'fileName': fileName,
      });
      
      // Clean up temp file
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
      }
      
      return result == 'success';
    } catch (e) {
      print('Error downloading image with options: $e');
      return false;
    }
  }
}