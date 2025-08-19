import 'package:browser_web_project/features/download/domain/repositories/download_repository.dart';

class ResumeDownloadUseCase {
  final DownloadRepository repository;

  ResumeDownloadUseCase(this.repository);

  Future<void> call(String id) async {
    return await repository.resumeDownload(id);
  }
}
