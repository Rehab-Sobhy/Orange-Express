import 'package:freezed_annotation/freezed_annotation.dart';

import 'manual_model.dart';
import 'problem_model.dart';

part 'app_item_model.g.dart';

@JsonSerializable()
class AppItemModel {
  int? id;
  String? name;
  String? description;
  int? categoryId;
  String? rate;
  String? createdAt;
  String? updatedAt;
  List<ManualModel>? manuals;
  List<ProblemModel>? problems;
  List<String>? images;
  AppItemModel(
      {this.id,
      this.name,
      this.description,
      this.rate,
      this.categoryId,
      this.createdAt,
      this.updatedAt,
      this.manuals,
      this.problems,
      this.images});

  factory AppItemModel.fromJson(Map<String, dynamic> json) =>
      _$AppItemModelFromJson(json);
}
