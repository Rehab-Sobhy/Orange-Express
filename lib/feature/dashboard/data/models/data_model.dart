import 'package:freezed_annotation/freezed_annotation.dart';

part 'data_model.g.dart';

@JsonSerializable()
class DataModel {
  final double? vendors;
  final double? drivers;
  final double? revenue;
  final double? total_invoices;
  final double? accepted_percentage;
  final double? rejected_percentage;
  final double? cancelled_percentage;
  DataModel(this.accepted_percentage, this.rejected_percentage,
      this.cancelled_percentage,
      {this.vendors, this.drivers, this.revenue, this.total_invoices});

  factory DataModel.fromJson(Map<String, dynamic> json) =>
      _$DataModelFromJson(json);
}
