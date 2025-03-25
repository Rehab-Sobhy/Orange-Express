import 'package:freezed_annotation/freezed_annotation.dart';

part 'manual_model.g.dart';

@JsonSerializable()
class ManualModel {
  int? id;
  String? text;
  String? title;
  int? productId;
  String? createdAt;
  String? updatedAt;

  ManualModel(
      {this.id,
      this.text,
      this.title,
      this.productId,
      this.createdAt,
      this.updatedAt});

  factory ManualModel.fromJson(Map<String, dynamic> json) =>
      _$ManualModelFromJson(json);
}
