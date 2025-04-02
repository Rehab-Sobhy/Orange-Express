import '../../../../core/networking/api_services/api_service_user.dart';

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

  Future<String> getUserLogIn(String mail, String pass) async {
    try {
      return await _apiService.getUserLogIn(mail, pass);
    } catch (e) {
      print(e);
      return "";
    }
  }
}
