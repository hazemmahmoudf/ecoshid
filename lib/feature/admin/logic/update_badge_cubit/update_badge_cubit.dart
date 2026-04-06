import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/networking/api_result.dart';
import '../../data/models/update_badge_response_body.dart';
import '../../data/repos/badge_repo.dart';

part 'update_badge_state.dart';
part 'update_badge_cubit.freezed.dart';

class UpdateBadgeCubit extends Cubit<UpdateBadgeState> {
  final BadgeRepo _badgeRepo;

  UpdateBadgeCubit(this._badgeRepo) : super(const UpdateBadgeState.initial());

  Future<void> updateBadge({
    required String id,
    required String name,
    required String description,
    String? imagePath,
  }) async {
    if (isClosed) return;

    emit(const UpdateBadgeState.loading());

    final result = await _badgeRepo.updateBadge(
      id: id,
      name: name,
      description: description,
      imagePath: imagePath,
    );

    if (isClosed) return;

    result.when(
      success: (response) {
        if (!isClosed) {
          emit(UpdateBadgeState.success(response));
        }
      },
      failure: (error) {
        if (!isClosed) {
          emit(
            UpdateBadgeState.error(
              error.apiErrorModel.message ?? "Failed to update badge",
            ),
          );
        }
      },
    );
  }

  void resetState() {
    if (!isClosed) emit(const UpdateBadgeState.initial());
  }
}
