import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_states.freezed.dart';

@freezed
class DashboardStates<T> with _$DashboardStates<T> {
  const factory DashboardStates.initial() = _Initial;
  const factory DashboardStates.loading() = DashboardStatesLoading;
  const factory DashboardStates.success(T data) = DashboardStatesSuccess<T>;
  const factory DashboardStates.error({required String error}) =
      DashboardStatesError;
}
