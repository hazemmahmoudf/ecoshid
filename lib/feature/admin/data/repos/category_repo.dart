import 'package:dio/dio.dart';

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../feature/auth/data/model/default_response.dart';
import '../models/add_category_response_body.dart';
import '../models/categories_response_body.dart';
import '../models/category_details_response_body.dart';
import '../models/update_category_response_body.dart';

class CategoryRepo {
  final ApiService _apiService;

  // 🟢 Cache storage
  CategoriesResponseBody? _cachedCategories;

  CategoryRepo(this._apiService);

  Future<ApiResult<AddCategoryResponseBody>> addCategory({
    required String name,
    required String iconPath,
  }) async {
    try {
      final formData = FormData.fromMap({
        "name": name,
        "categoryIcon": await MultipartFile.fromFile(
          iconPath,
          filename: iconPath.split('/').last,
        ),
      });

      final response = await _apiService.addCategory(formData);
      _cachedCategories = null; // 🔴 Clear cache to force refresh on next get
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<CategoriesResponseBody>> getCategories() async {
    // 🟡 If we have cached data, return it immediately
    if (_cachedCategories != null) {
      return ApiResult.success(_cachedCategories!);
    }
    
    try {
      final response = await _apiService.getCategories();
      _cachedCategories = response; // 🔵 Save to cache
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<CategoryDetailsResponseBody>> getCategory(String id) async {
    try {
      final response = await _apiService.getCategory(id);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<DefaultResponse>> deleteCategory(String id) async {
    try {
      final response = await _apiService.deleteCategory(id);
      _cachedCategories = null; // 🔴 Clear cache
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<UpdateCategoryResponseBody>> updateCategory({
    required String id,
    required String name,
    String? iconPath,
  }) async {
    try {
      final Map<String, dynamic> data = {"name": name};

      if (iconPath != null && iconPath.isNotEmpty) {
        data["categoryIcon"] = await MultipartFile.fromFile(
          iconPath,
          filename: iconPath.split('/').last,
        );
      }

      final formData = FormData.fromMap(data);
      final response = await _apiService.updateCategory(id, formData);
      _cachedCategories = null; // 🔴 Clear cache
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
