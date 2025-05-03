import 'package:Orange_Express/core/networking/api_constants.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../feature/bill_pays/data/models/bill_pays_response.dart';
import '../../../feature/bill_pays/logic/cubit/bill_pays_cubit.dart';
import '../../helpers/main_class.dart';

class ApiServiceBillPays {
  ApiServiceBillPays(
    this._dio, {
    this.baseUrl,
  }) {
    baseUrl ??= ApiConstants.apiBaseUrl;
  }

  final Dio _dio;

  String? baseUrl;
  static String selectedCategoryName = '';

  Future<BillPaysResponse> getBillPays(
    BuildContext context,
    int perPage,
    int page,
  ) async {
    var cubit = context.read<BillPaysCubit>();
    final extra = <String, dynamic>{};
    final headers = <String, dynamic>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${MainClass.currUserToken}'
    };
    final params = <String, dynamic>{
      'perPage': (cubit.currentDriverId == 0) ? perPage : 0,
      'page': page,
      'status': cubit.currStatus,
      'vendor': cubit.currentVendorId,
      'driver': cubit.currentDriverId,
      'from_date': cubit.fromDate,
      'to_date': cubit.toDate,
      'cobon_number': cubit.searchController.text
    };
    return await _dio
        .get(
          ApiConstants.apiGetBillPays,
          queryParameters: params,
          options: Options(
            method: 'GET',
            headers: headers,
            extra: extra,
            sendTimeout: const Duration(seconds: 60),
            receiveTimeout: const Duration(seconds: 60),
          ),
        )
        .then((result) => BillPaysResponse.fromJson(result.data!));
  }

  Future<BillPaysResponse> getDriverBills(
    BuildContext context,
  ) async {
    var cubit = context.read<BillPaysCubit>();
    final extra = <String, dynamic>{};
    final headers = <String, dynamic>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${MainClass.currUserToken}'
    };
    final params = <String, dynamic>{
      'driver_id': cubit.currentDriverId,
      'from_date': cubit.fromDate,
      'to_date': cubit.toDate
    };
    return await _dio
        .get(
          ApiConstants.apiGetDriverBills,
          queryParameters: params,
          options: Options(
            method: 'GET',
            headers: headers,
            extra: extra,
            sendTimeout: const Duration(seconds: 60),
            receiveTimeout: const Duration(seconds: 60),
          ),
        )
        .then((result) => BillPaysResponse.fromJson(result.data!));
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(
    String dioBaseUrl,
    String? baseUrl,
  ) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}
