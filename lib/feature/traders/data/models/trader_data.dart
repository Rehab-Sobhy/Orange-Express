import 'package:freezed_annotation/freezed_annotation.dart';

part 'trader_data.g.dart';

@JsonSerializable()
class TraderData {
  final int? id;
  final String? name;
  final String? phone;
  TraderData({
    this.id,
    this.name,
    this.phone,
  });

  factory TraderData.fromJson(Map<String, dynamic> json) =>
      _$TraderDataFromJson(json);
}
