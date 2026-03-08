import 'package:ecoshid/core/networking/api_result.dart';
import 'package:ecoshid/core/utils/request_state.dart';
import 'package:ecoshid/feature/devices/data/repos/devices_repo.dart';
import 'package:ecoshid/feature/devices/logic/location/location_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

import '../../data/models/location_model.dart';

class LocationCubit extends HydratedCubit<LocationState> {
  final DevicesRepo _devicesRepo;
  LocationCubit({required DevicesRepo devicesRepo})
    : _devicesRepo = devicesRepo,
      super(const LocationState());

  Future<void> getLocations() async {
    emit(state.copyWith(getLocationsStatus: RequestState.loading));
    final result = await _devicesRepo.getAllLocations();
    result.when(
      success: (locations) {
        emit(
          state.copyWith(
            getLocationsStatus: RequestState.success,
            locations: locations,
          ),
        );
      },
      failure: (error) {
        emit(
          state.copyWith(
            getLocationsStatus: RequestState.failure,
            errorMessage: error.toString(),
          ),
        );
      },
    );
  }

  void selectLocation(LocationModel location) {
    if (isClosed) return;
    emit(state.copyWith(selectedLocation: location));
  }

  @override
  LocationState? fromJson(Map<String, dynamic> json) {
    try {
      return LocationState(
        locations: (json['locations'] as List)
            .map((e) => LocationModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(LocationState state) {
    return {'locations': state.locations.map((e) => e.toJson()).toList()};
  }
}
