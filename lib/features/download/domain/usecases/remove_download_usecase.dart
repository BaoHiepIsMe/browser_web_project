import 'package:browser_web_project/features/download/domain/repositories/download_repository.dart';

class RemoveDownloadUseCase {
  final DownloadRepository repository;

  RemoveDownloadUseCase(this.repository);

  Future<void> call(String id) async {
    return await repository.removeDownload(id);
  }
}
