import 'package:freezed_annotation/freezed_annotation.dart';

part 'bill_add_states.freezed.dart';

@freezed
class BillAddStates<T> with _$BillAddStates<T> {
  const factory BillAddStates.initial() = _Initial;
  const factory BillAddStates.loading() = BillAddStatesLoading;
  const factory BillAddStates.success(T data) = BillAddStatesSuccess<T>;
  const factory BillAddStates.error({required String error}) =
      BillAddStatesError;
}
