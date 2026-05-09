import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/networking/api_result.dart';
import '../../data/models/location_data.dart';
import '../../data/repos/location_repo.dart';

part 'locations_state.dart';
part 'locations_cubit.freezed.dart';

class LocationsCubit extends Cubit<LocationsState> {
  final LocationRepo _locationRepo;

  LocationsCubit(this._locationRepo)
      : super(const LocationsState.initial());

  Future<void> fetchLocations() async {

    emit(const LocationsState.loading());

    final result = await _locationRepo.getLocations();

    result.when(
      success: (response) {
        emit(LocationsState.success(response.data));
      },
      failure: (error) {
        emit(
          LocationsState.error(
            error.apiErrorModel.message ?? 'Failed to load locations',
          ),
        );
      },
    );
  }

  void reset() => emit(const LocationsState.initial());
}
