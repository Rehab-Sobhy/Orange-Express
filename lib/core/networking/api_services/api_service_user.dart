import 'package:Orange_Express/core/networking/api_constants.dart';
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

  Future<String> getUserLogIn(String mail, String pass) async {
    final data = FormData.fromMap({'phone': mail, 'password': pass});
    final extra = <String, dynamic>{};
    final headers = <String, dynamic>{};
    return await _dio
        .fetch<dynamic>(Options(
          method: 'GET',
          headers: headers,
          extra: extra,
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        )
            .compose(
              _dio.options,
              ApiConstants.apiUserLogin,
              data: data,
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )))
        .then((result) => result.data!["token"]);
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
