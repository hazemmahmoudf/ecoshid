import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../feature/auth/data/model/default_response.dart';
import '../models/add_location_response_body.dart';
import '../models/location_details_response_body.dart';
import '../models/locations_response_body.dart';
import '../models/update_location_response_body.dart';

class LocationRepo {
  final ApiService _apiService;

  // 🟢 Cache storage
  LocationsResponseBody? _cachedLocations;

  LocationRepo(this._apiService);

  Future<ApiResult<AddLocationResponseBody>> addLocation({
    required String name,
  }) async {
    try {
      final requestBody = {"name": name};
      final response = await _apiService.addLocation(requestBody);
      _cachedLocations = null; // 🔴 Clear cache
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<LocationsResponseBody>> getLocations() async {
    // 🟡 Return cached data if available
    if (_cachedLocations != null) {
      return ApiResult.success(_cachedLocations!);
    }

    try {
      final response = await _apiService.getLocations();
      _cachedLocations = response; // 🔵 Save to cache
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<LocationDetailsResponseBody>> getLocation(String id) async {
    try {
      final response = await _apiService.getLocation(id);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<DefaultResponse>> deleteLocation(String id) async {
    try {
      final response = await _apiService.deleteLocation(id);
      _cachedLocations = null; // 🔴 Clear cache
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<UpdateLocationResponseBody>> updateLocation({
    required String id,
    required String name,
  }) async {
    try {
      final requestBody = {"name": name};
      final response = await _apiService.updateLocation(id, requestBody);
      _cachedLocations = null; // 🔴 Clear cache
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
