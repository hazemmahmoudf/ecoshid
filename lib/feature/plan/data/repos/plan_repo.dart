import 'package:ecoshid/feature/plan/data/models/current_plan_response.dart';
import 'package:ecoshid/feature/plan/data/models/edit_plan_request_body.dart';
import 'package:ecoshid/feature/plan/data/models/plan_request_body.dart';
import 'package:ecoshid/feature/plan/data/models/plan_response.dart';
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

  // -------- ADD NEW PLAN --------
  Future<ApiResult<PlanResponse>> addPlan(PlanRequestBody requestBody) async {
    try {
      final response = await _apiService.addPlan(requestBody);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  // -------- EDIT EXISTING PLAN --------
  Future<ApiResult<PlanResponse>> editPlan(
    String planId,
    EditPlanRequestBody requestBody,
  ) async {
    try {
      final response = await _apiService.updatePlan(planId, requestBody);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
