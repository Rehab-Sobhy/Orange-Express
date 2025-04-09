import 'package:Orange_Express/feature/drivers/data/models/link.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'driver_data.dart';

part 'driver_page_data.g.dart';

@JsonSerializable()
class DriverPageData {
  final int? current_page;
  final List<DriverData>? data;
  final String? first_page_url;
  final int? from;
  final int? last_page;
  final String? last_page_url;
  final List<Link>? links;
  final String? next_page_url;
  final String? path;
  final int? per_page;
  final String? prev_page_url;
  final int? to;
  final int? total;
  DriverPageData({
    this.current_page,
    this.data,
    this.first_page_url,
    this.from,
    this.last_page,
    this.last_page_url,
    this.links,
    this.next_page_url,
    this.path,
    this.per_page,
    this.prev_page_url,
    this.to,
    this.total,
  });

  factory DriverPageData.fromJson(Map<String, dynamic> json) =>
      _$DriverPageDataFromJson(json);
}
