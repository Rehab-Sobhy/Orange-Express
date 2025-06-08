import 'package:flutter/material.dart';

import '../../../../../core/networking/api_error_handler.dart';
import '../../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_services/api_service_bill_pays.dart';
import '../models/bill_pays_response.dart';

class BillPaysRepo {
  final ApiServiceBillPays _apiService;

  BillPaysRepo(this._apiService);
  Future<ApiResult<BillPaysResponse>> getBillpays(
    BuildContext context,
  ) async {
    try {
      final response = await _apiService.getBillPays(context);
      return ApiResult.success(response);
    } catch (e) {
      print(e);
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }

  Future<ApiResult<BillPaysResponse>> getDriverBills(
      BuildContext context) async {
    try {
      final response = await _apiService.getDriverBills(context);
      return ApiResult.success(response);
    } catch (e) {
      print(e);
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }

  Future<ApiResult<bool>> finishMultiBills(BuildContext context) async {
    try {
      final response = await _apiService.finishMultiBills(context);

      return ApiResult.success(response);
    } catch (e) {
      print(e);
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }
}
