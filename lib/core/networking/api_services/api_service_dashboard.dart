import 'package:Orange_Express/core/networking/api_constants.dart';
import 'package:dio/dio.dart';

import '../../../feature/dashboard/data/models/dashboard_response.dart';
import '../../helpers/main_class.dart';

class ApiServiceDashboard {
  ApiServiceDashboard(
    this._dio, {
    this.baseUrl,
  }) {
    baseUrl ??= ApiConstants.orangeexpress_BaseUrl;
  }

  final Dio _dio;

  String? baseUrl;
  static String selectedCategoryName = '';

  Future<DashboardResponse> getDashboard(
    DateTime date,
  ) async {
    final extra = <String, dynamic>{};
    final headers = <String, dynamic>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${MainClass.currUserToken}'
    };
    final params = <String, dynamic>{'date': date};
    return await _dio
        .fetch<dynamic>(Options(
          method: 'GET',
          headers: headers,
          extra: extra,
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
        )
            .compose(
              _dio.options,
              ApiConstants.apiHomeDate,
              queryParameters: params,
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )))
        .then((result) => DashboardResponse.fromJson(result.data!));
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
