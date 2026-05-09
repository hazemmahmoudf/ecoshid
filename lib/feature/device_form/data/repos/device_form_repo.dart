import 'dart:developer';

import 'package:ecoshid/core/networking/api_service.dart';

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../models/add_device_request.dart';
import '../models/add_device_response.dart';
import '../models/update_device_request.dart';
import '../models/update_device_response.dart';

class DeviceFormRepo {
  final ApiService _apiService;
  DeviceFormRepo(this._apiService);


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
      log(error.toString());
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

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
}