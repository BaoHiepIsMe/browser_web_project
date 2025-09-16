import 'package:browser_web_project/features/history/domain/entities/history_entity.dart';

abstract class HistoryRepository {
  Future<void> addHistory(HistoryEntity history);
  Future<void> removeHistory(String url);
  Future<List<HistoryEntity>> getHistory();
  Future<void> clearHistory();
  Future<bool> isHistoryEnabled();
  Future<void> setHistoryEnabled(bool enabled);
} 