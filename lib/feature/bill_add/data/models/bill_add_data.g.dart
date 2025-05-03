// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_add_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BillAddData _$BillAddDataFromJson(Map<String, dynamic> json) => BillAddData(
      id: (json['id'] as num?)?.toInt(),
      vendor_id: (json['vendor_id'] as num?)?.toInt(),
      vendor_name: json['vendor_name'] as String?,
      cobon_number: json['cobon_number'] as String?,
      receiver: json['receiver'] as String?,
      receiver_phone: json['receiver_phone'] as String?,
      emira: json['emira'] as String?,
      area: json['area'] as String?,
      order_fees: (json['order_fees'] as num?)?.toInt(),
      delivery_fees: (json['delivery_fees'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
      notes: json['notes'] as String?,
      date:
          json['date'] == null ? null : DateTime.parse(json['date'] as String),
      driver_id: json['driver_id'] as String?,
      driver_name: json['driver_name'] as String?,
      status: json['status'] as String?,
      pay_type: (json['pay_type'] as num?)?.toInt(),
    );

Map<String, dynamic> _$BillAddDataToJson(BillAddData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'vendor_id': instance.vendor_id,
      'pay_type': instance.pay_type,
      'vendor_name': instance.vendor_name,
      'cobon_number': instance.cobon_number,
      'receiver': instance.receiver,
      'receiver_phone': instance.receiver_phone,
      'emira': instance.emira,
      'area': instance.area,
      'order_fees': instance.order_fees,
      'delivery_fees': instance.delivery_fees,
      'total': instance.total,
      'notes': instance.notes,
      'date': instance.date?.toIso8601String(),
      'driver_id': instance.driver_id,
      'driver_name': instance.driver_name,
      'status': instance.status,
    };
