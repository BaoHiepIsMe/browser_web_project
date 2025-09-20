import 'package:browser_web_project/features/download/domain/repositories/image_download_repository.dart';

class GenerateImageFileNameUseCase {
  final ImageDownloadRepository repository;

  GenerateImageFileNameUseCase(this.repository);

  Future<String> call(String imageUrl) async {
    return await repository.generateImageFileName(imageUrl);
  }
}
