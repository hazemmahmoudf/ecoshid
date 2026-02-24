import 'package:ecoshid/core/networking/api_result.dart';
import 'package:ecoshid/core/networking/api_service.dart';
import 'package:ecoshid/feature/devices/data/models/add_device_request.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../models/category_model.dart';
import '../models/delete_device_response.dart';
import '../models/device_model.dart';

class DeviceRepo {
  final ApiService _apiService;

  DeviceRepo(this._apiService);

  Future<ApiResult<List<DeviceModel>>> getDevices() async {
    try {
      final response = await _apiService.getDevices();

      final devices = response.data ?? [];

      print("Devices fetched: $devices");
      print("success");
      print("response.devices");

      return ApiResult.success(response.data);
    } catch (error) {
      print("API error: $error");

      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<AddDeviceResponse>> addDevice(
    AddDeviceRequest addDevice,
  ) async {
    try {
      final response = await _apiService.addDevice(addDevice);
      print("response device: $response");
      return ApiResult.success(response);
    } catch (error) {
      print("error device: $error");
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<List<CategoryModel>>> getCategories() async {
    try {
      final response = await _apiService.getCategories();

      final categories = response.data;

      print("Categories fetched: $categories");

      return ApiResult.success(categories);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<DeleteDeviceResponse>> deleteDevice(String deviceId) async {
    final response = await _apiService.deleteDevice(deviceId);
    try {
      if (response.status == "success") {
        return ApiResult.success(response);
      } else {
        return ApiResult.failure(ErrorHandler.handle(response.message));
      }
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<AddDeviceResponse>> updateDevice(
    String deviceId,
    AddDeviceRequest newDevice,
  ) async {
    try {
      final response = await _apiService.updateDevice(deviceId, newDevice);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
  Future<ApiResult<DeviceModel>> getDeviceById(String deviceId) async {
    try {
      final response = await _apiService.getDeviceById(deviceId);
      return ApiResult.success(response.data);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
