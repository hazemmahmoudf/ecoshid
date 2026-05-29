import 'package:ecoshid/core/networking/api_error_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/top_devices_response.dart';

part 'top_device_state.freezed.dart';

@freezed
class TopDeviceState with _$TopDeviceState {
  const factory TopDeviceState.initial() = _Initial;
  const factory TopDeviceState.loading() = _Loading;
  const factory TopDeviceState.success(TopDevicesResponse response) = _Success;
  const factory TopDeviceState.error(ApiErrorModel error) = _Error;
}
