

import 'package:freezed_annotation/freezed_annotation.dart';
part 'delete_device_state.freezed.dart';
@Freezed()
class DeleteDeviceState with _$DeleteDeviceState{
  const factory DeleteDeviceState.initial() = _Initial;
  const factory DeleteDeviceState.loading() = _Loading;
  const factory DeleteDeviceState.success({
    required String message,
  }) = _Success;
  const factory DeleteDeviceState.error({
    required String message,
  }) = _Error;
}