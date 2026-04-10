import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../models/dashboard_response.dart';

class HomeRepo {
  final ApiService _apiService;

  HomeRepo(this._apiService);

  // -------- GET DASHBOARD --------
  Future<ApiResult<DashboardResponse>> getDashboard() async {
    try {
      final response = await _apiService.getDashboard();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
