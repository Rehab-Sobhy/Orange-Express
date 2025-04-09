import 'package:freezed_annotation/freezed_annotation.dart';

part 'driver_pagination.g.dart';

@JsonSerializable()
class DriverPagination {
  final int? current_page;
  final int? last_page;
  final int? per_page;
  final int? total;
  DriverPagination({
    this.current_page,
    this.last_page,
    this.per_page,
    this.total,
  });

  factory DriverPagination.fromJson(Map<String, dynamic> json) =>
      _$DriverPaginationFromJson(json);
}
