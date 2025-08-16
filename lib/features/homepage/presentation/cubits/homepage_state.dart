import 'package:freezed_annotation/freezed_annotation.dart';

part 'homepage_state.freezed.dart';

@freezed
class HomepageState with _$HomepageState {
  const factory HomepageState.initial() = _Initial;
  const factory HomepageState.loading() = _Loading;
  const factory HomepageState.loaded(String url) = _Loaded;
  const factory HomepageState.error(String message) = _Error;
}
