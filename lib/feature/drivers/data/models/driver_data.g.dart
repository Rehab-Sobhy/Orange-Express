// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'driver_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DriverData _$DriverDataFromJson(Map<String, dynamic> json) => DriverData(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$DriverDataToJson(DriverData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
    };
