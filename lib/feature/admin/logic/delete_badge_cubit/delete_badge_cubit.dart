import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/networking/api_result.dart';
import '../../../../feature/auth/data/model/default_response.dart';
import '../../data/repos/badge_repo.dart';

part 'delete_badge_state.dart';
part 'delete_badge_cubit.freezed.dart';

class DeleteBadgeCubit extends Cubit<DeleteBadgeState> {
  final BadgeRepo _badgeRepo;

  DeleteBadgeCubit(this._badgeRepo) : super(const DeleteBadgeState.initial());

  Future<void> deleteBadge(String id) async {
    if (isClosed) return;

    emit(const DeleteBadgeState.loading());

    final result = await _badgeRepo.deleteBadge(id);

    if (isClosed) return;

    result.when(
      success: (response) {
        if (!isClosed) {
          emit(DeleteBadgeState.success(response));
        }
      },
      failure: (error) {
        if (!isClosed) {
          emit(
            DeleteBadgeState.error(
              error.apiErrorModel.message ?? "Failed to delete badge",
            ),
          );
        }
      },
    );
  }

  void resetState() {
    if (!isClosed) emit(const DeleteBadgeState.initial());
  }
}
