import 'package:flutter/material.dart';

import '../../../../../core/networking/api_error_handler.dart';
import '../../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_services/api_service_drivers.dart';
import '../models/driver_response.dart';

class DriversRepo {
  final ApiServiceDrivers _apiService;

  DriversRepo(this._apiService);
  Future<ApiResult<DriverResponse>> drivers(
      int perPage, int page, String search) async {
    try {
      final response = await _apiService.getDrivers(perPage, page, search);
      return ApiResult.success(response);
    } catch (e) {
      print(e);
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }

  Future<bool> addDriver(BuildContext context,
      {required String name,
      required String phone,
      required String pass}) async {
    try {
      return await _apiService
          .addDriver(context: context, name: name, phone: phone, pass: pass)
          .then((value) => value);
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> updateDriver(BuildContext context,
      {required int id,
      required String name,
      required String phone,
      required String pass}) async {
    try {
      return await _apiService
          .updateDriver(
              context: context, id: id, name: name, phone: phone, pass: pass)
          .then((value) => value);
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> deleteDriver(BuildContext context, {required int id}) async {
    try {
      return await _apiService
          .deleteDriver(context: context, id: id)
          .then((value) => value);
    } catch (e) {
      print(e);
      return false;
    }
  }
}
