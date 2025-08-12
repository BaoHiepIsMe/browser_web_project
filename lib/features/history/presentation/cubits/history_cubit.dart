import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/history_entity.dart';
import '../../domain/usecases/add_history_usecase.dart';
import '../../domain/usecases/get_history_usecase.dart';
import '../../domain/usecases/remove_history_usecase.dart';
import '../../domain/usecases/clear_history_usecase.dart';
import '../../domain/usecases/is_history_enabled_usecase.dart';
import '../../domain/usecases/set_history_enabled_usecase.dart';

part 'history_state.dart';             
part 'history_cubit.freezed.dart'; 

class HistoryCubit extends Cubit<HistoryState> {
  final AddHistoryUseCase addHistory;
  final RemoveHistoryUseCase removeHistory;
  final GetHistoryUseCase getHistory;
  final ClearHistoryUseCase clearHistory;
  final IsHistoryEnabledUseCase isHistoryEnabled;
  final SetHistoryEnabledUseCase setHistoryEnabled;

  HistoryCubit({
    required this.addHistory,
    required this.removeHistory,
    required this.getHistory,
    required this.clearHistory,
    required this.isHistoryEnabled,
    required this.setHistoryEnabled,
  }) : super(const HistoryState.initial());

  Future<void> loadHistory() async {
    emit(const HistoryState.loading());
    try {
      final items = await getHistory();
      final enabled = await isHistoryEnabled();
      emit(HistoryState.loaded(items: items, enabled: enabled));
    } catch (e) {
      emit(HistoryState.error(e.toString()));
    }
  }

  Future<void> add(HistoryEntity history) async {
    // Check if history is enabled before adding
    final enabled = await isHistoryEnabled();
    if (enabled) {
      await addHistory(history);
      await loadHistory();
    }
  }

  Future<void> remove(String url) async {
    // Check if history is enabled before removing
    final enabled = await isHistoryEnabled();
    if (enabled) {
      await removeHistory(url);
      await loadHistory();
    }
  }

  Future<void> clearAllHistory() async {
    // Check if history is enabled before clearing
    final enabled = await isHistoryEnabled();
    if (enabled) {
      await clearHistory();
      await loadHistory();
    }
  }

  Future<void> toggleEnable(bool enabled) async {
    await setHistoryEnabled(enabled);
    await loadHistory();
  }
} 