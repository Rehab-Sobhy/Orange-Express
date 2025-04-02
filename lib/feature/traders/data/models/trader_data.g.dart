// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trader_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TraderData _$TraderDataFromJson(Map<String, dynamic> json) => TraderData(
      current_page: (json['current_page'] as num?)?.toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => TraderData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TraderDataToJson(TraderData instance) =>
    <String, dynamic>{
      'current_page': instance.current_page,
      'data': instance.data,
    };
