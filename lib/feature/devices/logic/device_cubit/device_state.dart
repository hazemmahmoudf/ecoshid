
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/utils/enums.dart';
import '../../data/models/category_model.dart';
import '../../data/models/device_model.dart';

part 'device_state.freezed.dart';


@freezed
abstract class DeviceState with _$DeviceState {
  const factory DeviceState({
    @Default([]) List<DeviceModel> devices,
    @Default([]) List<DeviceModel> allDevices,
    DeviceModel? device,
    @Default([]) List<CategoryModel> categories,
    @Default(0) int selectedCardIndex,
    @Default(true) bool showLocation,
    @Default(RequestState.initial) RequestState getDevicesState,
    @Default(RequestState.initial) RequestState getCategoriesState,
    @Default(RequestState.initial) RequestState createDeviceState,
    @Default(RequestState.initial) RequestState deleteDeviceState,
    @Default(RequestState.initial) RequestState updateDeviceState,
    @Default(RequestState.initial) RequestState getDeviceState,
    String? errorMessageDevices,
    String? errorMessageCategories,
    String? errorMessageCreateDevice,
    String? errorMessageDeleteDevice,
    String? errorMessageUpdateDevice,
    String? errorMessageGetDevice,
    String? selectedCategoryName,
    String? selectedCategoryId,
  }) = _DeviceState;

}