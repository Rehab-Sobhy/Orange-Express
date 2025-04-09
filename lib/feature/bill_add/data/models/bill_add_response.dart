import 'package:freezed_annotation/freezed_annotation.dart';

import 'bill_add_data.dart';

part 'bill_add_response.g.dart';

@JsonSerializable()
class BillAddResponse {
  final int? code;
  final bool? status;
  final BillAddData? data;
  final String? message;
  BillAddResponse({
    this.status,
    this.code,
    this.data,
    this.message,
  });

  factory BillAddResponse.fromJson(Map<String, dynamic> json) =>
      _$BillAddResponseFromJson(json);
}
