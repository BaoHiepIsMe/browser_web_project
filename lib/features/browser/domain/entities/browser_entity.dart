class BrowserEntity {
  final String url;
  final String title;
  final double zoomLevel;
  final bool isLoading;
  final int progress;
  final bool canGoBack;
  final bool canGoForward;
  final bool isFullScreen;

  const BrowserEntity({
    required this.url,
    required this.title,
    required this.zoomLevel,
    required this.isLoading,
    required this.progress,
    required this.canGoBack,
    required this.canGoForward,
    required this.isFullScreen,
  });

  BrowserEntity copyWith({
    String? url,
    String? title,
    double? zoomLevel,
    bool? isLoading,
    int? progress,
    bool? canGoBack,
    bool? canGoForward,
    bool? isFullScreen,
  }) {
    return BrowserEntity(
      url: url ?? this.url,
      title: title ?? this.title,
      zoomLevel: zoomLevel ?? this.zoomLevel,
      isLoading: isLoading ?? this.isLoading,
      progress: progress ?? this.progress,
      canGoBack: canGoBack ?? this.canGoBack,
      canGoForward: canGoForward ?? this.canGoForward,
      isFullScreen: isFullScreen ?? this.isFullScreen,
    );
  }
}
