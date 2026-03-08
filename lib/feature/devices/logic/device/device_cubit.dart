  import 'package:ecoshid/feature/devices/data/models/update_device_request.dart';
  import 'package:hydrated_bloc/hydrated_bloc.dart';
  import '../../../../core/networking/api_result.dart';
  import '../../../../core/utils/request_state.dart';
  import '../../data/models/add_device_request.dart';
  import '../../data/repos/devices_repo.dart';
  import 'device_state.dart';

  class DeviceCubit extends Cubit<DeviceState> {
    final DevicesRepo _deviceRepo;

    DeviceCubit(this._deviceRepo) : super(const DeviceState());

    // ==================== Get Devices ====================
    Future<void> getDevices() async {
      if (isClosed) return;
      emit(state.copyWith(getDevicesStatus: RequestState.loading));

      final result = await _deviceRepo.getAllDevices();

      result.when(
        success: (allDevices) {
          if (isClosed) return;
          emit(
            state.copyWith(
              allDevices: allDevices,
              filteredDevices: allDevices,
              getDevicesStatus: RequestState.success,
            ),
          );
        },
        failure: (error) {
          if (isClosed) return;
          emit(
            state.copyWith(
              getDevicesStatus: RequestState.failure,
              errorMessage: error.apiErrorModel.message,
            ),
          );
        },
      );
    }


    void changeFilterType(FilterType type) {
      emit(
        state.copyWith(
          filterType: type,
          selectedCategoryId: null,
          selectedLocationId: null,
          filteredDevices: state.allDevices,
        ),
      );
    }

    void filterByLocation(String locationId) {
      final filtered = state.allDevices
          .where((d) => d.locationId == locationId)
          .toList();

      emit(
        state.copyWith(selectedLocationId: locationId, filteredDevices: filtered),
      );
    }

    void filterByCategory(String categoryId) {
      final filtered = state.allDevices
          .where((device) => device.categoryId == categoryId)
          .toList();

      emit(
        state.copyWith(selectedCategoryId: categoryId, filteredDevices: filtered),
      );
    }

    void showAllDevices() {
      emit(
        state.copyWith(
          filteredDevices: state.allDevices,
          selectedCategoryId: null,
          selectedLocationId: null,
        ),
      );
    }

    // ==================== Create / Update / Delete ====================
    Future<void> createDevice(AddDeviceRequest addDeviceRequest) async {
      emit(state.copyWith(createDeviceStatus: RequestState.loading));
      final result = await _deviceRepo.addDevice(addDeviceRequest);
      result.when(
        success: (_) async {
          emit(state.copyWith(createDeviceStatus: RequestState.success));
        },
        failure: (error) => emit(
          state.copyWith(
            createDeviceStatus: RequestState.failure,
            errorMessage: error.apiErrorModel.message,
          ),
        ),
      );
    }

    Future<void> updateDevice(
      String deviceId,
      UpdateDeviceRequest newDevice,
    ) async {
      emit(state.copyWith(updateDeviceStatus: RequestState.loading));
      final result = await _deviceRepo.updateDeviceById(deviceId, newDevice);
      result.when(
        success: (_) async {
          emit(state.copyWith(updateDeviceStatus: RequestState.success));

        },
        failure: (error) => emit(
          state.copyWith(
            updateDeviceStatus: RequestState.failure,
            errorMessage: error.apiErrorModel.message,
          ),
        ),
      );
    }

    Future<void> deleteDevice(String deviceId) async {
      emit(
        state.copyWith(
          deleteDeviceStatus: RequestState.loading,
          errorMessage: null,
        ),
      );
      final result = await _deviceRepo.deleteDeviceById(deviceId);
      result.when(
        success: (_) async {
          emit(state.copyWith(deleteDeviceStatus: RequestState.success));
        },
        failure: (error) => emit(
          state.copyWith(
            deleteDeviceStatus: RequestState.failure,
            errorMessage: error.apiErrorModel.message,
          ),
        ),
      );
    }

    Future<void> getDeviceById(String deviceId) async {
      emit(state.copyWith(getDeviceStatus: RequestState.loading));

      final result = await _deviceRepo.getDeviceDetailsById(deviceId);

      result.when(
        success: (device) {
          emit(
            state.copyWith(getDeviceStatus: RequestState.success, device: device),
          );
        },
        failure: (error) {
          emit(
            state.copyWith(
              getDeviceStatus: RequestState.failure,
              errorMessage: error.apiErrorModel.message,
            ),
          );
        },
      );
    }

    void resetCUDSStatus() {
      emit(
        state.copyWith(
          createDeviceStatus: RequestState.initial,
          updateDeviceStatus: RequestState.initial,
          deleteDeviceStatus: RequestState.initial,
        ),
      );
    }
  }
