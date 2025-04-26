import 'package:freezed_annotation/freezed_annotation.dart';

part 'notify_data_model.g.dart';

@JsonSerializable()
class NotifyDataModel {
  final int? driver_id;
  final int? manager_id;
  final int? id;
  final String? message;
  final String? title;
  final int? is_read;
  final String? created_at;
  final String? updated_at;
  NotifyDataModel({
    this.message,
    this.title,
    this.id,
    this.driver_id,
    this.manager_id,
    this.is_read,
    this.created_at,
    this.updated_at,
  });

  factory NotifyDataModel.fromJson(Map<String, dynamic> json) =>
      _$NotifyDataModelFromJson(json);
}
