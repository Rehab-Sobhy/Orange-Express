import 'package:freezed_annotation/freezed_annotation.dart';

import 'notify_data_model.dart';

part 'notify_response.g.dart';

@JsonSerializable()
class NotifyResponse {
  final String? message;
  final List<NotifyDataModel>? data;
  final String? token;
  NotifyResponse({
    this.message,
    this.data,
    this.token,
  });

  factory NotifyResponse.fromJson(Map<String, dynamic> json) =>
      _$NotifyResponseFromJson(json);
}
