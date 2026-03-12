import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/networking/api_result.dart';
import '../../data/models/add_location_response_body.dart';
import '../../data/repos/location_repo.dart';

part 'add_location_state.dart';
part 'add_location_cubit.freezed.dart';

class AddLocationCubit extends Cubit<AddLocationState> {
  final LocationRepo _locationRepo;

  AddLocationCubit(this._locationRepo)
      : super(const AddLocationState.initial());

  Future<void> addLocation({
    required String name,
  }) async {
    if (isClosed) return;

    emit(const AddLocationState.loading());

    final result = await _locationRepo.addLocation(
      name: name,
    );

    if (isClosed) return;

    result.when(
      success: (response) {
        if (!isClosed) {
          emit(AddLocationState.success(response));
        }
      },
      failure: (error) {
        if (!isClosed) {
          emit(
            AddLocationState.error(
              error.apiErrorModel.message ?? "Failed to add location",
            ),
          );
        }
      },
    );
  }

  void resetState() {
    if (!isClosed) emit(const AddLocationState.initial());
  }
}
