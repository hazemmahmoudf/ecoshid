import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/models/plan_request_body.dart';
import '../../data/repos/plan_repo.dart';
import 'add_plan_state.dart';

enum LimitType { cost, kwh }

class AddPlanCubit extends Cubit<AddPlanState> {
  final PlanRepo _planRepo;

  // -------- Controllers --------
  late final TextEditingController monthController = TextEditingController();
  late final TextEditingController costController = TextEditingController();
  late final TextEditingController limitController = TextEditingController();

  // -------- State Variables --------
  LimitType selectedType = LimitType.cost;
  String monthForApi = ''; // ISO format date for API

  AddPlanCubit(this._planRepo) : super(const AddPlanState.initial());

  // -------- Change Plan Type --------
  void changePlanType(LimitType type) {
    selectedType = type;
    // Clear validation errors when switching types
    emit(const AddPlanState.initial());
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
    emit(const AddPlanState.initial());
  }

  // -------- ADD NEW PLAN --------
  Future<void> submitPlan() async {
    if (isClosed) return;

    emit(const AddPlanState.loading());

    // Build request body based on selected type
    final requestBody = selectedType == LimitType.cost
        ? PlanRequestBody.withCost(
            maxCost: costController.text.trim(),
            date: monthForApi,
          )
        : PlanRequestBody.withKwh(
            maxKwh: limitController.text.trim(),
            date: monthForApi,
          );

    final result = await _planRepo.addPlan(requestBody);

    if (isClosed) return;

    result.when(
      success: (planResponse) {
        if (isClosed) return;
        emit(AddPlanState.success(plan: planResponse));
      },
      failure: (error) {
        if (isClosed) return;
        emit(
          AddPlanState.error(
            message: error.apiErrorModel.message ?? 'Failed to add plan',
          ),
        );
      },
    );
  }

  @override
  Future<void> close() {
    monthController.dispose();
    costController.dispose();
    limitController.dispose();
    return super.close();
  }
}
