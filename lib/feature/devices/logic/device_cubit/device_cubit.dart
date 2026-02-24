import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/networking/api_result.dart';
import '../../../../core/utils/enums.dart';
import '../../data/models/add_device_request.dart';
import '../../data/models/device_model.dart';
import '../../data/repository/device_repo.dart';
import 'device_state.dart';

class DeviceCubit extends Cubit<DeviceState> {
  final DeviceRepo _deviceRepo;

  DeviceCubit(this._deviceRepo) : super(const DeviceState()){
    print("Device cubit create");
  }

  // ==================== Get Devices ====================
  // List<DeviceModel> allDevices = [];

  Future<void> getDevices() async {
    emit(state.copyWith(getDevicesState: RequestState.loading));
    final result = await _deviceRepo.getDevices();

    result.when(
      success: (devices) {

        emit(
          state.copyWith(
            allDevices: devices,
            devices: devices,
            getDevicesState: RequestState.success,
            selectedCardIndex: 0,
            showLocation: true,
          ),
        );
        changeFilterType(true);
      },
      failure: (error) {
        emit(
          state.copyWith(
            getDevicesState: RequestState.failure,
            errorMessageDevices: error.apiErrorModel.message,
          ),
        );
      },
    );
  }

  // ==================== Get Categories ====================
  Future<void> getCategories() async {
    emit(state.copyWith(getCategoriesState: RequestState.loading));
    final result = await _deviceRepo.getCategories();

    result.when(
      success: (categories) {
        emit(
          state.copyWith(
            categories: categories,
            getCategoriesState: RequestState.success,
          ),
        );
      },
      failure: (error) {
        emit(
          state.copyWith(
            getCategoriesState: RequestState.failure,
            errorMessageCategories: error.apiErrorModel.message,
          ),
        );
      },
    );
  }

  // ==================== Toggle Filter ====================
  void changeFilterType(bool showLocation) {
    emit(state.copyWith(showLocation: showLocation, selectedCardIndex: 0));
    if (showLocation) {
      final locations = state.allDevices.map((e) => e.location).toList();

      if (locations.isNotEmpty) {
        onCardSelected(0, locations[0]);
      }
    } else {
      final categories =
      state.categories.map((e) => e.id).toList();

      if (categories.isNotEmpty) {
        onCardSelected(0, categories[0]);
      }
    }
  }

  // ==================== Card Selection ====================
  void onCardSelected(int index, String value) {
    emit(state.copyWith(selectedCardIndex: index));
    if (state.showLocation) {
      filterByLocation(value);
    } else {
      filterByCategory(value);
    }
  }

  // ==================== Filtering ====================
  void filterByLocation(String location) {
    final filtered = state.allDevices
        .where((d) => d.location.toUpperCase() == location.toUpperCase())
        .toList();
    emit(state.copyWith(devices: filtered));
  }

  void filterByCategory(String categoryId) {
    final filtered = state.allDevices
        .where((d) => d.categoryId == categoryId)
        .toList();
    emit(state.copyWith(devices: filtered));
  }

  void selectCategory(String id, String name) {
    emit(state.copyWith(selectedCategoryId: id, selectedCategoryName: name));
  }

  // =================== create device =====================
  Future<void> createDevice(AddDeviceRequest addDeviceRequest) async {
    emit(state.copyWith(createDeviceState: RequestState.loading));
    final result = await _deviceRepo.addDevice(addDeviceRequest);
    result.when(
      success: (success) =>
          emit(state.copyWith(createDeviceState: RequestState.success)),
      failure: (error) =>
          emit(
            state.copyWith(
              createDeviceState: RequestState.failure,
              errorMessageCreateDevice: error.apiErrorModel.message,
            ),
          ),
    );
  }

  // =================== delete device =====================
  Future<void> deleteDevice(String deviceId) async {
    emit(state.copyWith(deleteDeviceState: RequestState.loading));
    final result = await _deviceRepo.deleteDevice(deviceId);
    result.when(
      success: (success) =>
          emit(state.copyWith(deleteDeviceState: RequestState.success)),
      failure: (error) =>
          emit(
            state.copyWith(
              deleteDeviceState: RequestState.failure,
              errorMessageDeleteDevice: error.apiErrorModel.message,
            ),
          ),
    );
  }

  Future<void> getDeviceById(String deviceId) async {
    emit(state.copyWith(getDeviceState: RequestState.loading));
    final result = await _deviceRepo.getDeviceById(deviceId);
    result.when(
      success: (device) =>
          emit(state.copyWith(getDeviceState: RequestState.success, device: device)),
      failure: (error) =>
          emit(
            state.copyWith(
              getDeviceState: RequestState.failure,
              errorMessageGetDevice: error.apiErrorModel.message,
            ),
          ),
    );

  }
  Future<void> updateDevice(String deviceId, AddDeviceRequest newDevice) async
{
  emit(state.copyWith(updateDeviceState: RequestState.loading));
  final result = await _deviceRepo.updateDevice(deviceId, newDevice);
  result.when(
    success: (success) =>
        emit(state.copyWith(updateDeviceState: RequestState.success)),
    failure: (error) =>
        emit(
          state.copyWith(
            updateDeviceState: RequestState.failure,
            errorMessageUpdateDevice: error.apiErrorModel.message,
          ),
        ),
  );

}
}