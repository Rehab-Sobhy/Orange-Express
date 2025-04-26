// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notify_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotifyResponse _$NotifyResponseFromJson(Map<String, dynamic> json) =>
    NotifyResponse(
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => NotifyDataModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      token: json['token'] as String?,
    );

Map<String, dynamic> _$NotifyResponseToJson(NotifyResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
      'token': instance.token,
    };
