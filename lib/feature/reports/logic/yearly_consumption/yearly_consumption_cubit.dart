import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/repos/reports_repo.dart';
import 'yearly_consumption_state.dart';

class YearlyConsumptionCubit extends Cubit<YearlyConsumptionState> {
  final ReportsRepo _reportsRepo;

  YearlyConsumptionCubit(this._reportsRepo) : super(const YearlyConsumptionState.initial());

  Future<void> getYearlyConsumption({int? year}) async {
    final currentYear = year ?? DateTime.now().year;

    emit(const YearlyConsumptionState.loading());

    final result = await _reportsRepo.getYearlyConsumption(currentYear);

    result.when(
      success: (response) {
        emit(YearlyConsumptionState.success(response));
      },
      failure: (errorHandler) {
        emit(YearlyConsumptionState.error(errorHandler.apiErrorModel));
      },
    );
  }
}
