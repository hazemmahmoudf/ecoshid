import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/current_plan_response.dart';

part 'plan_state.freezed.dart';

@freezed
class PlanState with _$PlanState {
  const factory PlanState.initial() = _Initial;

  const factory PlanState.loading() = _Loading;

  const factory PlanState.success({
    required CurrentPlanResponse plan,
  }) = _Success;

  const factory PlanState.error({
    required String message,
  }) = _Error;
}
