import 'package:ecoshid/feature/devices/data/models/category_model.dart';
import 'package:ecoshid/feature/devices/data/models/device_model.dart';
import 'package:ecoshid/feature/devices/data/models/location_model.dart';
import 'package:ecoshid/feature/devices/data/models/update_device_request.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/utils/request_state.dart';
import '../../data/models/add_device_request.dart';
import '../../data/repos/devices_repo.dart';
import 'device_state.dart';

class DeviceCubit extends Cubit<DeviceState> {
  final DevicesRepo _deviceRepo;

  DeviceCubit(this._deviceRepo) : super(const DeviceState());

  // ==================== Public Methods ====================

  Future<void> getDevices({bool showLoading = true}) async {
    if (isClosed) return;
    if (showLoading) {
      emit(state.copyWith(getDevicesStatus: RequestState.loading));
    }
    final result = await _deviceRepo.getAllDevices();
    result.when(
      success: (allDevices) {
        if (isClosed) return;
        _updateStateWithDevices(allDevices);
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

  Future<void> createDevice(AddDeviceRequest addDeviceRequest) async {
    emit(state.copyWith(createDeviceStatus: RequestState.loading));
    final result = await _deviceRepo.addDevice(addDeviceRequest);
    result.when(
      success: (_) {
        emit(state.copyWith(createDeviceStatus: RequestState.success));
        getDevices(showLoading: false);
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
      success: (updatedResponse) {
        final List<DeviceModel> updatedAllDevices = state.allDevices
            .map((d) => d.id == deviceId ? updatedResponse.data : d)
            .toList();

        final List<DeviceModel> updatedFilteredDevices = state.filteredDevices
            .map((d) => d.id == deviceId ? updatedResponse.data : d)
            .toList();

        DeviceModel? currentDevice = state.device;
        if (currentDevice?.id == deviceId) {
          currentDevice = updatedResponse.data;
        }

        emit(
          state.copyWith(
            allDevices: updatedAllDevices,
            filteredDevices: updatedFilteredDevices,
            activeCategories: _extractActiveCategories(updatedAllDevices),
            activeLocations: _extractActiveLocations(updatedAllDevices),
            device: currentDevice,
            updateDeviceStatus: RequestState.success,
          ),
        );

        getDevices(showLoading: false);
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
      success: (_) {
        final List<DeviceModel> updatedAllDevices = state.allDevices
            .where((d) => d.id != deviceId)
            .toList();

        // 2. حذف الجهاز من القائمة المفلترة فوراً (الأهم لمنع ظهوره ثانية)
        final List<DeviceModel> updatedFilteredDevices = state.filteredDevices
            .where((d) => d.id != deviceId)
            .toList();

        DeviceModel? currentDevice = state.device;
        if (currentDevice?.id == deviceId) {
          currentDevice = null;
        }

        emit(
          state.copyWith(
            allDevices: updatedAllDevices,
            filteredDevices: updatedFilteredDevices,
            activeCategories: _extractActiveCategories(updatedAllDevices),
            activeLocations: _extractActiveLocations(updatedAllDevices),
            device: currentDevice,
            deleteDeviceStatus: RequestState.success,
          ),
        );

        getDevices(showLoading: false);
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
    final localDevice = state.allDevices
        .where((d) => d.id == deviceId)
        .firstOrNull;

    if (localDevice != null) {
      emit(
        state.copyWith(
          device: localDevice,
          getDeviceStatus: RequestState.success,
        ),
      );
    } else {
      emit(state.copyWith(getDeviceStatus: RequestState.loading));
    }

    final result = await _deviceRepo.getDeviceDetailsById(deviceId);
    result.when(
      success: (device) => emit(
        state.copyWith(getDeviceStatus: RequestState.success, device: device),
      ),
      failure: (error) => emit(
        state.copyWith(
          getDeviceStatus: RequestState.failure,
          errorMessage: error.apiErrorModel.message,
        ),
      ),
    );
  }

  void clearCurrentDevice() {
    emit(state.copyWith(device: null, getDeviceStatus: RequestState.initial));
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
        .where((d) => d.location.id == locationId)
        .toList();
    emit(
      state.copyWith(selectedLocationId: locationId, filteredDevices: filtered),
    );
  }

  void filterByCategory(String categoryId) {
    final filtered = state.allDevices
        .where((device) => device.category.id == categoryId)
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

  void resetCUDSStatus() {
    emit(
      state.copyWith(
        createDeviceStatus: RequestState.initial,
        updateDeviceStatus: RequestState.initial,
        deleteDeviceStatus: RequestState.initial,
      ),
    );
  }

  void _updateStateWithDevices(List<DeviceModel> allDevices) {
    final activeCategories = _extractActiveCategories(allDevices);
    final activeLocations = _extractActiveLocations(allDevices);

    emit(
      state.copyWith(
        allDevices: allDevices,
        filteredDevices: allDevices,
        activeCategories: activeCategories,
        activeLocations: activeLocations,
        getDevicesStatus: RequestState.success,
      ),
    );
  }

  List<CategoryModel> _extractActiveCategories(List<DeviceModel> devices) {
    final Map<String, CategoryModel> categoriesMap = {};
    for (var device in devices) {
      if (device.category.id.isNotEmpty) {
        categoriesMap[device.category.id] = device.category;
      }
    }
    return categoriesMap.values.toList();
  }

  List<LocationModel> _extractActiveLocations(List<DeviceModel> devices) {
    final Map<String, LocationModel> locationsMap = {};
    for (var device in devices) {
      if (device.location.id.isNotEmpty) {
        locationsMap[device.location.id] = device.location;
      }
    }
    return locationsMap.values.toList();
  }
}
