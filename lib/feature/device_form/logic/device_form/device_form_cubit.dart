import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/networking/api_result.dart';
import '../../../admin/data/models/category_data.dart';
import '../../../admin/data/models/location_data.dart';
import '../../data/models/add_device_request.dart';
import '../../data/models/update_device_request.dart';
import '../../data/repos/add_update_device_repo.dart';
import 'device_form_state.dart';

class DeviceFormCubit extends Cubit<DeviceFormState> {
  DeviceFormCubit(this.repo) : super(const DeviceFormState());

  final AddUpdateDeviceRepo repo;

  void selectCategory(CategoryData category) {
    emit(state.copyWith(selectedCategory: category));
  }

  void selectLocation(LocationData location) {
    emit(state.copyWith(selectedLocation: location));
  }

  Future<void> submit({
    required bool isUpdate,
    required String? deviceId,
    required AddDeviceRequest addRequest,
    UpdateDeviceRequest? updateRequest,
  }) async {
    if (state.selectedCategory == null ||
        state.selectedLocation == null) {
      emit(state.copyWith(errorMessage: "Select category & location"));
      return;
    }

    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = isUpdate
        ? await repo.updateDeviceById(deviceId!, updateRequest!)
        : await repo.addDevice(addRequest);

    result.when(
      success: (_) {
        emit(state.copyWith(isLoading: false, isSuccess: true));
      },
      failure: (e) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: e.apiErrorModel.message,
        ));
      },
    );
  }
}