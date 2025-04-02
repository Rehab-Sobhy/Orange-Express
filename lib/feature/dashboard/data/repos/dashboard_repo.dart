import '../../../../../core/networking/api_error_handler.dart';
import '../../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_services/api_service_dashboard.dart';
import '../models/dashboard_response.dart';

class DashboardRepo {
  final ApiServiceDashboard _apiService;

  DashboardRepo(this._apiService);

  Future<ApiResult<DashboardResponse>> dashboard(DateTime date) async {
    try {
      final response = await _apiService.getDashboard(date);
      return ApiResult.success(response);
    } catch (e) {
      print(e);
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }
}
