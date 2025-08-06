import 'package:browser_web_project/features/history/domain/entities/history_entity.dart';

class HistoryModel extends HistoryEntity {
  const HistoryModel({
    required super.title,
    required super.url,
    required super.timestamp,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      title: json['title'] as String,
      url: json['url'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'url': url,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory HistoryModel.fromEntity(HistoryEntity entity) {
    return HistoryModel(
      title: entity.title,
      url: entity.url,
      timestamp: entity.timestamp,
    );
  }
} 