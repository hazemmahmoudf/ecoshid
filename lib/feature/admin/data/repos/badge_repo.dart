import 'package:dio/dio.dart';

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../feature/auth/data/model/default_response.dart';
import '../models/add_badge_response_body.dart';
import '../models/badge_details_response_body.dart';
import '../models/badges_response_body.dart';
import '../models/update_badge_response_body.dart';

class BadgeRepo {
  final ApiService _apiService;

  BadgeRepo(this._apiService);

  Future<ApiResult<AddBadgeResponseBody>> addBadge({
    required String name,
    required String description,
    required String imagePath,
  }) async {
    try {
      final formData = FormData.fromMap({
        "name": name,
        "description": description,
        "badgeIcon": await MultipartFile.fromFile(
          imagePath,
          filename: imagePath.split('/').last,
        ),
      });

      final response = await _apiService.addBadge(formData);

      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<BadgesResponseBody>> getBadges() async {
    try {
      final response = await _apiService.getBadges();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<BadgeDetailsResponseBody>> getBadge(String id) async {
    try {
      final response = await _apiService.getBadge(id);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<DefaultResponse>> deleteBadge(String id) async {
    try {
      final response = await _apiService.deleteBadge(id);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<UpdateBadgeResponseBody>> updateBadge({
    required String id,
    required String name,
    required String description,
    String? imagePath,
  }) async {
    try {
      final Map<String, dynamic> data = {
        "name": name,
        "description": description,
      };

      if (imagePath != null && imagePath.isNotEmpty) {
        data["badgeIcon"] = await MultipartFile.fromFile(
          imagePath,
          filename: imagePath.split('/').last,
        );
      }

      final formData = FormData.fromMap(data);
      final response = await _apiService.updateBadge(id, formData);

      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
