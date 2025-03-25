import 'package:freezed_annotation/freezed_annotation.dart';

part 'problem_model.g.dart';

@JsonSerializable()
class ProblemModel {
  int? id;
  String? text;
  int? productId;
  int? user_id;
  int? troubleshootingId;
  String? createdAt;
  String? updatedAt;

  ProblemModel(
      {this.id,
      this.text,
      this.productId,
      this.user_id,
      this.troubleshootingId,
      this.createdAt,
      this.updatedAt});

  factory ProblemModel.fromJson(Map<String, dynamic> json) =>
      _$ProblemModelFromJson(json);
}
