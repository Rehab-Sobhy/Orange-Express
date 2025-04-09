import 'package:freezed_annotation/freezed_annotation.dart';

part 'bill_pays_pagination.g.dart';

@JsonSerializable()
class BillPaysPagination {
  final int? current_page;
  final int? last_page;
  final int? per_page;
  final int? total;
  BillPaysPagination({
    this.current_page,
    this.last_page,
    this.per_page,
    this.total,
  });

  factory BillPaysPagination.fromJson(Map<String, dynamic> json) =>
      _$BillPaysPaginationFromJson(json);
}
