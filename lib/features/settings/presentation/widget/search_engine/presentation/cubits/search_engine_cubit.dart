import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/search_engine.dart';
import '../../domain/usecases/get_search_engines.dart';
import '../../domain/usecases/get_current_engine.dart';
import '../../domain/usecases/save_search_engine.dart';
import 'search_engine_state.dart';

class SearchEngineCubit extends Cubit<SearchEngineState> {
  final GetSearchEngines getEngines;
  final GetCurrentEngine getCurrent;
  final SaveSearchEngine saveEngine;

  SearchEngineCubit({
    required this.getEngines,
    required this.getCurrent,
    required this.saveEngine,
  }) : super(SearchEngineState.initial());

  Future<void> load() async {
    emit(state.copyWith(isLoading: true));
    try {
      final engines = await getEngines();
      final current = await getCurrent();
      emit(state.copyWith(
        engines: engines,
        currentEngine: current,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> select(String url) async {
    emit(state.copyWith(isLoading: true));
    try {
      await saveEngine(url);
      final current = (await getEngines())
          .firstWhere((e) => e.url == url, orElse: () => SearchEngine(name: "Custom", url: url));
      emit(state.copyWith(currentEngine: current, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
