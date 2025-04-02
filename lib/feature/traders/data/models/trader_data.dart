import 'package:freezed_annotation/freezed_annotation.dart';

part 'trader_data.g.dart';

@JsonSerializable()
class TraderData {
  final int? current_page;
  final List<TraderData>? data;
  TraderData({
    this.current_page,
    this.data,
  });

  factory TraderData.fromJson(Map<String, dynamic> json) =>
      _$TraderDataFromJson(json);
}
