import 'package:ecoshid/feature/devices/data/models/location_model.dart';
import 'package:ecoshid/feature/devices/data/repos/devices_repo.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/utils/request_state.dart';
import 'location_state.dart';

class LocationCubit extends Cubit<LocationState> {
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

  void selectLocation(LocationModel? location) {
    emit(state.copyWith(selectedLocation: location));
  }

  void clearSelection() {
    emit(state.copyWith(selectedLocation: null));
  }
}
