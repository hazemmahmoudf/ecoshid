import 'dart:developer';

import 'package:ecoshid/core/networking/api_service.dart';

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/shared/models/device_status_response.dart';
import '../models/delete_device_response.dart';
import '../models/device_health_response.dart';

class DeviceDetailsRepo {
  final ApiService _apiService;
  DeviceDetailsRepo(this._apiService);

  Future<ApiResult<DeviceHealthResponse>> getDeviceHealth(
    String deviceId,
  ) async {
    try {
      final response = await _apiService.getDeviceHealth(deviceId);

      log("Device health fetched successfully for: $deviceId");

      return ApiResult.success(response);
    } catch (error) {
      log("Error fetching device health: $error");
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<DeleteDeviceResponse>> deleteDeviceById(
    String deviceId,
  ) async {
    try {
      final response = await _apiService.deleteDevice(deviceId);
      final delete = response.message;
      log("device deleted: ${response.message}");
      log("success");
      log("response.delete");
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<ApiResult<DeviceStatusResponse>> updateDeviceStatus(
    String deviceId,
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await _apiService.updateDeviceStatus(deviceId, body);
      final delete = response.message;
      log("device deleted: ${response.message}");
      log("success");
      log("response.delete");
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
