import 'package:Orange_Express/core/networking/api_constants.dart';
import 'package:dio/dio.dart';

import '../../../feature/bill_pays/data/models/bill_pays_response.dart';
import '../../helpers/main_class.dart';

class ApiServiceBillPays {
  ApiServiceBillPays(
    this._dio, {
    this.baseUrl,
  }) {
    baseUrl ??= ApiConstants.apiBaseUrl;
  }

  final Dio _dio;

  String? baseUrl;
  static String selectedCategoryName = '';

  Future<BillPaysResponse> getBillPays(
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
          ApiConstants.apiGetBillPays,
          queryParameters: params,
          options: Options(
            method: 'GET',
            headers: headers,
            extra: extra,
            sendTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(seconds: 30),
          ),
        )
        .then((result) =>
            BillPaysResponse.fromJson(result.data! as Map<String, dynamic>));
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
