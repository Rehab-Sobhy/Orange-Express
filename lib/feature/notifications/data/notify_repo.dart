import 'package:Orange_Express/core/networking/api_result.dart';
import '../../../core/networking/api_error_handler.dart';
import '../../../core/networking/api_services/api_service_notifications.dart';
import 'models/notify_response.dart';

class NotifyRepo {
  final ApiServiceNotifications _apiService;
  NotifyRepo(this._apiService);

  Future<ApiResult<NotifyResponse>> getUserNotify() async {
    try {
      final response = await _apiService.getNotifications();

      return ApiResult.success(response);
    } catch (e) {
      print(e);
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }

  Future<bool> setReadAll() async {
    try {
      return await _apiService.setReadAll().then((value) => value);
    } catch (e) {
      print(e);
      return false;
    }
  }
}
