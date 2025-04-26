import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../../core/networking/api_error_handler.dart';
import '../../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_services/api_service_settings.dart';
import '../models/setting_response.dart';

class SettingssRepo {
  final ApiServiceSettings _apiService;

  SettingssRepo(this._apiService);
  Future<ApiResult<SettingResponse>> getSettings() async {
    try {
      final response = await _apiService.getSettings().then((value) => value);
      return ApiResult.success(response);
    } catch (e) {
      print(e);
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }

  Future<bool> updateSettings(BuildContext context,
      {required String name,
      required String phone,
      required String password,
      required String address,
      required String phone_numbers,
      File? icon}) async {
    try {
      return await _apiService
          .updateSetting(
              context: context,
              name: name,
              phone: phone,
              pass: password,
              address: address,
              phone_numbers: phone_numbers,
              icon: icon)
          .then((value) => value);
    } catch (e) {
      print(e);
      return false;
    }
  }
}
