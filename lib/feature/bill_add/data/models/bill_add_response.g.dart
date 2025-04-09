// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_add_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BillAddResponse _$BillAddResponseFromJson(Map<String, dynamic> json) =>
    BillAddResponse(
      status: json['status'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      data: json['data'] == null
          ? null
          : BillAddData.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$BillAddResponseToJson(BillAddResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'data': instance.data,
      'message': instance.message,
    };
