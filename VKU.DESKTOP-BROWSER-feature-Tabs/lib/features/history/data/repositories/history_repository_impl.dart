import 'package:browser_web_project/features/history/domain/entities/history_entity.dart';
import 'package:browser_web_project/features/history/domain/repositories/history_repository.dart';
import 'package:browser_web_project/features/history/data/datasource/history_local_data_source.dart';
import 'package:browser_web_project/features/history/data/model/history_model.dart';

class HistoryRepositoryImpl implements HistoryRepository {
  final HistoryLocalDataSource localDataSource;

  HistoryRepositoryImpl(this.localDataSource);

  @override
  Future<void> addHistory(HistoryEntity history) async {
    final historyModel = HistoryModel.fromEntity(history);
    await localDataSource.addHistory(historyModel);
  }

  @override
  Future<void> removeHistory(String url) async {
    await localDataSource.removeHistory(url);
  }

  @override
  Future<List<HistoryEntity>> getHistory() async {
    final historyModels = await localDataSource.getHistory();
    return historyModels;
  }

  @override
  Future<void> clearHistory() async {
    await localDataSource.clearHistory();
  }

  @override
  Future<bool> isHistoryEnabled() async {
    return await localDataSource.isHistoryEnabled();
  }

  @override
  Future<void> setHistoryEnabled(bool enabled) async {
    await localDataSource.setHistoryEnabled(enabled);
  }
} 