import 'package:browser_web_project/features/browser/domain/entities/browser_entity.dart';

class BrowserModel extends BrowserEntity {
  const BrowserModel({
    required super.url,
    required super.title,
    required super.zoomLevel,
    required super.isLoading,
    required super.progress,
    required super.canGoBack,
    required super.canGoForward,
    required super.isFullScreen,
  });

  factory BrowserModel.fromEntity(BrowserEntity entity) {
    return BrowserModel(
      url: entity.url,
      title: entity.title,
      zoomLevel: entity.zoomLevel,
      isLoading: entity.isLoading,
      progress: entity.progress,
      canGoBack: entity.canGoBack,
      canGoForward: entity.canGoForward,
      isFullScreen: entity.isFullScreen,
    );
  }

  factory BrowserModel.initial() {
    return const BrowserModel(
      url: 'https://www.google.com',
      title: '',
      zoomLevel: 1.0,
      isLoading: false,
      progress: 0,
      canGoBack: false,
      canGoForward: false,
      isFullScreen: false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'title': title,
      'zoomLevel': zoomLevel,
      'isLoading': isLoading,
      'progress': progress,
      'canGoBack': canGoBack,
      'canGoForward': canGoForward,
      'isFullScreen': isFullScreen,
    };
  }

  factory BrowserModel.fromJson(Map<String, dynamic> json) {
    return BrowserModel(
      url: json['url'] ?? '',
      title: json['title'] ?? '',
      zoomLevel: json['zoomLevel']?.toDouble() ?? 1.0,
      isLoading: json['isLoading'] ?? false,
      progress: json['progress'] ?? 0,
      canGoBack: json['canGoBack'] ?? false,
      canGoForward: json['canGoForward'] ?? false,
      isFullScreen: json['isFullScreen'] ?? false,
    );
  }
}
