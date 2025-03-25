// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manual_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ManualModel _$ManualModelFromJson(Map<String, dynamic> json) => ManualModel(
      id: (json['id'] as num?)?.toInt(),
      text: json['text'] as String?,
      title: json['title'] as String?,
      productId: (json['productId'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$ManualModelToJson(ManualModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'title': instance.title,
      'productId': instance.productId,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
