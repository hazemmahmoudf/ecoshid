import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/utils/request_state.dart';
import '../../../admin/data/models/location_data.dart';
import '../../../admin/data/repos/location_repo.dart';
import 'location_state.dart';

class LocationCubit extends Cubit<LocationState> {
  final LocationRepo _locationRepo;
  LocationCubit({ required LocationRepo locationRepo})
    : _locationRepo = locationRepo,
      super(const LocationState());

  Future<void> getLocations() async {
    emit(state.copyWith(getLocationsStatus: RequestState.loading));
    final result = await _locationRepo.getLocations();
    result.when(
      success: (locations) {
        emit(
          state.copyWith(
            getLocationsStatus: RequestState.success,
            locations: locations.data,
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

  void selectLocation(LocationData? location) {
    emit(state.copyWith(selectedLocation: location));
  }

  void clearSelection() {
    emit(state.copyWith(selectedLocation: null));
  }
}
