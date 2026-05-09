import 'package:ecoshid/core/shared/models/device_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'update_status_state.freezed.dart';

@Freezed()
class UpdateStatusState with _$UpdateStatusState {
  const factory UpdateStatusState.initial() = _Initial;
  const factory UpdateStatusState.loading() = _Loading;
  const factory UpdateStatusState.success() = _Success;
  const factory UpdateStatusState.failure(String message) = _Failure;
}
