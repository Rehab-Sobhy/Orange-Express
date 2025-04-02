import 'package:freezed_annotation/freezed_annotation.dart';

part 'traders_states.freezed.dart';

@freezed
class TradersStates<T> with _$TradersStates<T> {
  const factory TradersStates.initial() = _Initial;
  const factory TradersStates.loading() = TradersStatesLoading;
  const factory TradersStates.success(T data) = TradersStatesSuccess<T>;
  const factory TradersStates.error({required String error}) =
      TradersStatesError;
}
