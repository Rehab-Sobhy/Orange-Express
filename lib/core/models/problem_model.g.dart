// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'problem_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProblemModel _$ProblemModelFromJson(Map<String, dynamic> json) => ProblemModel(
      id: (json['id'] as num?)?.toInt(),
      text: json['text'] as String?,
      productId: (json['productId'] as num?)?.toInt(),
      user_id: (json['user_id'] as num?)?.toInt(),
      troubleshootingId: (json['troubleshootingId'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$ProblemModelToJson(ProblemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'productId': instance.productId,
      'user_id': instance.user_id,
      'troubleshootingId': instance.troubleshootingId,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
