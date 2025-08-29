part of 'tab_cubit.dart';

@freezed
class TabState with _$TabState {
  const factory TabState.initial() = _Initial;
  const factory TabState.loading() = _Loading;
  const factory TabState.success(List<TabEntity> tabs) = _Success;
  const factory TabState.failure(String message) = _Failure;
  const factory TabState.setGrid(int grid) = _SetGrid; 
}
