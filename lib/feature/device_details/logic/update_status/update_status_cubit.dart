import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/networking/api_result.dart';
import '../../data/repos/device_details_repo.dart';
import 'update_status_state.dart';

class UpdateStatusCubit extends Cubit<UpdateStatusState> {
  final DeviceDetailsRepo _deviceDetailsRepo;

  UpdateStatusCubit(this._deviceDetailsRepo)
      : super(const UpdateStatusState.initial());

  Future<void> emitUpdateDeviceStatus(
      String deviceId,
      String status,
      ) async {
    emit(const UpdateStatusState.loading());

    final result =
    await _deviceDetailsRepo.updateDeviceStatus(
      deviceId,
      {
        'status': status,
      },
    );

    result.when(
      success: (response) {
        emit(const UpdateStatusState.success());
      },
      failure: (error) {
        emit(
          UpdateStatusState.failure(
            error.apiErrorModel.message ??
                "Failed to update status",
          ),
        );
      },
    );
  }
}