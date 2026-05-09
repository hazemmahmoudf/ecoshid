import 'package:ecoshid/core/networking/api_error_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/shared/models/device_model.dart';

part 'all_devices_state.freezed.dart';

@freezed
class AllDevicesState with _$AllDevicesState {
  const factory AllDevicesState.initial() = _Initial;

  const factory AllDevicesState.loading() = _Loading;

  const factory AllDevicesState.success({
    required List<DeviceModel> devices,
    @Default('All') String selectedCategory,
    @Default('All') String selectedLocation,
    @Default(true) bool isCategoryFilter,
  }) = _Success;

  const factory AllDevicesState.error({
    required ApiErrorModel errorModel,
  }) = _Error;
}
