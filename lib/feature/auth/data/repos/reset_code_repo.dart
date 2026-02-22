import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../model/reset_code_request_body.dart';
import '../model/reset_code_response.dart';

class ResetCodeRepo {
  final ApiService _apiService;

  ResetCodeRepo(this._apiService);

  Future<ApiResult<ResetCodeResponse>> verifyResetCode(
    ResetCodeRequestBody requestBody,
  ) async {
    try {
  final response = await _apiService.resetCode(requestBody);
  return ApiResult.success(response);
} catch (error) {
  final apiError = ErrorHandler.handle(error);
  return ApiResult.failure(apiError); 
}

  }
}
