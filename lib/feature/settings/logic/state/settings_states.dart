import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_states.freezed.dart';

@freezed
class SettingsStates<T> with _$SettingsStates<T> {
  const factory SettingsStates.initial() = _Initial;
  const factory SettingsStates.loading() = SettingsStatesLoading;
  const factory SettingsStates.success(T data) = SettingsStatesSuccess<T>;
  const factory SettingsStates.error({required String error}) =
      SettingsStatesError;
}
