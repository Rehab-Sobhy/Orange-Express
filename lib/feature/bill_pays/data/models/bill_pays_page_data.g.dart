// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_pays_page_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BillPaysPageData _$BillPaysPageDataFromJson(Map<String, dynamic> json) =>
    BillPaysPageData(
      id: (json['id'] as num?)?.toInt(),
      vedor_id: (json['vedor_id'] as num?)?.toInt(),
      vendor_name: json['vendor_name'] as String?,
      cobon_number: json['cobon_number'] as String?,
      receiver: json['receiver'] as String?,
      receiver_phone: json['receiver_phone'] as String?,
      emira: json['emira'] as String?,
      area: json['area'] as String?,
      image: json['image'] as String?,
      order_fees: (json['order_fees'] as num?)?.toInt(),
      delivery_fees: (json['delivery_fees'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
      notes: json['notes'] as String?,
      date: json['date'] as String?,
      driver_id: (json['driver_id'] as num?)?.toInt(),
      driver_name: json['driver_name'] as String?,
      status: json['status'] as String?,
      pay_type: (json['pay_type'] as num?)?.toInt(),
      is_finished: (json['is_finished'] as num?)?.toInt(),
      delay_counter: (json['delay_counter'] as num?)?.toInt(),
    );

Map<String, dynamic> _$BillPaysPageDataToJson(BillPaysPageData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'vedor_id': instance.vedor_id,
      'vendor_name': instance.vendor_name,
      'cobon_number': instance.cobon_number,
      'receiver': instance.receiver,
      'receiver_phone': instance.receiver_phone,
      'emira': instance.emira,
      'area': instance.area,
      'image': instance.image,
      'order_fees': instance.order_fees,
      'delivery_fees': instance.delivery_fees,
      'total': instance.total,
      'notes': instance.notes,
      'date': instance.date,
      'driver_id': instance.driver_id,
      'driver_name': instance.driver_name,
      'status': instance.status,
      'pay_type': instance.pay_type,
      'is_finished': instance.is_finished,
      'delay_counter': instance.delay_counter,
    };
