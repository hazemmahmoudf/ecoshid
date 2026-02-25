import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../model/auth_response.dart';
import '../model/default_response.dart';
import '../model/login_request_body.dart';

class AuthRepo {
  final ApiService _apiService;
  AuthRepo(this._apiService);

  // -------- LOGIN --------
  Future<ApiResult<AuthResponse>> login(LoginRequestBody body) async {
    try {
      final response = await _apiService.login(body);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

    // -------- LOGOUT --------
  Future<ApiResult<DefaultResponse>> logout() async {
    try {
      final response = await _apiService.logout();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

    // -------- DELETE USER --------
  Future<ApiResult<DefaultResponse>> deleteUser() async {
    try {
      final response = await _apiService.deleteUser();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
