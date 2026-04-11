import 'package:ecoshid/feature/plan/data/models/current_plan_response.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';

class PlanRepo {
  final ApiService _apiService;

  PlanRepo(this._apiService);

  // -------- GET CURRENT PLAN --------
  Future<ApiResult<CurrentPlanResponse>> getCurrentPlan() async {
    try {
      final response = await _apiService.getCurrentPlan();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
