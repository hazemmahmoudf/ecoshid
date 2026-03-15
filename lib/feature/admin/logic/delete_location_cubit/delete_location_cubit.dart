import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/networking/api_result.dart';
import '../../../../feature/auth/data/model/default_response.dart';
import '../../data/repos/location_repo.dart';

part 'delete_location_state.dart';
part 'delete_location_cubit.freezed.dart';

class DeleteLocationCubit extends Cubit<DeleteLocationState> {
  final LocationRepo _locationRepo;

  DeleteLocationCubit(this._locationRepo)
      : super(const DeleteLocationState.initial());

  Future<void> deleteLocation(String id) async {
    if (isClosed) return;

    emit(const DeleteLocationState.loading());

    final result = await _locationRepo.deleteLocation(id);

    if (isClosed) return;

    result.when(
      success: (response) {
        if (!isClosed) {
          emit(DeleteLocationState.success(response));
        }
      },
      failure: (error) {
        if (!isClosed) {
          emit(
            DeleteLocationState.error(
              error.apiErrorModel.message ?? "Failed to delete location",
            ),
          );
        }
      },
    );
  }

  void resetState() {
    if (!isClosed) emit(const DeleteLocationState.initial());
  }
}
