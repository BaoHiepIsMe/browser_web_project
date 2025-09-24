import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:browser_web_project/features/download/domain/entities/image_download_entity.dart';
import 'package:browser_web_project/features/download/domain/usecases/download_image_usecase.dart';
import 'package:browser_web_project/features/download/domain/usecases/generate_image_filename_usecase.dart';
import 'package:browser_web_project/features/download/domain/usecases/request_storage_permission_usecase.dart';

class ImageDownloadService {
  final DownloadImageUseCase downloadImageUseCase;
  final GenerateImageFileNameUseCase generateImageFileNameUseCase;
  final RequestStoragePermissionUseCase requestStoragePermissionUseCase;

  ImageDownloadService({
    required this.downloadImageUseCase,
    required this.generateImageFileNameUseCase,
    required this.requestStoragePermissionUseCase,
  });

  Future<bool> downloadImage(
    String imageUrl, {
    required BuildContext context,
  }) async {
    try {
      // Check permission first
      final hasPermission = await requestStoragePermissionUseCase();
      if (!hasPermission) {
        _showSnackBar(context, '❌ Quyền lưu trữ bị từ chối');
        return false;
      }

      debugPrint("📥 Starting enhanced image download: $imageUrl");

      // Generate filename
      final fileName = await generateImageFileNameUseCase(imageUrl);

      debugPrint("📁 Generated filename: $fileName");

      // Create download entity
      final imageDownload = ImageDownloadEntity(
        url: imageUrl,
        fileName: fileName,
        createdAt: DateTime.now(),
      );

      // Download image
      final success = await downloadImageUseCase(
        imageDownload,
        context: context,
      );

      if (success) {
        _showSnackBar(
          context,
          '✅ Đang tải $fileName...',
          backgroundColor: Colors.green,
        );
        return true;
      } else {
        _showSnackBar(
          context,
          '❌ Không thể tải ảnh',
          backgroundColor: Colors.red,
        );
        return false;
      }
    } catch (e) {
      debugPrint('❌ Enhanced download error: $e');
      _showSnackBar(
        context,
        '❌ Lỗi tải ảnh: ${e.toString()}',
        backgroundColor: Colors.red,
      );
      return false;
    }
  }

  void showImageDownloadDialog(
    String imageSrc, {
    required BuildContext context,
  }) {
    showDialog(
      context: context,
      builder: (_) {
        Widget imagePreview;

        if (imageSrc.startsWith("data:image")) {
          final base64Data = imageSrc.split(",").last;
          final bytes = base64Decode(base64Data);
          imagePreview = Image.memory(bytes, fit: BoxFit.cover);
        } else {
          imagePreview = Image.network(imageSrc, fit: BoxFit.cover);
        }

        return AlertDialog(
          title: const Text("Ảnh được chọn"),
          content: SizedBox(width: 200, height: 200, child: imagePreview),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Hủy"),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                await downloadImage(imageSrc, context: context);
              },
              child: const Text("Tải xuống"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                copyImageUrl(imageSrc, context: context);
              },
              child: const Text("Copy URL"),
            ),
          ],
        );
      },
    );
  }

  void copyImageUrl(String imageUrl, {required BuildContext context}) {
    _showSnackBar(context, 'Đã copy URL ảnh');
  }

  void _showSnackBar(
    BuildContext context,
    String message, {
    Color? backgroundColor,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: backgroundColor),
    );
  }
}
