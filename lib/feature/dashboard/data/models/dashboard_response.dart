import 'package:freezed_annotation/freezed_annotation.dart';

import 'data_model.dart';

part 'dashboard_response.g.dart';

@JsonSerializable()
class DashboardResponse {
  final int? code;
  final bool? status;
  final DataModel? data;
  final String? message;
  DashboardResponse({
    this.status,
    this.code,
    this.data,
    this.message,
  });

  factory DashboardResponse.fromJson(Map<String, dynamic> json) =>
      _$DashboardResponseFromJson(json);
}
