import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../model/auth_response.dart';
import '../model/register_request_body.dart';

class RegisterRepo {
  final ApiService _apiService;

  RegisterRepo(this._apiService);

  /// Call register API
  Future<ApiResult<AuthResponse>> register(
      RegisterRequestBody registerRequestBody) async {
    try {
      // Retrofit / Dio call
      final response = await _apiService.signup(registerRequestBody);

      // Success
      return ApiResult.success(response);
    } catch (error) {
      // Handle Dio & other errors
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
