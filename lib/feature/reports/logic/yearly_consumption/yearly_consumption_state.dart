import 'package:ecoshid/core/networking/api_error_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/yearly_consumption_response.dart';

part 'yearly_consumption_state.freezed.dart';

@freezed
class YearlyConsumptionState with _$YearlyConsumptionState {
  const factory YearlyConsumptionState.initial() = _Initial;
  const factory YearlyConsumptionState.loading() = _Loading;
  const factory YearlyConsumptionState.success(YearlyConsumptionResponse response) = _Success;
  const factory YearlyConsumptionState.error(ApiErrorModel error) = _Error;
}
