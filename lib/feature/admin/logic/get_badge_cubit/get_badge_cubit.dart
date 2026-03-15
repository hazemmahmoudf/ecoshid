import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/networking/api_result.dart';
import '../../data/models/badge_data.dart';
import '../../data/repos/badge_repo.dart';

part 'get_badge_state.dart';
part 'get_badge_cubit.freezed.dart';

class GetBadgeCubit extends Cubit<GetBadgeState> {
  final BadgeRepo _badgeRepo;

  GetBadgeCubit(this._badgeRepo) : super(const GetBadgeState.initial());

  Future<void> getBadge(String id) async {
    if (isClosed) return;

    emit(const GetBadgeState.loading());

    final result = await _badgeRepo.getBadge(id);

    if (isClosed) return;

    result.when(
      success: (response) {
        if (!isClosed) {
          emit(GetBadgeState.success(response.data));
        }
      },
      failure: (error) {
        if (!isClosed) {
          emit(
            GetBadgeState.error(
              error.apiErrorModel.message ?? 'Failed to load badge',
            ),
          );
        }
      },
    );
  }

  void resetState() {
    if (!isClosed) emit(const GetBadgeState.initial());
  }
}
