import 'package:flutter/material.dart';
import 'package:browser_web_project/features/download/domain/entities/image_download_entity.dart';
import 'package:browser_web_project/features/download/domain/repositories/image_download_repository.dart';

class DownloadImageUseCase {
  final ImageDownloadRepository repository;

  DownloadImageUseCase(this.repository);

  Future<bool> call(
    ImageDownloadEntity imageDownload, {
    required BuildContext context,
  }) async {
    return await repository.downloadImage(imageDownload, context: context);
  }
}
