import 'package:freezed_annotation/freezed_annotation.dart';

part 'trader_pagination.g.dart';

@JsonSerializable()
class TraderPagination {
  final int? current_page;
  final int? last_page;
  final int? per_page;
  final int? total;
  TraderPagination({
    this.current_page,
    this.last_page,
    this.per_page,
    this.total,
  });

  factory TraderPagination.fromJson(Map<String, dynamic> json) =>
      _$TraderPaginationFromJson(json);
}
