import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/plan_response.dart';

part 'add_plan_state.freezed.dart';

@freezed
class AddPlanState with _$AddPlanState {
  const factory AddPlanState.initial() = _Initial;

  const factory AddPlanState.loading() = _Loading;

  const factory AddPlanState.success({
    required PlanResponse plan,
  }) = _Success;

  const factory AddPlanState.error({
    required String message,
  }) = _Error;
}
