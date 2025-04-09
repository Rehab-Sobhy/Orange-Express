// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_pays_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BillPaysData _$BillPaysDataFromJson(Map<String, dynamic> json) => BillPaysData(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$BillPaysDataToJson(BillPaysData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
    };
