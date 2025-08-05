part of 'browser_cubit.dart';

@freezed
class BrowserState with _$BrowserState {
  const factory BrowserState.initial() = _Initial;
  const factory BrowserState.loading() = _Loading;
  const factory BrowserState.loaded(BrowserEntity browserEntity) = _Loaded;
  const factory BrowserState.error(String message) = _Error;
}
