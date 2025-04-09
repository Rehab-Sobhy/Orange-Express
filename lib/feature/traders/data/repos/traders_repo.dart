import 'package:Orange_Express/core/networking/api_services/api_service_traders.dart';
import 'package:Orange_Express/feature/traders/data/models/traders_response.dart';
import 'package:flutter/material.dart';

import '../../../../../core/networking/api_error_handler.dart';
import '../../../../../core/networking/api_result.dart';

class TradersRepo {
  final ApiServiceTraders _apiService;

  TradersRepo(this._apiService);

  Future<ApiResult<TradersResponse>> traders(
      int perPage, int page, String search) async {
    try {
      final response = await _apiService.getTraders(perPage, page, search);
      return ApiResult.success(response);
    } catch (e) {
      print(e);
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }

  Future<bool> updateTrader(BuildContext context,
      {required int id,
      required String name,
      required String phone,
      required String pass}) async {
    try {
      return await _apiService
          .updateTrader(context, id: id, name: name, phone: phone, pass: pass)
          .then((value) => value);
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> addTrader(BuildContext context,
      {required String name,
      required String phone,
      required String pass}) async {
    return await _apiService
        .addTrader(context, name: name, phone: phone, pass: pass)
        .then((value) => value);
  }

  Future<bool> deleteTrader(BuildContext context, {required int id}) async {
    try {
      return await _apiService
          .deleteTrader(context, id: id)
          .then((value) => value);
    } catch (e) {
      print(e);
      return false;
    }
  }
}
