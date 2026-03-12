import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/networking/api_result.dart';
import '../../data/models/location_data.dart';
import '../../data/repos/location_repo.dart';

part 'get_location_state.dart';
part 'get_location_cubit.freezed.dart';

class GetLocationCubit extends Cubit<GetLocationState> {
  final LocationRepo _locationRepo;

  GetLocationCubit(this._locationRepo)
      : super(const GetLocationState.initial());

  Future<void> getLocation(String id) async {
    if (isClosed) return;

    emit(const GetLocationState.loading());

    final result = await _locationRepo.getLocation(id);

    if (isClosed) return;

    result.when(
      success: (response) {
        if (!isClosed) {
          emit(GetLocationState.success(response.data));
        }
      },
      failure: (error) {
        if (!isClosed) {
          emit(
            GetLocationState.error(
              error.apiErrorModel.message ?? "Failed to load location",
            ),
          );
        }
      },
    );
  }

  void resetState() {
    if (!isClosed) emit(const GetLocationState.initial());
  }
}
