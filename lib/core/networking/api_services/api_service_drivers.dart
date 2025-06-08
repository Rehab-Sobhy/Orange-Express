import 'package:Orange_Express/core/networking/api_constants.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../../feature/drivers/data/models/driver_response.dart';
import '../../Theming/colors.dart';
import '../../helpers/main_class.dart';

class ApiServiceDrivers {
  ApiServiceDrivers(
    this._dio, {
    this.baseUrl,
  }) {
    baseUrl ??= ApiConstants.orangeexpress_BaseUrl;
  }

  final Dio _dio;

  String? baseUrl;
  static String selectedCategoryName = '';

  Future<DriverResponse> getDrivers(
    int perPage,
    int page,
    String search,
  ) async {
    final extra = <String, dynamic>{};
    final headers = <String, dynamic>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${MainClass.currUserToken}'
    };
    final params = <String, dynamic>{
      'perPage': perPage,
      'page': page,
      'search': search
    };
    return await _dio
        .get(
          ApiConstants.apiGetDrivers,
          queryParameters: params,
          options: Options(
            method: 'GET',
            headers: headers,
            extra: extra,
            sendTimeout: const Duration(seconds: 60),
            receiveTimeout: const Duration(seconds: 60),
          ),
        )
        .then((result) =>
            DriverResponse.fromJson(result.data! as Map<String, dynamic>));
  }

  Future<bool> addDriver(
      {required String name,
      required String phone,
      required String pass,
      required BuildContext context}) async {
    try {
      return await _dio
          .fetch<dynamic>(Options(
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer ${MainClass.currUserToken}'
        },
        extra: {},
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ).compose(
        _dio.options,
        ApiConstants.apiDrivers,
        queryParameters: {"name": name, "phone": phone, "password": pass},
      ).copyWith(
              baseUrl: _combineBaseUrls(
        _dio.options.baseUrl,
        baseUrl,
      )))
          .then((result) {
        bool isSuccess = result.statusCode == 200 || result.statusCode == 201;

        return isSuccess;
      });
    } catch (e) {
      if (e is DioException) {
        switch (e.response!.statusCode) {
          case 422:
            MainClass.showErrorMessageDialog(
                context,
                'خطاء فى البيانات المدخلة',
                e.response!.data["message"],
                ColorManager.statusRed,
                Colors.white);
            return false;
          case 500:
            MainClass.showErrorMessageDialog(
                context,
                'خطاء داخلي على مستوى الخادم',
                e.response!.data["message"],
                ColorManager.statusRed,
                Colors.white);
            return false;

          default:
            MainClass.showErrorMessageDialog(
                context,
                'خطا غير معروف',
                e.response!.data["message"],
                ColorManager.statusRed,
                Colors.white);
            return false;
        }
      }
      return false;
    }
  }

  Future<bool> updateDriver(
      {required int id,
      required String name,
      required String phone,
      required String pass,
      required BuildContext context}) async {
    try {
      return await _dio
          .fetch<dynamic>(Options(
        method: 'PUT',
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer ${MainClass.currUserToken}'
        },
        extra: {},
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ).compose(
        _dio.options,
        '${ApiConstants.apiDrivers}/$id',
        data: {"name": name, "phone": phone, "pass": pass},
      ).copyWith(
              baseUrl: _combineBaseUrls(
        _dio.options.baseUrl,
        baseUrl,
      )))
          .then((result) {
        bool isSuccess = result.statusCode == 200 || result.statusCode == 201;

        return isSuccess;
      });
    } catch (e) {
      if (e is DioException) {
        switch (e.response!.statusCode) {
          case 422:
            MainClass.showErrorMessageDialog(
                context,
                'خطاء فى البيانات المدخلة',
                e.response!.data["message"],
                ColorManager.statusRed,
                Colors.white);
            return false;
          case 500:
            MainClass.showErrorMessageDialog(
                context,
                'خطاء داخلي على مستوى الخادم',
                e.response!.data["message"],
                ColorManager.statusRed,
                Colors.white);
            return false;

          default:
            MainClass.showErrorMessageDialog(
                context,
                'خطا غير معروف',
                e.response!.data["message"],
                ColorManager.statusRed,
                Colors.white);
            return false;
        }
      }
      return false;
    }
  }

  Future<bool> deleteDriver(
      {required int id, required BuildContext context}) async {
    try {
      return await _dio
          .fetch<dynamic>(Options(
        method: 'DELETE',
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer ${MainClass.currUserToken}'
        },
        extra: {},
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      )
              .compose(
                _dio.options,
                '${ApiConstants.apiDrivers}/$id',
              )
              .copyWith(
                  baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              )))
          .then((result) {
        bool isSuccess = result.statusCode == 200 || result.statusCode == 201;

        return isSuccess;
      });
    } catch (e) {
      if (e is DioException) {
        switch (e.response!.statusCode) {
          case 422:
            MainClass.showErrorMessageDialog(
                context,
                'خطاء فى البيانات المدخلة',
                e.response!.data["message"],
                ColorManager.statusRed,
                Colors.white);
            return false;
          case 500:
            MainClass.showErrorMessageDialog(
                context,
                'خطاء داخلي على مستوى الخادم',
                e.response!.data["message"],
                ColorManager.statusRed,
                Colors.white);
            return false;

          default:
            MainClass.showErrorMessageDialog(
                context,
                'خطا غير معروف',
                e.response!.data["message"],
                ColorManager.statusRed,
                Colors.white);
            return false;
        }
      }
      return false;
    }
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
