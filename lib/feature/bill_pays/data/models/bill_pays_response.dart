import 'package:freezed_annotation/freezed_annotation.dart';

import 'bill_pays_page_data.dart';
import 'bill_pays_pagination.dart';

part 'bill_pays_response.g.dart';

@JsonSerializable()
class BillPaysResponse {
  final int? code;
  final bool? status;
  final List<BillPaysPageData>? data;
  final BillPaysPagination? pagination;
  final String? message;
  BillPaysResponse({
    this.status,
    this.code,
    this.data,
    this.pagination,
    this.message,
  });

  factory BillPaysResponse.fromJson(Map<String, dynamic> json) =>
      _$BillPaysResponseFromJson(json);
}
