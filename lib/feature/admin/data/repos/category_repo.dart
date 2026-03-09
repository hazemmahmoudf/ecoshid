import 'package:dio/dio.dart';

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../models/add_category_response_body.dart';
import '../models/categories_response_body.dart';

class CategoryRepo {
  final ApiService _apiService;

  CategoryRepo(this._apiService);

  Future<ApiResult<AddCategoryResponseBody>> addCategory({
    required String name,
    required String iconPath,
  }) async {
    try {
      final formData = FormData.fromMap({
        "name": name,
        "icon": await MultipartFile.fromFile(
          iconPath,
          filename: iconPath.split('/').last,
        ),
      });

      final response = await _apiService.addCategory(formData);

      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<CategoriesResponseBody>> getCategories() async {
    try {
      final response = await _apiService.getCategories();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}