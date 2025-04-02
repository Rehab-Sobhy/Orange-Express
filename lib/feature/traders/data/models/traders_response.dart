import 'package:Orange_Express/feature/traders/data/models/trader_page_data.dart';
import 'package:Orange_Express/feature/traders/data/models/trader_pagination.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'traders_response.g.dart';

@JsonSerializable()
class TradersResponse {
  final int? code;
  final bool? status;
  final TraderPageData? data;
  final TraderPagination? pagination;
  final String? message;
  TradersResponse({
    this.status,
    this.code,
    this.data,
    this.pagination,
    this.message,
  });

  factory TradersResponse.fromJson(Map<String, dynamic> json) =>
      _$TradersResponseFromJson(json);
}
