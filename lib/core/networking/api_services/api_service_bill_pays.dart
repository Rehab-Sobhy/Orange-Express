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
    baseUrl ??= ApiConstants.orangeexpress_BaseUrl;
  }

  final Dio _dio;

  String? baseUrl;
  static String selectedCategoryName = '';

  Future<BillPaysResponse> getBillPays(
    BuildContext context,
  ) async {
    var cubitPays = context.read<BillPaysCubit>();
    final extra = <String, dynamic>{};
    final headers = <String, dynamic>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${MainClass.currUserToken}'
    };
    final params = <String, dynamic>{
      'perPage': (cubitPays.fromNet == false) ? MainClass.perPage : 1000,
      'page': MainClass.currGettingpage < 1 ? 1 : MainClass.currGettingpage,
      'status': cubitPays.fromNet ? cubitPays.currStatus : null,
      'vendor': cubitPays.isTrader ? cubitPays.currentVendorId : null,
      'driver': !cubitPays.isTrader ? cubitPays.currentDriverId : null,
      'from_date': cubitPays.searchController.text.isNotEmpty
          ? null
          : cubitPays.fromNet
              ? cubitPays.currentNetFromDateController.text
              : cubitPays.currentFromDateController.text,
      'to_date': cubitPays.searchController.text.isNotEmpty
          ? null
          : cubitPays.fromNet
              ? DateTime.parse(cubitPays.currentNetToDateController.text)
              : DateTime.parse(cubitPays.currentToDateController.text),
      'cobon_number': cubitPays.searchController.text,
      'is_finished':
          cubitPays.isFinishedFilter >= 0 ? cubitPays.isFinishedFilter : null,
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

  Future<bool> finishMultiBills(BuildContext context) async {
    var cubit = context.read<BillPaysCubit>();
    final extra = <String, dynamic>{};
    final headers = <String, dynamic>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${MainClass.currUserToken}'
    };

    final params = <String, dynamic>{
      'invoice_id[]': cubit.checkedItems,
    };
    return await _dio
        .post(
      ApiConstants.apiFinishMultiBills,
      queryParameters: params,
      options: Options(
        method: 'POST',
        headers: headers,
        extra: extra,
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    )
        .then((result) {
      if (result.statusCode == 200 || result.statusCode == 201) {
        cubit.checkedItems = [];
        return true;
      }
      return false;
    });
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
      'from_date': cubit.currentFromDateController.text,
      'to_date': cubit.currentToDateController.text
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
