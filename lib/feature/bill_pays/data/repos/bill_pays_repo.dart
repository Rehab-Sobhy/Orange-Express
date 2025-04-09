
import '../../../../../core/networking/api_error_handler.dart';
import '../../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_services/api_service_bill_pays.dart';
import '../models/bill_pays_response.dart';

class BillPaysRepo {
  final ApiServiceBillPays _apiService;

  BillPaysRepo(this._apiService);
  Future<ApiResult<BillPaysResponse>> getBillpays(
      int perPage, int page, String search) async {
    try {
      final response = await _apiService.getBillPays(perPage, page, search);
      return ApiResult.success(response);
    } catch (e) {
      print(e);
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }
}
