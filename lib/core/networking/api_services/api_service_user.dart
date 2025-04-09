import 'package:Orange_Express/core/networking/api_constants.dart';
import 'package:Orange_Express/feature/login/data/login_response.dart';
import 'package:dio/dio.dart';

class ApiServiceUser {
  ApiServiceUser(
    this._dio, {
    this.baseUrl,
  }) {
    baseUrl ??= ApiConstants.apiBaseUrl;
  }

  final Dio _dio;

  String? baseUrl;
  static String selectedCategoryName = '';

  Future<LogInResponse> getUserLogIn(String phone, String pass) async {
    final extra = <String, dynamic>{};
    final headers = <String, dynamic>{};
    return await _dio
        .fetch<dynamic>(Options(
          method: 'POST',
          headers: headers,
          extra: extra,
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        ).compose(
          _dio.options,
          ApiConstants.apiUserLogin,
          queryParameters: {
            "phone": phone,
            "password": pass,
            "fcm_token":
                "dyDL1z_PQV-AyDF6VnPXXq:APA91bFFfTzLVWMBTP-AFnM6PLwImJL7pkzuiYQMT746qB8duwmuO21Kh5nJEEbJ9W2YZIeWIoKE0i7XdCzOu42ITjXtmLOBW9NXbYa2qeUK7uMs5T6EBmQ"
          },
        ).copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )))
        .then((result) => LogInResponse.fromJson(result.data!));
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
