import 'package:ecoshid/feature/devices/data/models/location_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/request_state.dart';
import '../../data/models/category_model.dart';

part 'location_state.freezed.dart';

@immutable
@freezed
sealed class LocationState with _$LocationState {
  const factory LocationState({
    @Default([]) List<LocationModel> locations,
    @Default(RequestState.initial) RequestState getLocationsStatus,
    String? errorMessage,

    LocationModel? selectedLocation,

  }) = _LocationState;
}
