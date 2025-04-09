import 'package:freezed_annotation/freezed_annotation.dart';

import 'user_data_model.dart';
part 'login_response.g.dart';

@JsonSerializable()
class LogInResponse {
  final String? message;
  final UserDataModel? user;
  final String? token;
  LogInResponse({
    this.message,
    this.user,
    this.token,
  });

  factory LogInResponse.fromJson(Map<String, dynamic> json) =>
      _$LogInResponseFromJson(json);
}
