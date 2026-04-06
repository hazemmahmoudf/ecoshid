// ignore_for_file: avoid_print

import 'dart:developer';

import 'package:ecoshid/core/networking/api_error_handler.dart';
import 'package:ecoshid/core/networking/api_result.dart';
import 'package:ecoshid/core/networking/api_service.dart';
import 'package:ecoshid/feature/devices/data/models/add_device_request.dart';
import 'package:ecoshid/feature/devices/data/models/add_device_response.dart';
import 'package:ecoshid/feature/devices/data/models/delete_device_response.dart';
import 'package:ecoshid/feature/devices/data/models/device_details_response.dart';
import 'package:ecoshid/feature/devices/data/models/device_model.dart';
import 'package:ecoshid/feature/devices/data/models/recommendation_response.dart';
import 'package:ecoshid/feature/devices/data/models/update_device_request.dart';
import 'package:ecoshid/feature/devices/data/models/update_device_response.dart';

import '../models/device_recommendation_model.dart';

class DevicesRepo {
  final ApiService _apiService;

  DevicesRepo(this._apiService);

  // ============ get all devices ==================
  Future<ApiResult<List<DeviceModel>>> getAllDevices() async {
    try {
      final response = await _apiService.getDevices();

      final devices = response.data;

      log("Devices fetched: $devices");
      log("success");
      log("response.devices");

      return ApiResult.success(response.data);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  //   =================== get device details ==============
  Future<ApiResult<DeviceDetailsResponse>> getDeviceDetailsById(String deviceId) async {
    try {
      final response = await _apiService.getDeviceDetails(deviceId);
      final device = response;
      log("device fetched:$device");
      log("success");
      log("response.device");
      return ApiResult.success(device);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  //   =================== delete device ==============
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

  //   =================== Update device ==============
  Future<ApiResult<UpdateDeviceResponse>> updateDeviceById(
    String deviceId,
    UpdateDeviceRequest device,
  ) async {
    try {
      final response = await _apiService.updateDevice(deviceId, device);
      final updateDevice = response;
      log("device fetched:$updateDevice");
      log("success");
      log("response.updateDevice");

      return ApiResult.success(updateDevice);
    } catch (error) {
      log("error");
      print(error.toString());
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  //   =================== add device ==============
  Future<ApiResult<AddDeviceResponse>> addDevice(
    AddDeviceRequest device,
  ) async {
    try {
      final response = await _apiService.addDevice(device);
      final addDevice = response;
      log("device fetched:$addDevice");
      log("success");
      log("response.addDevice");
      return ApiResult.success(addDevice);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  //   =================== get device recommendation ==============
  Future<ApiResult<RecommendationResponse>> getDeviceRecommendation(
    String deviceId,
  ) async {
    try {
      final response = await _apiService.getDeviceRecommendation(deviceId);
      final recommendation = response;
      log("device recommendation fetched:$recommendation");
      log("success");
      log("response.recommendation");
      return ApiResult.success(recommendation);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
//   ---- UPDATE DEVICE STATUS ----
Future<ApiResult<DeviceDetailsResponse>> updateDeviceStatus(
    String deviceId, String status) async {
  try {
    final response = await _apiService.updateDeviceStatus(
      deviceId,
      {"status": status},
    );
    final updatedDevice = response;
    log("device status updated: $updatedDevice");
    log("success");
    log("response.updateDeviceStatus");
    return ApiResult.success(updatedDevice);
  }
  catch (error) {
    return ApiResult.failure(ErrorHandler.handle(error));
  }
}

}
