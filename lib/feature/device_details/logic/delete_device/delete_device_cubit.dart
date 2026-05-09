import 'package:ecoshid/feature/device_details/data/repos/device_details_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../../../core/networking/api_result.dart';
import 'delete_device_state.dart';


class DeleteDeviceCubit extends Cubit<DeleteDeviceState> {
  final DeviceDetailsRepo _deviceDetailsRepo;
  DeleteDeviceCubit(this._deviceDetailsRepo) : super(DeleteDeviceState.initial());
  Future<void> deleteDevice(String deviceId) async {
    if (isClosed) return;
    emit(DeleteDeviceState.loading());
    final result = await _deviceDetailsRepo.deleteDeviceById(deviceId);
    if (isClosed) return;
    result.when(
      success: (deleteDeviceResponse) {
        if (isClosed) return;
        emit(DeleteDeviceState.success(message: "Device deleted successfully"));
      },
      failure: (error) {
        if (isClosed) return;
        emit(
          DeleteDeviceState.error(
            message: error.apiErrorModel.message ?? 'Failed to delete device',
          ),
        );
      });
  }
}
