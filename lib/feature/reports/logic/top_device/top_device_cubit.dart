import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/repos/reports_repo.dart';
import 'top_device_state.dart';

class TopDeviceCubit extends Cubit<TopDeviceState> {
  final ReportsRepo _reportsRepo;

  TopDeviceCubit(this._reportsRepo) : super(const TopDeviceState.initial());

  Future<void> getTopDevices({int? year, int? month}) async {
    final currentYear = year ?? DateTime.now().year;
    final currentMonth = month ?? DateTime.now().month;

    emit(const TopDeviceState.loading());

    final result = await _reportsRepo.getTopDevices(currentYear, currentMonth);

    result.when(
      success: (response) {
        emit(TopDeviceState.success(response));
      },
      failure: (errorHandler) {
        emit(TopDeviceState.error(errorHandler.apiErrorModel));
      },
    );
  }
}
