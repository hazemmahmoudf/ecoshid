import 'package:ecoshid/feature/admin/data/models/category_data.dart';
import 'package:ecoshid/feature/devices/data/models/device_recommendation_model.dart';
import 'package:ecoshid/feature/devices/data/models/recommendation_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../admin/data/models/location_data.dart';
import '../../data/models/device_model.dart';
import '../../../../core/utils/request_state.dart';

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

    // Single Object
    DeviceModel? device,
    DeviceRecommendationModel? recommendation,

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

    @Default({}) Map<String, RequestState> devicePowerStatusById,

    String? loadingDeviceId,



    // Error Handling
    String? errorMessage,
  }) = _DeviceState;
}
