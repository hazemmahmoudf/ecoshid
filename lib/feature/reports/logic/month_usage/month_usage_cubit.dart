import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/repos/reports_repo.dart';
import 'month_usage_state.dart';

class MonthUsageCubit extends Cubit<MonthUsageState> {
  final ReportsRepo _reportsRepo;

  MonthUsageCubit(this._reportsRepo) : super(const MonthUsageState.initial());

  Future<void> getMonthUsage({int? year, int? month}) async {
    final currentYear = year ?? DateTime.now().year;
    final currentMonth = month ?? DateTime.now().month;

    emit(const MonthUsageState.loading());

    final result = await _reportsRepo.getMonthUsage(currentYear, currentMonth);

    result.when(
      success: (response) {
        emit(MonthUsageState.success(response));
      },
      failure: (errorHandler) {
        emit(MonthUsageState.error(errorHandler.apiErrorModel));
      },
    );
  }
}
