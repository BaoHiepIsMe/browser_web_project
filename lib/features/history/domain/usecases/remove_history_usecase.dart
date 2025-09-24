import 'package:browser_web_project/features/history/domain/repositories/history_repository.dart';

class RemoveHistoryUseCase {
  final HistoryRepository repository;

  RemoveHistoryUseCase(this.repository);

  Future<void> call(String url) async {
    return await repository.removeHistory(url);
  }
}
