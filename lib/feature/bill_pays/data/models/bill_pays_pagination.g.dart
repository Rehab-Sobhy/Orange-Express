// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_pays_pagination.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BillPaysPagination _$BillPaysPaginationFromJson(Map<String, dynamic> json) =>
    BillPaysPagination(
      current_page: (json['current_page'] as num?)?.toInt(),
      last_page: (json['last_page'] as num?)?.toInt(),
      per_page: (json['per_page'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$BillPaysPaginationToJson(BillPaysPagination instance) =>
    <String, dynamic>{
      'current_page': instance.current_page,
      'last_page': instance.last_page,
      'per_page': instance.per_page,
      'total': instance.total,
    };
