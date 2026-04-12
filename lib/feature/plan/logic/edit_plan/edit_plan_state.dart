import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/plan_response.dart';

part 'edit_plan_state.freezed.dart';

@freezed
class EditPlanState with _$EditPlanState {
  const factory EditPlanState.initial() = _Initial;
  const factory EditPlanState.loading() = _Loading;
  const factory EditPlanState.success({required PlanResponse plan}) = _Success;
  const factory EditPlanState.error({required String message}) = _Error;
}
