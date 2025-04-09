import 'package:freezed_annotation/freezed_annotation.dart';

part 'bill_pays_states.freezed.dart';

@freezed
class BillPaysStates<T> with _$BillPaysStates<T> {
  const factory BillPaysStates.initial() = _Initial;
  const factory BillPaysStates.loading() = BillPaysStatesLoading;
  const factory BillPaysStates.success(T data) = BillPaysStatesSuccess<T>;
  const factory BillPaysStates.error({required String error}) =
      BillPaysStatesError;
}
