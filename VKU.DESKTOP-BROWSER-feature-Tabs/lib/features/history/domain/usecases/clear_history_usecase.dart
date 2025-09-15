import 'package:browser_web_project/features/history/domain/repositories/history_repository.dart';

class ClearHistoryUseCase {
  final HistoryRepository repository;

  ClearHistoryUseCase(this.repository);

  Future<void> call() async {
    return await repository.clearHistory();
  }
} 