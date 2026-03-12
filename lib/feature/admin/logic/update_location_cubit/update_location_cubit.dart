import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/networking/api_result.dart';
import '../../data/models/update_location_response_body.dart';
import '../../data/repos/location_repo.dart';

part 'update_location_state.dart';
part 'update_location_cubit.freezed.dart';

class UpdateLocationCubit extends Cubit<UpdateLocationState> {
  final LocationRepo _locationRepo;

  UpdateLocationCubit(this._locationRepo)
      : super(const UpdateLocationState.initial());

  Future<void> updateLocation({
    required String id,
    required String name,
  }) async {
    if (isClosed) return;

    emit(const UpdateLocationState.loading());

    final result = await _locationRepo.updateLocation(
      id: id,
      name: name,
    );

    if (isClosed) return;

    result.when(
      success: (response) {
        if (!isClosed) {
          emit(UpdateLocationState.success(response));
        }
      },
      failure: (error) {
        if (!isClosed) {
          emit(
            UpdateLocationState.error(
              error.apiErrorModel.message ?? "Failed to update location",
            ),
          );
        }
      },
    );
  }

  void resetState() {
    if (!isClosed) emit(const UpdateLocationState.initial());
  }
}
