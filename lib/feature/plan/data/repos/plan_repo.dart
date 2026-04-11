import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../models/plan_response.dart';

class PlanRepo {
  final ApiService _apiService;

  PlanRepo(this._apiService);

  // -------- GET CURRENT PLAN --------
  Future<ApiResult<PlanResponse>> getCurrentPlan() async {
    try {
      final response = await _apiService.getCurrentPlan();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
