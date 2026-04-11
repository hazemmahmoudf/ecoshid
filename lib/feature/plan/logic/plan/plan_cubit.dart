import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/repos/plan_repo.dart';
import 'plan_state.dart';

class PlanCubit extends Cubit<PlanState> {
  final PlanRepo _planRepo;

  PlanCubit(this._planRepo) : super(const PlanState.initial());

  // -------- GET CURRENT PLAN --------
  Future<void> getCurrentPlan() async {
    if (isClosed) return;

    emit(const PlanState.loading());

    final result = await _planRepo.getCurrentPlan();

    if (isClosed) return;

    result.when(
      success: (currentPlanResponse) {
        if (isClosed) return;
        emit(PlanState.success(plan: currentPlanResponse));
      },
      failure: (error) {
        if (isClosed) return;
        emit(
          PlanState.error(
            message: error.apiErrorModel.message ?? 'Failed to load plan',
          ),
        );
      },
    );
  }
}
