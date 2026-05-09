import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/networking/api_result.dart';
import '../../../../core/shared/models/device_model.dart';
import '../../data/repos/all_devices_repo.dart';
import 'all_devices_state.dart';

class AllDevicesCubit extends Cubit<AllDevicesState> {
  final AllDevicesRepo _allDevicesRepo;

  AllDevicesCubit(this._allDevicesRepo)
      : super(const AllDevicesState.initial());

  List<DeviceModel> allDevices = [];

  String? selectedCategory;
  String? selectedLocation;

  bool isCategoryFilter = true;

  Future<void> getAllDevices() async {
    if (isClosed) return;

    allDevices = [];

    emit(const AllDevicesState.loading());

    final result =
    await _allDevicesRepo.getAllDevices();

    if (isClosed) return;

    result.when(
      success: (devices) {
        allDevices = devices;

        if (isClosed) return;

        _applyFilter();
      },
      failure: (error) {
        if (isClosed) return;

        emit(
          AllDevicesState.error(
            errorModel: error.apiErrorModel,
          ),
        );
      },
    );
  }

  void filterByCategory(String categoryId) {
    selectedCategory = categoryId;

    _applyFilter();
  }

  void clearCategory() {
    selectedCategory = null;

    _applyFilter();
  }

  void filterByLocation(String locationId) {
    selectedLocation = locationId;

    _applyFilter();
  }

  void clearLocation() {
    selectedLocation = null;

    _applyFilter();
  }

  void toggleFilterType(bool isCategory) {
    isCategoryFilter = isCategory;

    _applyFilter();
  }

  bool hasDevicesInCategory(String categoryId) {
    return allDevices.any(
          (device) => device.category.id == categoryId,
    );
  }

  bool hasDevicesInLocation(String locationId) {
    return allDevices.any(
          (device) => device.location.id == locationId,
    );
  }

  void reset() {
    allDevices = [];

    selectedCategory = null;
    selectedLocation = null;

    isCategoryFilter = true;

    emit(const AllDevicesState.initial());
  }

  void updateDeviceStatusLocally(
      String deviceId,
      String newStatus,
      ) {
    allDevices = allDevices.map((device) {
      if (device.id == deviceId) {
        return device.copyWith(
          status: newStatus,
        );
      }

      return device;
    }).toList();

    _applyFilter();
  }

  void _applyFilter() {
    List<DeviceModel> filtered = allDevices;

    if (isCategoryFilter) {
      if (selectedCategory != null) {
        filtered = allDevices
            .where(
              (d) =>
          d.category.id ==
              selectedCategory,
        )
            .toList();
      }
    } else {
      if (selectedLocation != null) {
        filtered = allDevices
            .where(
              (d) =>
          d.location.id ==
              selectedLocation,
        )
            .toList();
      }
    }

    emit(
      AllDevicesState.success(
        devices: filtered,
        selectedCategory:
        selectedCategory ?? 'All',
        selectedLocation:
        selectedLocation ?? 'All',
        isCategoryFilter:
        isCategoryFilter,
      ),
    );
  }
}