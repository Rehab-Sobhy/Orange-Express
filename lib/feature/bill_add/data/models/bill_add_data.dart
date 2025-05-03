import 'package:freezed_annotation/freezed_annotation.dart';

part 'bill_add_data.g.dart';

@JsonSerializable()
class BillAddData {
  final int? id;
  final int? vendor_id;
  final int? pay_type;
  final String? vendor_name;
  final String? cobon_number;
  final String? receiver;
  final String? receiver_phone;
  final String? emira;
  final String? area;
  final int? order_fees;
  final int? delivery_fees;
  final int? total;
  final String? notes;
  final DateTime? date;
  final String? driver_id;
  final String? driver_name;
  final String? status;
  BillAddData(
      {this.id,
      this.vendor_id,
      this.vendor_name,
      this.cobon_number,
      this.receiver,
      this.receiver_phone,
      this.emira,
      this.area,
      this.order_fees,
      this.delivery_fees,
      this.total,
      this.notes,
      this.date,
      this.driver_id,
      this.driver_name,
      this.status,
      this.pay_type});

  factory BillAddData.fromJson(Map<String, dynamic> json) =>
      _$BillAddDataFromJson(json);
}
