import 'package:Orange_Express/core/networking/api_result.dart';
import 'package:Orange_Express/feature/login/data/login_response.dart';

import '../../../../core/networking/api_services/api_service_user.dart';
import '../../../core/networking/api_error_handler.dart';

class LogInRepo {
  final ApiServiceUser _apiService;
  LogInRepo(this._apiService);
  // Future<ApiResult<String>> LogInAdd(
  //     int tripId )async {

  //   try {
  //     final response = await _apiService.LogInAddRemove();
  //     return ApiResult.success(response);
  //   } catch (e) {
  //     print(e);
  //     return ApiResult.failure(ErrorHandler.handle(e));
  //   }
  // }

  Future<ApiResult<LogInResponse>> getUserLogIn(
      String phone, String pass) async {
    try {
      final response = await _apiService.getUserLogIn(phone, pass);

      return ApiResult.success(response);
    } catch (e) {
      print(e);
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }
}
