import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/plan_response.dart';

part 'plan_state.freezed.dart';

@freezed
class PlanState with _$PlanState {
  const factory PlanState.initial() = _Initial;

  const factory PlanState.loading() = _Loading;

  const factory PlanState.success({
    required PlanResponse plan,
  }) = _Success;

  const factory PlanState.error({
    required String message,
  }) = _Error;
}
