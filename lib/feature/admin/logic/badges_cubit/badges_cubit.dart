import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/networking/api_result.dart';
import '../../data/models/badge_data.dart';
import '../../data/repos/badge_repo.dart';

part 'badges_state.dart';
part 'badges_cubit.freezed.dart';

class BadgesCubit extends Cubit<BadgesState> {
  final BadgeRepo _badgeRepo;

  BadgesCubit(this._badgeRepo) : super(const BadgesState.initial());

  Future<void> fetchBadges() async {
    emit(const BadgesState.loading());

    final result = await _badgeRepo.getBadges();

    result.when(
      success: (response) {
        emit(BadgesState.success(response.data));
      },
      failure: (error) {
        emit(
          BadgesState.error(
            error.apiErrorModel.message ?? 'Failed to load badges',
          ),
        );
      },
    );
  }

  void reset() => emit(const BadgesState.initial());
}
