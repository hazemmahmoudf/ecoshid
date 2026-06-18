
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../notification/data/models/toggle_notifications_response.dart';
import '../model/change_password_request.dart';
import '../model/change_password_response.dart';
import '../model/profile_response.dart';
import '../model/update_profile_request.dart';

class ProfileRepo {
  final ApiService _apiService;

  ProfileRepo(this._apiService);

  // -------- GET PROFILE --------
  Future<ApiResult<ProfileResponse>> getProfile() async {
    try {
      final response = await _apiService.getProfile();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
    // -------- UPDATE PROFILE --------
  Future<ApiResult<ProfileResponse>> updateProfile(
    UpdateProfileRequest request,
  ) async {
    try {
      final response = await _apiService.updateProfile(request);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  // -------- CHANGE PASSWORD --------
  Future<ApiResult<ChangePasswordResponse>> changePassword(
    ChangePasswordRequest request,
  ) async {
    try {
      final response = await _apiService.changePassword(request);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  // -------- TOGGLE NOTIFICATIONS --------
  Future<ApiResult<ToggleNotificationsResponse>> toggleNotifications() async {
    try {
      final response = await _apiService.toggleNotifications();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
