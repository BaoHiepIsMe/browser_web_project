import 'package:browser_web_project/features/history/domain/repositories/history_repository.dart';

class SetHistoryEnabledUseCase {
  final HistoryRepository repository;

  SetHistoryEnabledUseCase(this.repository);

  Future<void> call(bool enabled) async {
    return await repository.setHistoryEnabled(enabled);
  }
} 