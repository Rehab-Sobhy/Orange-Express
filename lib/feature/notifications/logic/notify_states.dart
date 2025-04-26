import 'package:freezed_annotation/freezed_annotation.dart';

part 'notify_states.freezed.dart';

@freezed
class NotifyStates<T> with _$NotifyStates<T> {
  const factory NotifyStates.initial() = _Initial;
  const factory NotifyStates.loading() = NotifyStatesLoading;
  const factory NotifyStates.success(T data) = NotifyStatesSuccess<T>;
  const factory NotifyStates.error({required String error}) = NotifyStatesError;
}
