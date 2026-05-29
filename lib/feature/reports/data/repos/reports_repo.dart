import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../models/month_usage_response.dart';
import '../models/monthly_consumption_response.dart';
import '../models/top_devices_response.dart';
import '../models/weekly_consumption_response.dart';
import '../models/yearly_consumption_response.dart';

class ReportsRepo {
  final ApiService _apiService;
  ReportsRepo(this._apiService);

  Future<ApiResult<MonthUsageResponse>> getMonthUsage(int year, int month) async {
    try {
      final response = await _apiService.getMonthUsage(year, month);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<WeeklyConsumptionResponse>> getWeeklyConsumption(int year, int month) async {
    try {
      final response = await _apiService.getWeeklyConsumption(year, month);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<MonthlyConsumptionResponse>> getMonthlyConsumption(int year) async {
    try {
      final response = await _apiService.getMonthlyConsumption(year);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<YearlyConsumptionResponse>> getYearlyConsumption(int year) async {
    try {
      final response = await _apiService.getYearConsumption(year);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<TopDevicesResponse>> getTopDevices(int year, int month) async {
    try {
      final response = await _apiService.getTopDevices(year, month);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
