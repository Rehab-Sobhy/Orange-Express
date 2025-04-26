// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notify_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotifyDataModel _$NotifyDataModelFromJson(Map<String, dynamic> json) =>
    NotifyDataModel(
      message: json['message'] as String?,
      title: json['title'] as String?,
      id: (json['id'] as num?)?.toInt(),
      driver_id: (json['driver_id'] as num?)?.toInt(),
      manager_id: (json['manager_id'] as num?)?.toInt(),
      is_read: (json['is_read'] as num?)?.toInt(),
      created_at: json['created_at'] as String?,
      updated_at: json['updated_at'] as String?,
    );

Map<String, dynamic> _$NotifyDataModelToJson(NotifyDataModel instance) =>
    <String, dynamic>{
      'driver_id': instance.driver_id,
      'manager_id': instance.manager_id,
      'id': instance.id,
      'message': instance.message,
      'title': instance.title,
      'is_read': instance.is_read,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
    };
