import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../../../../core/networking/api_result.dart';
import '../../data/repos/home_repo.dart';
import 'home_state.dart';
import '../../data/models/device.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo _homeRepo;

  HomeCubit(this._homeRepo) : super(const HomeState.initial());

  List<Device> _devices = [];

  // -------- GET DASHBOARD --------
  Future<void> getDashboard({bool isSilent = false}) async {
    if (!isSilent) {
      emit(const HomeState.loading());
    }

    final result = await _homeRepo.getDashboard();

    result.when(
      success: (res) {
        _devices = res.data.devices;
        emit(HomeState.success(dashboard: res.data));
      },
      failure: (error) {
        if (!isSilent) {
          emit(HomeState.error(errorModel: error.apiErrorModel));
        }
      },
    );
  }

  // ✅ ميثود التحديث المحلي بقت public
  void updateDeviceStatusLocal(String deviceId, String newStatus) {
    _devices = _devices.map((device) {
      if (device.id == deviceId) {
        return Device(
          id: device.id,
          name: device.name,
          location: device.location,
          category: device.category,
          todayConsumption: device.todayConsumption,
          status: newStatus,
        );
      }
      return device;
    }).toList();

    final current = state;
    current.whenOrNull(
      success: (dashboard) {
        emit(
          HomeState.success(
            dashboard: dashboard.copyWith(
              devices: _devices,
            ),
          ),
        );
      },
    );
  }
}
