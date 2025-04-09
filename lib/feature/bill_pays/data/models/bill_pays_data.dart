import 'package:freezed_annotation/freezed_annotation.dart';

part 'bill_pays_data.g.dart';

@JsonSerializable()
class BillPaysData {
  final int? id;
  final String? name;
  final String? phone;
  BillPaysData({
    this.id,
    this.name,
    this.phone,
  });

  factory BillPaysData.fromJson(Map<String, dynamic> json) =>
      _$BillPaysDataFromJson(json);
}
