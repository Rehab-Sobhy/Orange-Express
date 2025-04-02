import 'package:freezed_annotation/freezed_annotation.dart';
part 'dashboard_request_body.g.dart';

@JsonSerializable()
class DashboardRequestBody {
  final DateTime? date;

  DashboardRequestBody({this.date});

  Map<String, dynamic> toJson() => _$DashboardRequestBodyToJson(this);
}
