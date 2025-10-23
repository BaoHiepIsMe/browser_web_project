import '../../domain/entities/app_icon.dart';

class AppIconState {
  final List<AppIcon> icons;
  final bool isLoading;
  final String? error;
  final String currentAlias;

  const AppIconState({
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

  factory AppIconState.initial() => const AppIconState(
        icons: [],
        currentAlias: "IconDefault",
      );
}
