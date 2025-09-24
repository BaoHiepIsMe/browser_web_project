import 'package:browser_web_project/features/history/data/model/history_model.dart';

abstract class HistoryLocalDataSource {
  Future<void> addHistory(HistoryModel history);
  Future<void> removeHistory(String url);
  Future<List<HistoryModel>> getHistory();
  Future<void> clearHistory();
  Future<bool> isHistoryEnabled();
  Future<void> setHistoryEnabled(bool enabled);
}
