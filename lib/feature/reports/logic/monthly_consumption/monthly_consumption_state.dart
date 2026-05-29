import 'package:ecoshid/core/networking/api_error_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/monthly_consumption_response.dart';

part 'monthly_consumption_state.freezed.dart';

@freezed
class MonthlyConsumptionState with _$MonthlyConsumptionState {
  const factory MonthlyConsumptionState.initial() = _Initial;
  const factory MonthlyConsumptionState.loading() = _Loading;
  const factory MonthlyConsumptionState.success(MonthlyConsumptionResponse response) = _Success;
  const factory MonthlyConsumptionState.error(ApiErrorModel error) = _Error;
}
