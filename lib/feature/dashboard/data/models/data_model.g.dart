// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DataModel _$DataModelFromJson(Map<String, dynamic> json) => DataModel(
      (json['accepted_percentage'] as num?)?.toDouble(),
      (json['rejected_percentage'] as num?)?.toDouble(),
      (json['cancelled_percentage'] as num?)?.toDouble(),
      vendors: (json['vendors'] as num?)?.toDouble(),
      drivers: (json['drivers'] as num?)?.toDouble(),
      revenue: (json['revenue'] as num?)?.toDouble(),
      total_invoices: (json['total_invoices'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$DataModelToJson(DataModel instance) => <String, dynamic>{
      'vendors': instance.vendors,
      'drivers': instance.drivers,
      'revenue': instance.revenue,
      'total_invoices': instance.total_invoices,
      'accepted_percentage': instance.accepted_percentage,
      'rejected_percentage': instance.rejected_percentage,
      'cancelled_percentage': instance.cancelled_percentage,
    };
