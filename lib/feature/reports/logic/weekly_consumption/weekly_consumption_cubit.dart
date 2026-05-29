import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/repos/reports_repo.dart';
import 'weekly_consumption_state.dart';

class WeeklyConsumptionCubit extends Cubit<WeeklyConsumptionState> {
  final ReportsRepo _reportsRepo;

  WeeklyConsumptionCubit(this._reportsRepo) : super(const WeeklyConsumptionState.initial());

  Future<void> getWeeklyConsumption({int? year, int? month}) async {
    final currentYear = year ?? DateTime.now().year;
    final currentMonth = month ?? DateTime.now().month;

    emit(const WeeklyConsumptionState.loading());

    final result = await _reportsRepo.getWeeklyConsumption(currentYear, currentMonth);

    result.when(
      success: (response) {
        emit(WeeklyConsumptionState.success(response));
      },
      failure: (errorHandler) {
        emit(WeeklyConsumptionState.error(errorHandler.apiErrorModel));
      },
    );
  }
}
