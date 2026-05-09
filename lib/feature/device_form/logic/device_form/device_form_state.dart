import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../admin/data/models/category_data.dart';
import '../../../admin/data/models/location_data.dart';

part 'device_form_state.freezed.dart';

@freezed
abstract class DeviceFormState with _$DeviceFormState {
  const factory DeviceFormState({
    CategoryData? selectedCategory,
    LocationData? selectedLocation,
    @Default(false) bool isLoading,
    String? errorMessage,
    @Default(false) bool isSuccess
  }) = _DeviceFormState;

}