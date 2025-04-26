import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_states.freezed.dart';

@freezed
class LogInStates<T> with _$LogInStates<T> {
  const factory LogInStates.initial() = _Initial;
  const factory LogInStates.loading() = LogInStatesLoading;
  const factory LogInStates.success(T data) = LogInStatesSuccess<T>;
  const factory LogInStates.error({required String error}) = LogInStatesError;
}
