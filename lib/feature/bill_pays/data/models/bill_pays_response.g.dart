// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_pays_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BillPaysResponse _$BillPaysResponseFromJson(Map<String, dynamic> json) =>
    BillPaysResponse(
      status: json['status'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => BillPaysPageData.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] == null
          ? null
          : BillPaysPagination.fromJson(
              json['pagination'] as Map<String, dynamic>),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$BillPaysResponseToJson(BillPaysResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'data': instance.data,
      'pagination': instance.pagination,
      'message': instance.message,
    };
