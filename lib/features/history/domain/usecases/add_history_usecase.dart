import 'package:browser_web_project/features/history/domain/entities/history_entity.dart';
import 'package:browser_web_project/features/history/domain/repositories/history_repository.dart';

class AddHistoryUseCase {
  final HistoryRepository repository;

  AddHistoryUseCase(this.repository);

  Future<void> call(HistoryEntity history) async {
    return await repository.addHistory(history);
  }
} 