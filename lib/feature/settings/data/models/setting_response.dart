import 'package:freezed_annotation/freezed_annotation.dart';
part 'setting_response.g.dart';

@JsonSerializable()
class SettingResponse {
  final int? code;
  final bool? status;
  final Map<String, dynamic>? data;
  final String? message;
  SettingResponse({
    this.status,
    this.code,
    this.data,
    this.message,
  });

  factory SettingResponse.fromJson(Map<String, dynamic> json) =>
      _$SettingResponseFromJson(json);
}
