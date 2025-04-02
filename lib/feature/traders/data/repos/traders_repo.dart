import 'package:Orange_Express/core/networking/api_services/api_service_traders.dart';
import 'package:Orange_Express/feature/traders/data/models/traders_response.dart';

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
}
