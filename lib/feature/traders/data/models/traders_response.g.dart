// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'traders_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TradersResponse _$TradersResponseFromJson(Map<String, dynamic> json) =>
    TradersResponse(
      status: json['status'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      data: json['data'] == null
          ? null
          : TraderPageData.fromJson(json['data'] as Map<String, dynamic>),
      pagination: json['pagination'] == null
          ? null
          : TraderPagination.fromJson(
              json['pagination'] as Map<String, dynamic>),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$TradersResponseToJson(TradersResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'data': instance.data,
      'pagination': instance.pagination,
      'message': instance.message,
    };
