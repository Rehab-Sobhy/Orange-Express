import 'package:Orange_Express/feature/traders/data/models/link.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'trader_data.dart';

part 'trader_page_data.g.dart';

@JsonSerializable()
class TraderPageData {
  final int? current_page;
  final List<TraderData>? data;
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
  TraderPageData({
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

  factory TraderPageData.fromJson(Map<String, dynamic> json) =>
      _$TraderPageDataFromJson(json);
}
