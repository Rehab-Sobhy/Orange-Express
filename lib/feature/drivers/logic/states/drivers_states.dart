import 'package:freezed_annotation/freezed_annotation.dart';

part 'drivers_states.freezed.dart';

@freezed
class DriversStates<T> with _$DriversStates<T> {
  const factory DriversStates.initial() = _Initial;
  const factory DriversStates.loading() = DriversStatesLoading;
  const factory DriversStates.success(T data) = DriversStatesSuccess<T>;
  const factory DriversStates.error({required String error}) =
      DriversStatesError;
}
