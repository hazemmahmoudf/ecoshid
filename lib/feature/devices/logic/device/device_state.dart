import 'package:ecoshid/core/networking/api_error_model.dart';
import 'package:ecoshid/feature/admin/data/models/category_data.dart';
import 'package:ecoshid/feature/devices/data/models/analyze_reading_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../admin/data/models/location_data.dart';
import '../../data/models/device_model.dart';
import '../../../../core/utils/request_state.dart';
import '../../data/models/health_model.dart';

part 'device_state.freezed.dart';

enum FilterType { location, category }

@freezed
sealed class DeviceState with _$DeviceState {
  const factory DeviceState({
    // Lists
    @Default([]) List<DeviceModel> allDevices,
    @Default([]) List<DeviceModel> filteredDevices,
    @Default([]) List<CategoryData> activeCategories,
    @Default([]) List<LocationData> activeLocations,
    @Default([]) List<AnalyzeReadingModel?> analyzeReadings,

    // Single Objects
    DeviceModel? device,
    HealthModel? health,
    String? recommendation,

    // Filter Status
    String? selectedCategoryId,
    String? selectedLocationId,
    @Default(FilterType.location) FilterType filterType,

    // Request Statuses
    @Default(RequestState.initial) RequestState getDevicesStatus,
    @Default(RequestState.initial) RequestState getDeviceStatus,
    @Default(RequestState.initial) RequestState createDeviceStatus,
    @Default(RequestState.initial) RequestState deleteDeviceStatus,
    @Default(RequestState.initial) RequestState updateDeviceStatus,
    @Default(RequestState.initial) RequestState getDeviceRecommendationStatus,
    @Default(RequestState.initial) RequestState getDeviceHealthStatus,

    @Default({}) Map<String, RequestState> devicePowerStatusById,

    String? loadingDeviceId,

    // Error Handling
    ApiErrorModel? errorModel,
  }) = _DeviceState;
}
