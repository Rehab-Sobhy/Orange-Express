import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_data_model.g.dart';

@JsonSerializable()
class UserDataModel {
  final int? id;
  final String? name;
  final String? phone;
  final String? rule;
  UserDataModel({
    this.id,
    this.name,
    this.phone,
    this.rule,
  });

  factory UserDataModel.fromJson(Map<String, dynamic> json) =>
      _$UserDataModelFromJson(json);
}
