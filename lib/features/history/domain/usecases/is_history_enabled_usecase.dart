import 'package:browser_web_project/features/history/domain/repositories/history_repository.dart';

class IsHistoryEnabledUseCase {
  final HistoryRepository repository;

  IsHistoryEnabledUseCase(this.repository);

  Future<bool> call() async {
    return await repository.isHistoryEnabled();
  }
}
