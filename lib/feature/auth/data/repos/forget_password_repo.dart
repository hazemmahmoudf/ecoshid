import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../model/forget_password_request_body.dart';
import '../model/forget_password_response.dart';

class ForgetPasswordRepo {
  final ApiService _apiService;

  ForgetPasswordRepo(this._apiService);

  Future<ApiResult<ForgetPasswordResponse>> forgetPassword(
    ForgetPasswordRequestBody requestBody,
  ) async {
    try {
      // Retrofit call
      final response = await _apiService.forgetPassword(requestBody);

      // Success
      return ApiResult.success(response);
    } catch (error) {
      // Handle Dio & other errors
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
