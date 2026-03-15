import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/networking/api_result.dart';
import '../../data/models/add_badge_response_body.dart';
import '../../data/repos/badge_repo.dart';

part 'add_badge_state.dart';
part 'add_badge_cubit.freezed.dart';

class AddBadgeCubit extends Cubit<AddBadgeState> {
  final BadgeRepo _badgeRepo;

  AddBadgeCubit(this._badgeRepo) : super(const AddBadgeState.initial());

  Future<void> addBadge({
    required String name,
    required String description,
    required String imagePath,
  }) async {
    if (isClosed) return;

    emit(const AddBadgeState.loading());

    final result = await _badgeRepo.addBadge(
      name: name,
      description: description,
      imagePath: imagePath,
    );

    if (isClosed) return;

    result.when(
      success: (response) {
        if (!isClosed) {
          emit(AddBadgeState.success(response));
        }
      },
      failure: (error) {
        if (!isClosed) {
          emit(
            AddBadgeState.error(
              error.apiErrorModel.message ?? "Failed to add badge",
            ),
          );
        }
      },
    );
  }

  void resetState() {
    if (!isClosed) emit(const AddBadgeState.initial());
  }
}
