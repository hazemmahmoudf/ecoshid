import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/device_model.dart';
import '../../data/models/category_model.dart';
import '../../data/models/location_model.dart';
import '../../../../core/utils/request_state.dart';

part 'device_state.freezed.dart';

enum FilterType { location, category }

@freezed
sealed class DeviceState with _$DeviceState {
  const factory DeviceState({
    // Lists
    @Default([]) List<DeviceModel> allDevices,
    @Default([]) List<DeviceModel> filteredDevices,
    @Default([]) List<CategoryModel> activeCategories,
    @Default([]) List<LocationModel> activeLocations,
    
    // Single Object
    DeviceModel? device,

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

    // Error Handling
    String? errorMessage,
  }) = _DeviceState;
}
