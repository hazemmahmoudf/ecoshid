import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/request_state.dart';
import '../../../admin/data/models/location_data.dart';

part 'location_state.freezed.dart';

@immutable
@freezed
sealed class LocationState with _$LocationState {
  const factory LocationState({
    @Default([]) List<LocationData> locations,
    @Default(RequestState.initial) RequestState getLocationsStatus,
    String? errorMessage,

    LocationData? selectedLocation,

  }) = _LocationState;
}
