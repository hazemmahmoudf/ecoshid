import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/utils/request_state.dart';
import '../../data/models/add_device_request.dart';
import '../../data/models/device_model.dart';
import '../../data/models/update_device_request.dart';
import '../../data/repos/devices_repo.dart';
import '../helpers/device_helper.dart';
import 'device_state.dart';

class DeviceCubit extends Cubit<DeviceState> {
  final DevicesRepo _deviceRepo;
  DeviceCubit(this._deviceRepo) : super(const DeviceState());

  // --- GET ALL DEVICES ---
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

  // --- CREATE DEVICE ---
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

  // --- UPDATE DEVICE ---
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

        emit(
          state.copyWith(
            allDevices: updatedAllDevices,
            filteredDevices: updatedAllDevices,
            activeCategories: DeviceDataHelper.extractActiveCategories(
              updatedAllDevices,
            ),
            activeLocations: DeviceDataHelper.extractActiveLocations(
              updatedAllDevices,
            ),
            device: updatedResponse.data,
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

  // --- DELETE DEVICE ---
  Future<void> deleteDevice(String deviceId) async {
    emit(state.copyWith(deleteDeviceStatus: RequestState.loading));
    final result = await _deviceRepo.deleteDeviceById(deviceId);
    result.when(
      success: (_) {
        final List<DeviceModel> updatedAllDevices = state.allDevices
            .where((d) => d.id != deviceId)
            .toList();
        emit(
          state.copyWith(
            allDevices: updatedAllDevices,
            filteredDevices: updatedAllDevices,
            activeCategories: DeviceDataHelper.extractActiveCategories(
              updatedAllDevices,
            ),
            activeLocations: DeviceDataHelper.extractActiveLocations(
              updatedAllDevices,
            ),
            device: state.device?.id == deviceId ? null : state.device,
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

  // -- GET DEVICE BY ID --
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
        state.copyWith(
          getDeviceStatus: RequestState.success,
          device: device.data,
        ),
      ),
      failure: (error) => emit(
        state.copyWith(
          getDeviceStatus: RequestState.failure,
          errorMessage: error.apiErrorModel.message,
        ),
      ),
    );
  }

  // -- DEVICE RECOMMENDATION --
  void getDeviceRecommendation(String deviceId) async {
    emit(state.copyWith(getDeviceRecommendationStatus: RequestState.loading));
    final result = await _deviceRepo.getDeviceRecommendation(deviceId);
    result.when(
      success: (recommendation) => emit(
        state.copyWith(
          getDeviceRecommendationStatus: RequestState.success,
          recommendation: recommendation.data,
        ),
      ),
      failure: (error) {
        emit(
          state.copyWith(
            getDeviceRecommendationStatus: RequestState.failure,
            errorMessage: error.apiErrorModel.message,
          ),
        );
      },
    );
  }

  // --- UPDATE DEVICE STATUS ---
  Future<void> updateDeviceStatus(String deviceId, String status) async {
    emit(
      state.copyWith(
        devicePowerStatusById: {
          ...state.devicePowerStatusById,
          deviceId: RequestState.loading,
        },
      ),
    );

    final result = await _deviceRepo.updateDeviceStatus(deviceId, status);

    result.when(
      success: (device) {
        final updatedMap = Map<String, RequestState>.from(
          state.devicePowerStatusById,
        );

        updatedMap[deviceId] = RequestState.success;

        if (device.data == null) return;
        final updatedList = state.allDevices.map((d) {
          if (d.id == deviceId) {
            return DeviceModel(
              id: d.id,
              name: device.data?.name ?? d.name,
              status: device.data?.status ?? d.status,
              category: d.category,
              location: d.location,
              deviceId: device.data?.deviceId ?? d.deviceId,
              description: device.data?.description?? d.description,
              userId: device.data?.userId?? d.userId,
              isOnline: device.data?.isOnline?? d.isOnline,
              createdAt: device.data!.createdAt,
              updatedAt: device.data!.updatedAt,
              thresholds: device.data!.thresholds,
            );
          }
          return d;
        }).toList();
        final updatedDevice = updatedList.firstWhere((d) => d.id == deviceId);
        emit(
          state.copyWith(
            devicePowerStatusById: updatedMap,
            allDevices: updatedList,
            filteredDevices: updatedList,
            device: updatedDevice,
          ),
        );
      },
      failure: (error) {
        final updatedMap = Map<String, RequestState>.from(
          state.devicePowerStatusById,
        );

        updatedMap[deviceId] = RequestState.failure;

        emit(
          state.copyWith(
            devicePowerStatusById: updatedMap,
            errorMessage: error.apiErrorModel.message,
          ),
        );
      },
    );
  }

  // -- CHANGE FILTER TYPE --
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

  // --- FILTERING LOGIC ---
  void filterByLocation(String locationId) {
    final filtered = DeviceDataHelper.filterDevices(
      allDevices: state.allDevices,
      locationId: locationId,
    );
    emit(
      state.copyWith(selectedLocationId: locationId, filteredDevices: filtered),
    );
  }

  void filterByCategory(String categoryId) {
    final filtered = DeviceDataHelper.filterDevices(
      allDevices: state.allDevices,
      categoryId: categoryId,
    );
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

  // --- HELPERS ---
  void _updateStateWithDevices(List<DeviceModel> allDevices) {
    emit(
      state.copyWith(
        allDevices: allDevices,
        filteredDevices: allDevices,
        activeCategories: DeviceDataHelper.extractActiveCategories(allDevices),
        activeLocations: DeviceDataHelper.extractActiveLocations(allDevices),
        getDevicesStatus: RequestState.success,
      ),
    );
  }

  void resetCUDSStatus() {
    emit(
      state.copyWith(
        createDeviceStatus: RequestState.initial,
        updateDeviceStatus: RequestState.initial,
        deleteDeviceStatus: RequestState.initial,
        devicePowerStatusById: {},
        errorMessage: null,
      ),
    );
  }
}