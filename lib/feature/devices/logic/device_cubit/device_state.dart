import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/device_model.dart';
import '../../data/models/category_model.dart';
import '../../data/models/location_model.dart';
import '../../../../core/utils/request_state.dart';

part 'device_state.freezed.dart';

enum FilterType { location, category }
@freezed
abstract class DeviceState with _$DeviceState {
  const factory DeviceState({
    // ======== Devices ========
    @Default([]) List<DeviceModel> devices,
    @Default([]) List<DeviceModel> allDevices,
    DeviceModel? device,
    @Default(false) bool devicesEmpty,

    // ======== Filters (للـ UI فقط) ========
    @Default([]) List<CategoryModel> categories,
    @Default([]) List<LocationModel> locations,
    @Default(FilterType.location) FilterType selectedFilter,

    // ======== النسخ الكاملة لكل الاستخدامات ========
    @Default([]) List<CategoryModel> allCategories,
    @Default([]) List<LocationModel> allLocations,

    // ======== Selection ========
    String? selectedCategoryName,
    String? selectedCategoryId,
    String? selectedLocationName,
    String? selectedLocationId,

    // ======== UI ========
    @Default(0) int selectedCardIndex,

    // ======== States ========
    @Default(RequestState.initial) RequestState getDevicesState,
    @Default(RequestState.initial) RequestState getCategoriesState,
    @Default(RequestState.initial) RequestState getLocationsState,
    @Default(RequestState.initial) RequestState createDeviceState,
    @Default(RequestState.initial) RequestState deleteDeviceState,
    @Default(RequestState.initial) RequestState updateDeviceState,
    @Default(RequestState.initial) RequestState getDeviceState,

    // ======== Errors ========
    String? errorMessageDevices,
    String? errorMessageCategories,
    String? errorMessageLocations,
    String? errorMessageCreateDevice,
    String? errorMessageDeleteDevice,
    String? errorMessageUpdateDevice,
    String? errorMessageGetDevice,
  }) = _DeviceState;
}