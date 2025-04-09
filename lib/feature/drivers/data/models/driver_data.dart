import 'package:freezed_annotation/freezed_annotation.dart';

part 'driver_data.g.dart';

@JsonSerializable()
class DriverData {
  final int? id;
  final String? name;
  final String? phone;
  DriverData({
    this.id,
    this.name,
    this.phone,
  });

  factory DriverData.fromJson(Map<String, dynamic> json) =>
      _$DriverDataFromJson(json);
}
