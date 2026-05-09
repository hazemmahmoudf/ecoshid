import 'package:ecoshid/feature/device_details/data/repos/device_details_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import 'device_details_state.dart';

class DeviceDetailsCubit extends Cubit<DeviceDetailsState> {
  final DeviceDetailsRepo _deviceDetailsRepo;

  DeviceDetailsCubit(this._deviceDetailsRepo) : super(const DeviceDetailsState.initial());

  Future<void> getDeviceDetails(String deviceId, {bool isLoading = true}) async {
    if (isClosed) return;

    if (isLoading) {
      emit(const DeviceDetailsState.loading());
    }

    final result = await _deviceDetailsRepo.getDeviceHealth(deviceId);

    if (isClosed) return;

    result.when(
      success: (deviceDetailsResponse) {
        emit(
          DeviceDetailsState.success(
            device: deviceDetailsResponse.data.device,
            health: deviceDetailsResponse.data.health,
            analyzeReading: deviceDetailsResponse.data.analyzeReadings,
            recommendation: deviceDetailsResponse.data.recommendation,
          ),
        );
      },
      failure: (error) {
        emit(DeviceDetailsState.error(errorModel: error.apiErrorModel));
      },
    );
  }

  void updateStatusLocally(String newStatus) {
    state.whenOrNull(
      success: (device, health, analyzeReading, recommendation) {
        emit(
          DeviceDetailsState.success(
            device: device?.copyWith(status: newStatus),
            health: health,
            analyzeReading: analyzeReading,
            recommendation: recommendation,
          ),
        );
      },
    );
  }
}
