import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/models/edit_plan_request_body.dart';
import '../../data/repos/plan_repo.dart';
import 'edit_plan_state.dart';

enum LimitType { cost, kwh }

class EditPlanCubit extends Cubit<EditPlanState> {
  final PlanRepo _planRepo;
  final String planId; // ID of the plan being edited

  // -------- Controllers --------
  late final TextEditingController costController = TextEditingController();
  late final TextEditingController limitController = TextEditingController();

  // -------- State Variables --------
  LimitType selectedType = LimitType.cost;

  EditPlanCubit(this._planRepo, {required this.planId})
      : super(const EditPlanState.initial());

  // -------- Change Plan Type --------
  void changePlanType(LimitType type) {
    selectedType = type;
    // Clear validation errors when switching types
    emit(const EditPlanState.initial());
    // Clear the value when switching types
    if (type == LimitType.cost) {
      limitController.clear();
    } else {
      costController.clear();
    }
  }

  // -------- Clear Error State --------
  void clearError() {
    if (isClosed) return;
    emit(const EditPlanState.initial());
  }

  // -------- EDIT PLAN --------
  Future<void> submitEditPlan() async {
    if (isClosed) return;

    emit(const EditPlanState.loading());

    // Build request body based on selected type
    final requestBody = selectedType == LimitType.cost
        ? EditPlanRequestBody.withCost(
            maxCost: costController.text.trim(),
          )
        : EditPlanRequestBody.withKwh(
            maxKwh: limitController.text.trim(),
          );

    final result = await _planRepo.editPlan(planId, requestBody);

    if (isClosed) return;

    result.when(
      success: (planResponse) {
        if (isClosed) return;
        emit(EditPlanState.success(plan: planResponse));
      },
      failure: (error) {
        if (isClosed) return;
        emit(
          EditPlanState.error(
            message: error.apiErrorModel.message ?? 'Failed to edit plan',
          ),
        );
      },
    );
  }

  @override
  Future<void> close() {
    costController.dispose();
    limitController.dispose();
    return super.close();
  }
}
