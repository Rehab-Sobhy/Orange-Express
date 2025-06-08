import 'package:freezed_annotation/freezed_annotation.dart';

part 'bill_pays_page_data.g.dart';

@JsonSerializable()
class BillPaysPageData {
  final int? id;
  final int? vedor_id;
  final String? vendor_name;
  final String? cobon_number;
  final String? receiver;
  final String? receiver_phone;
  final String? emira;
  final String? area;
  final String? image;
  final int? order_fees;
  final int? delivery_fees;
  final int? total;
  final String? notes;
  final String? date;
  final int? driver_id;
  final String? driver_name;
  final String? status;
  final int? pay_type;
  final int? is_finished;
  final int? delay_counter;
  BillPaysPageData({
    this.id,
    this.vedor_id,
    this.vendor_name,
    this.cobon_number,
    this.receiver,
    this.receiver_phone,
    this.emira,
    this.area,
    this.image,
    this.order_fees,
    this.delivery_fees,
    this.total,
    this.notes,
    this.date,
    this.driver_id,
    this.driver_name,
    this.status,
    this.pay_type,
    this.is_finished,
    this.delay_counter,
  });

  factory BillPaysPageData.fromJson(Map<String, dynamic> json) =>
      _$BillPaysPageDataFromJson(json);
}
