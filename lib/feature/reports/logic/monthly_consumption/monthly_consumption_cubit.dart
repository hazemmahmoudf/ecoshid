import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/repos/reports_repo.dart';
import 'monthly_consumption_state.dart';

class MonthlyConsumptionCubit extends Cubit<MonthlyConsumptionState> {
  final ReportsRepo _reportsRepo;

  MonthlyConsumptionCubit(this._reportsRepo) : super(const MonthlyConsumptionState.initial());

  Future<void> getMonthlyConsumption({int? year}) async {
    final currentYear = year ?? DateTime.now().year;

    emit(const MonthlyConsumptionState.loading());

    final result = await _reportsRepo.getMonthlyConsumption(currentYear);

    result.when(
      success: (response) {
        emit(MonthlyConsumptionState.success(response));
      },
      failure: (errorHandler) {
        emit(MonthlyConsumptionState.error(errorHandler.apiErrorModel));
      },
    );
  }
}
