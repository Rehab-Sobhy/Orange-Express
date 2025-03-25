// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppItemModel _$AppItemModelFromJson(Map<String, dynamic> json) => AppItemModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      description: json['description'] as String?,
      rate: json['rate'] as String?,
      categoryId: (json['categoryId'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      manuals: (json['manuals'] as List<dynamic>?)
          ?.map((e) => ManualModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      problems: (json['problems'] as List<dynamic>?)
          ?.map((e) => ProblemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      images:
          (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$AppItemModelToJson(AppItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'categoryId': instance.categoryId,
      'rate': instance.rate,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'manuals': instance.manuals,
      'problems': instance.problems,
      'images': instance.images,
    };
