import 'dart:developer';

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/shared/models/device_model.dart';

class AllDevicesRepo {
  final ApiService _apiService;
  AllDevicesRepo(this._apiService);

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

}