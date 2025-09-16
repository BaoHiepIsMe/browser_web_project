import 'package:browser_web_project/features/download/domain/entities/download_entity.dart';
import 'package:browser_web_project/features/download/domain/repositories/download_repository.dart';

class GetDownloadsUseCase {
  final DownloadRepository repository;

  GetDownloadsUseCase(this.repository);

  Future<List<DownloadEntity>> call() async {
    return await repository.getDownloads();
  }
}
