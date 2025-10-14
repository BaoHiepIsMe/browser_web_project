class AppIcon {
  final String title;
  final String image;
  final String alias;

  AppIcon({
    required this.title,
    required this.image,
    required this.alias,
  });
}

class AppIconState {
  final List<AppIcon> icons;
  final bool isLoading;
  final String? error;
  final String currentAlias;

  AppIconState({
    required this.icons,
    required this.currentAlias,
    this.isLoading = false,
    this.error,
  });

  AppIconState copyWith({
    List<AppIcon>? icons,
    bool? isLoading,
    String? error,
    bool clearError = false,
    String? currentAlias,
  }) {
    return AppIconState(
      icons: icons ?? this.icons,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      currentAlias: currentAlias ?? this.currentAlias,
    );
  }

  factory AppIconState.initial() {
    return AppIconState(
      icons: const [],
      currentAlias: "IconDefault",
    );
  }
}