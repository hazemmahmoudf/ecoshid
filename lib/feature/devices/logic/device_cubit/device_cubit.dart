import 'package:ecoshid/feature/devices/data/models/update_device_request.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/utils/request_state.dart';
import '../../data/models/add_device_request.dart';
import '../../data/models/device_model.dart';
import '../../data/models/category_model.dart';
import '../../data/models/location_model.dart';
import '../../data/repos/devices_repo.dart';
import 'device_state.dart';

class DeviceCubit extends HydratedCubit<DeviceState> {
  final DevicesRepo _deviceRepo;

  DeviceCubit(this._deviceRepo) : super(const DeviceState());

  // ==================== Get Devices ====================
  Future<void> getDevices() async {
    emit(state.copyWith(getDevicesState: RequestState.loading));

    if (state.locations.isEmpty || state.categories.isEmpty) {
      await Future.wait([getLocations(), getCategories()]);
    }

    final result = await _deviceRepo.getAllDevices();

    result.when(
      success: (allDevices) {
        // IDs الموجودة فعليًا
        final usedLocationIds = allDevices.map((d) => d.locationId).toSet();
        final usedCategoryIds = allDevices.map((d) => d.categoryId).toSet();

        // نسخة مفلترة للفلتر UI
        final filteredLocations = state.allLocations
            .where((l) => usedLocationIds.contains(l.id))
            .toList();
        final filteredCategories = state.allCategories
            .where((c) => usedCategoryIds.contains(c.id))
            .toList();

        // أجهزة أول Location افتراضية
        List<DeviceModel> filteredDevices = [];
        if (filteredLocations.isNotEmpty) {
          final firstLocationId = filteredLocations.first.id;
          filteredDevices =
              allDevices.where((d) => d.locationId == firstLocationId).toList();
        }
        emit(
          state.copyWith(
            allDevices: allDevices,
            devices: filteredDevices,
            locations: filteredLocations,
            categories: filteredCategories,
            allLocations: state.allLocations,
            allCategories: state.allCategories,
            devicesEmpty: allDevices.isEmpty,
            getDevicesState: RequestState.success,
            selectedCardIndex: 0,
            selectedFilter: FilterType.location,
          ),
        );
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
    final result = await _deviceRepo.getAllCategories();

    result.when(
      success: (categories) {
        emit(
          state.copyWith(
            allCategories: categories,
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

  // ==================== Get Locations ====================
  Future<void> getLocations() async {
    emit(state.copyWith(getLocationsState: RequestState.loading));
    final result = await _deviceRepo.getAllLocations();

    result.when(
      success: (locations) {
        emit(
          state.copyWith(
            allLocations: locations,
            getLocationsState: RequestState.success,
          ),
        );
      },
      failure: (error) {
        emit(
          state.copyWith(
            getLocationsState: RequestState.failure,
            errorMessageLocations: error.apiErrorModel.message,
          ),
        );
      },
    );
  }

  // ==================== Filter / Select ====================
  void changeFilterType(FilterType filter) {
    emit(state.copyWith(selectedFilter: filter, selectedCardIndex: 0));
    if (filter == FilterType.location && state.locations.isNotEmpty) {
      onCardSelected(0, state.locations[0].id);
    } else if (filter == FilterType.category && state.categories.isNotEmpty) {
      onCardSelected(0, state.categories[0].id);
    }
  }

  void onCardSelected(int index, String value) {
    emit(state.copyWith(selectedCardIndex: index));
    if (state.selectedFilter == FilterType.location) {
      filterByLocation(value);
    } else {
      filterByCategory(value);
    }
  }

  void filterByLocation(String locationId) {
    final filtered = state.allDevices
        .where((d) => d.locationId == locationId)
        .toList();
    emit(state.copyWith(devices: filtered));
  }

  void filterByCategory(String categoryId) {
    final filtered = state.allDevices
        .where((d) => d.categoryId == categoryId)
        .toList();
    emit(state.copyWith(devices: filtered));
  }

  void selectCategory(String id) {
    final category =
    state.allCategories.firstWhere((c) => c.id == id, orElse: () => state.allCategories.first);
    emit(
      state.copyWith(
        selectedCategoryId: id,
        selectedCategoryName: category.name,
      ),
    );
  }

  void selectLocation(String id) {
    final location =
    state.allLocations.firstWhere((l) => l.id == id, orElse: () => state.allLocations.first);
    emit(
      state.copyWith(
        selectedLocationId: id,
        selectedLocationName: location.name,
      ),
    );
  }

  // ==================== Create / Update / Delete ====================
  Future<void> createDevice(AddDeviceRequest addDeviceRequest) async {
    emit(state.copyWith(createDeviceState: RequestState.loading));
    final result = await _deviceRepo.addDevice(addDeviceRequest);
    result.when(
      success: (_) => emit(state.copyWith(createDeviceState: RequestState.success)),
      failure: (error) => emit(
        state.copyWith(
          createDeviceState: RequestState.failure,
          errorMessageCreateDevice: error.apiErrorModel.message,
        ),
      ),
    );
  }

  Future<void> updateDevice(String deviceId, UpdateDeviceRequest newDevice) async {
    emit(state.copyWith(updateDeviceState: RequestState.loading));
    final result = await _deviceRepo.updateDeviceById(deviceId, newDevice);
    result.when(
      success: (_) => emit(state.copyWith(updateDeviceState: RequestState.success)),
      failure: (error) => emit(
        state.copyWith(
          updateDeviceState: RequestState.failure,
          errorMessageUpdateDevice: error.apiErrorModel.message,
        ),
      ),
    );
  }

  Future<void> deleteDevice(String deviceId) async {
    emit(state.copyWith(deleteDeviceState: RequestState.loading));
    final result = await _deviceRepo.deleteDeviceById(deviceId);
    result.when(
      success: (_) => emit(state.copyWith(deleteDeviceState: RequestState.success)),
      failure: (error) => emit(
        state.copyWith(
          deleteDeviceState: RequestState.failure,
          errorMessageDeleteDevice: error.apiErrorModel.message,
        ),
      ),
    );
  }

  Future<void> getDeviceById(String deviceId) async {
    emit(state.copyWith(getDeviceState: RequestState.loading));
    final result = await _deviceRepo.getDeviceDetailsById(deviceId);
    result.when(
      success: (device) => emit(state.copyWith(getDeviceState: RequestState.success, device: device)),
      failure: (error) => emit(
        state.copyWith(
          getDeviceState: RequestState.failure,
          errorMessageGetDevice: error.apiErrorModel.message,
        ),
      ),
    );
  }

  void resetDeviceRequestStates() {
    emit(state.copyWith(
      createDeviceState: RequestState.initial,
      updateDeviceState: RequestState.initial,
      getDeviceState: RequestState.initial,
    ));
  }

  // ==================== Hydrated ====================
  @override
  DeviceState? fromJson(Map<String, dynamic> json) {
    try {
      return DeviceState(
        devices: (json['devices'] as List<dynamic>).map((e) => DeviceModel.fromJson(e)).toList(),
        allDevices: (json['allDevices'] as List<dynamic>).map((e) => DeviceModel.fromJson(e)).toList(),
        categories: (json['categories'] as List<dynamic>).map((e) => CategoryModel.fromJson(e)).toList(),
        locations: (json['locations'] as List<dynamic>).map((e) => LocationModel.fromJson(e)).toList(),
        allCategories: (json['allCategories'] as List<dynamic>).map((e) => CategoryModel.fromJson(e)).toList(),
        allLocations: (json['allLocations'] as List<dynamic>).map((e) => LocationModel.fromJson(e)).toList(),
        selectedCategoryId: json['selectedCategoryId'] as String?,
        selectedCategoryName: json['selectedCategoryName'] as String?,
        selectedLocationId: json['selectedLocationId'] as String?,
        selectedLocationName: json['selectedLocationName'] as String?,
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(DeviceState state) {
    try {
      return {
        'devices': state.devices.map((e) => e.toJson()).toList(),
        'allDevices': state.allDevices.map((e) => e.toJson()).toList(),
        'categories': state.categories.map((e) => e.toJson()).toList(),
        'locations': state.locations.map((e) => e.toJson()).toList(),
        'allCategories': state.allCategories.map((e) => e.toJson()).toList(),
        'allLocations': state.allLocations.map((e) => e.toJson()).toList(),
        'selectedCategoryId': state.selectedCategoryId,
        'selectedCategoryName': state.selectedCategoryName,
        'selectedLocationId': state.selectedLocationId,
        'selectedLocationName': state.selectedLocationName,
      };
    } catch (_) {
      return null;
    }
  }
}