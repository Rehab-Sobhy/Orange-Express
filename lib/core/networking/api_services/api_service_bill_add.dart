import 'package:Orange_Express/core/networking/api_constants.dart';
import 'package:Orange_Express/feature/bill_add/data/models/bill_add_data.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../feature/bill_add/data/models/bill_add_response.dart';
import '../../../feature/bill_pays/logic/cubit/bill_pays_cubit.dart';
import '../../helpers/main_class.dart';

class ApiServiceBillAdd {
  ApiServiceBillAdd(
    this._dio, {
    this.baseUrl,
  }) {
    baseUrl ??= ApiConstants.apiBaseUrl;
  }

  final Dio _dio;

  String? baseUrl;
  static String selectedCategoryName = '';

  Future<bool> addBillPay(BuildContext context, BillAddData data) async {
    final extra = <String, dynamic>{};
    final headers = <String, dynamic>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${MainClass.currUserToken}'
    };
    return await _dio
        .fetch<dynamic>(Options(
          method: 'POST',
          headers: headers,
          extra: extra,
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        )
            .compose(
              _dio.options,
              ApiConstants.apiAddBillPay,
              queryParameters: data.toJson(),
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )))
        .then((result) => BillAddResponse.fromJson(result.data!).status!);
  }

  updateBill(BuildContext context,
      {required int id, required BillAddData data}) async {
    final extra = <String, dynamic>{};
    final headers = <String, dynamic>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${MainClass.currUserToken}'
    };
    return await _dio
        .fetch<dynamic>(Options(
          method: 'PUT',
          headers: headers,
          extra: extra,
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        )
            .compose(
              _dio.options,
              '${ApiConstants.apiAddBillPay}/$id',
              queryParameters: data.toJson(),
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )))
        .then((result) => BillAddResponse.fromJson(result.data!));
  }

  deleteBillPay(BuildContext context, {required int id}) {
    final extra = <String, dynamic>{};
    final headers = <String, dynamic>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${MainClass.currUserToken}'
    };
    return _dio
        .fetch<dynamic>(Options(
          method: 'DELETE',
          headers: headers,
          extra: extra,
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        )
            .compose(
              _dio.options,
              '${ApiConstants.apiAddBillPay}/$id',
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )))
        .then((result) => BillAddResponse.fromJson(result.data!));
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

  Future<bool> changeBillState(BuildContext context) async {
    String status =
        context.read<BillPaysCubit>().getStatusVal(MainClass.currBillState);
    final extra = <String, dynamic>{};
    final headers = <String, dynamic>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${MainClass.currUserToken}'
    };
    final params = <String, dynamic>{
      'invoice_id': MainClass.currBillId,
      'status': status
    };
    return await _dio
        .fetch<dynamic>(Options(
          method: 'POST',
          headers: headers,
          extra: extra,
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        )
            .compose(
              _dio.options,
              ApiConstants.apiBillStatusUpdate,
              queryParameters: params,
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )))
        .then((result) => result.data!["status"]);
  }

  Future<bool> deleteBill(BuildContext context) async {
    final extra = <String, dynamic>{};
    final headers = <String, dynamic>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${MainClass.currUserToken}'
    };
    return await _dio
        .fetch<dynamic>(Options(
          method: 'DELETE',
          headers: headers,
          extra: extra,
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        )
            .compose(
              _dio.options,
              '${ApiConstants.apiAddBillPay}/${MainClass.currBillId}',
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )))
        .then((result) => result.data!["status"]);
  }
}
