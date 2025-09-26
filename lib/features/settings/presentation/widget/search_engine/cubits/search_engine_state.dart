class SearchEngine {
  final String name;
  final String url;

  SearchEngine({required this.name, required this.url});
}
class SearchEngineState {
  final List<SearchEngine> engines;
  final SearchEngine? currentEngine;
  final bool isLoading;
  final String? error;

  SearchEngineState({
    required this.engines,
    required this.currentEngine,
    required this.isLoading,
    required this.error,
  });

  factory SearchEngineState.initial() {
    return SearchEngineState(
      engines: [],
      currentEngine: null,
      isLoading: false,
      error: null,
    );
  }

  SearchEngineState copyWith({
    List<SearchEngine>? engines,
    SearchEngine? currentEngine,
    bool? isLoading,
    String? error,
  }) {
    return SearchEngineState(
      engines: engines ?? this.engines,
      currentEngine: currentEngine ?? this.currentEngine,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}