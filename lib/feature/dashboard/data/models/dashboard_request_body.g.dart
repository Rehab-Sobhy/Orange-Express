// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DashboardRequestBody _$DashboardRequestBodyFromJson(
        Map<String, dynamic> json) =>
    DashboardRequestBody(
      date:
          json['date'] == null ? null : DateTime.parse(json['date'] as String),
    );

Map<String, dynamic> _$DashboardRequestBodyToJson(
        DashboardRequestBody instance) =>
    <String, dynamic>{
      'date': instance.date?.toIso8601String(),
    };
