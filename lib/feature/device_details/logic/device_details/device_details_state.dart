
import 'package:ecoshid/feature/device_details/data/models/analyze_reading_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/networking/api_error_model.dart';
import '../../../../core/shared/models/device_model.dart';
import '../../data/models/health_model.dart';
part 'device_details_state.freezed.dart';

@Freezed()
class DeviceDetailsState with _$DeviceDetailsState{
  const factory DeviceDetailsState.initial() = _Initial;
  const factory DeviceDetailsState.loading() = _Loading;
  const factory DeviceDetailsState.success({
    DeviceModel? device,
    HealthModel? health,
   @Default([]) List<AnalyzeReadingModel> analyzeReading,
    String? recommendation,
  }) = _Success;
  const factory DeviceDetailsState.error({
    required ApiErrorModel errorModel,
  }) = _Error;
}
