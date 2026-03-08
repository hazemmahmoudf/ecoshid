import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/device_model.dart';
import '../../../../core/utils/request_state.dart';

part 'device_state.freezed.dart';

enum FilterType { location, category }

@freezed
sealed class DeviceState with _$DeviceState {
  const factory DeviceState({
    @Default([]) List<DeviceModel> allDevices,
    @Default([]) List<DeviceModel> filteredDevices,
    DeviceModel? device,
    @Default(false) bool devicesLoading,

    String? selectedCategoryId,
    String? selectedLocationId,

    @Default(FilterType.location) FilterType filterType,

    @Default(RequestState.initial) RequestState getDevicesStatus,
    @Default(RequestState.initial) RequestState getDeviceStatus,
    @Default(RequestState.initial) RequestState createDeviceStatus,
    @Default(RequestState.initial) RequestState deleteDeviceStatus,
    @Default(RequestState.initial) RequestState updateDeviceStatus,

    String? errorMessage,
  }) = _DeviceState;
}
