import 'package:Orange_Express/core/networking/api_constants.dart';
import 'package:dio/dio.dart';

import '../../../feature/notifications/data/models/notify_response.dart';
import '../../helpers/main_class.dart';

class ApiServiceNotifications {
  ApiServiceNotifications(
    this._dio, {
    this.baseUrl,
  }) {
    baseUrl ??= ApiConstants.orangeexpress_BaseUrl;
  }

  final Dio _dio;

  String? baseUrl;
  static String selectedCategoryName = '';

  Future<NotifyResponse> getNotifications() async {
    NotifyResponse notifyResponse = await _dio
        .fetch<dynamic>(Options(
      method: 'GET',
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer ${MainClass.currUserToken}'
      },
      sendTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
    )
            .compose(
              _dio.options,
              ApiConstants.apiGetNotifications,
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )))
        .then((result) {
      return NotifyResponse.fromJson(result.data!);
    });
    // if (notifyResponse.data!.where((e) => e.is_read == 0).isNotEmpty) {
    //   MainClass.notifyWindows();
    // }
    return notifyResponse;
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

  Future<bool> setReadAll() async {
    try {
      {
        return await _dio
            .fetch<dynamic>(Options(
              method: 'POST',
              headers: {
                'Content-Type': 'application/json',
                'Accept': 'application/json',
                'Authorization': 'Bearer ${MainClass.currUserToken}'
              },
              sendTimeout: const Duration(seconds: 60),
              receiveTimeout: const Duration(seconds: 60),
            )
                .compose(
                  _dio.options,
                  ApiConstants.apiNotificationsIsRead,
                )
                .copyWith(
                    baseUrl: _combineBaseUrls(
                  _dio.options.baseUrl,
                  baseUrl,
                )))
            .then((result) =>
                result.statusCode == 200 || result.statusCode == 201);
      }
    } catch (e) {
      return false;
    }
  }
}
