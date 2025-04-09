import 'package:Orange_Express/feature/drivers/data/models/driver_page_data.dart';
import 'package:Orange_Express/feature/drivers/data/models/driver_pagination.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'driver_response.g.dart';

@JsonSerializable()
class DriverResponse {
  final int? code;
  final bool? status;
  final DriverPageData? data;
  final DriverPagination? pagination;
  final String? message;
  DriverResponse({
    this.status,
    this.code,
    this.data,
    this.pagination,
    this.message,
  });

  factory DriverResponse.fromJson(Map<String, dynamic> json) =>
      _$DriverResponseFromJson(json);
}
