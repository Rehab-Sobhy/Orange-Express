// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'driver_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DriverResponse _$DriverResponseFromJson(Map<String, dynamic> json) =>
    DriverResponse(
      status: json['status'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      data: json['data'] == null
          ? null
          : DriverPageData.fromJson(json['data'] as Map<String, dynamic>),
      pagination: json['pagination'] == null
          ? null
          : DriverPagination.fromJson(
              json['pagination'] as Map<String, dynamic>),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$DriverResponseToJson(DriverResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'data': instance.data,
      'pagination': instance.pagination,
      'message': instance.message,
    };
