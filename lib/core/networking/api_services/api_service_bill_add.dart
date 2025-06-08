import 'package:Orange_Express/core/networking/api_constants.dart';
import 'package:Orange_Express/feature/bill_add/data/models/bill_add_data.dart';
import 'package:Orange_Express/feature/bill_add/logic/cubit/bill_add_cubit.dart';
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
    baseUrl ??= ApiConstants.orangeexpress_BaseUrl;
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
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
        ).compose(
          _dio.options,
          ApiConstants.apiAddBillPay,
          queryParameters: {
            "vendor_id": data.vendor_id,
            "pay_type": data.pay_type,
            "vendor_name": data.vendor_name,
            "cobon_number": data.cobon_number,
            "receiver": data.receiver,
            "receiver_phone": data.receiver_phone,
            "emira": data.emira,
            "area": data.area,
            "order_fees": data.order_fees,
            "delivery_fees": data.delivery_fees,
            "total": data.total,
            "notes": data.notes,
            "date": data.date,
            "driver_id": data.driver_id,
            "driver_name": data.driver_name,
            "status": data.status,
          },
        ).copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )))
        .then((result) => result.statusCode == 200 || result.statusCode == 201);
  }

  updateBill(BuildContext context) async {
    var cubit = context.read<BillAddCubit>();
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
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
        ).compose(
          _dio.options,
          '${ApiConstants.apiAddBillPay}/${MainClass.currBillId}',
          queryParameters: {
            "vendor_id": cubit.vendorId,
            "pay_type": cubit.currPayType,
            "vendor_name": cubit.vendorTextController.text,
            "cobon_number": cubit.cobonNumberTextController.text,
            "receiver": cubit.recieverTextController.text,
            "receiver_phone": cubit.recieverPhoneTextController.text,
            "emira": cubit.emaraTextController.text,
            "area": cubit.areaTextController.text,
            "order_fees": cubit.orderFeeTextController.text,
            "delivery_fees": cubit.deliveryTextController.text,
            "total": cubit.totalTextController.text,
            "notes": cubit.notesTextController.text,
            "date": cubit.billDateTextController.text,
            "driver_id": cubit.driverId,
            "driver_name": cubit.driverNameTextController.text,
            "status": MainClass.currBillState,
            "is_finished": cubit.currIsFinished
          },
        ).copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )))
        .then((result) => result.statusCode == 200 || result.statusCode == 201);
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
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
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
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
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
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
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
