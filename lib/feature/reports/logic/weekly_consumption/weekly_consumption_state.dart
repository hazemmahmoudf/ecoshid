import 'package:ecoshid/core/networking/api_error_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/weekly_consumption_response.dart';

part 'weekly_consumption_state.freezed.dart';

@freezed
class WeeklyConsumptionState with _$WeeklyConsumptionState {
  const factory WeeklyConsumptionState.initial() = _Initial;
  const factory WeeklyConsumptionState.loading() = _Loading;
  const factory WeeklyConsumptionState.success(WeeklyConsumptionResponse response) = _Success;
  const factory WeeklyConsumptionState.error(ApiErrorModel error) = _Error;
}
