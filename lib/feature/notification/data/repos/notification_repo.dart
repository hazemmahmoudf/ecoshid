
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../models/mark_read_response_body.dart';
import '../models/notifications_response_body.dart';
import '../models/register_token_request_body.dart';
import '../models/register_token_response_body.dart';

class NotificationRepo {
  final ApiService _apiService;

  NotificationRepo(this._apiService);

  Future<ApiResult<RegisterTokenResponseBody>> registerToken(
    RegisterTokenRequestBody request,
  ) async {
    try {
      final response = await _apiService.registerToken(request);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<NotificationsResponseBody>> getMyNotifications() async {
    try {
      final response = await _apiService.getMyNotifications();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<MarkReadResponseBody>> markNotificationAsRead(
    String notificationId,
  ) async {
    try {
      final response = await _apiService.markNotificationAsRead(notificationId);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
