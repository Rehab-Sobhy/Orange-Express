// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trader_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TraderData _$TraderDataFromJson(Map<String, dynamic> json) => TraderData(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$TraderDataToJson(TraderData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
    };
